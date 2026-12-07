<?php

namespace App\Http\Controllers\Admin;
use GuzzleHttp\Client;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Customer;
use App\Models\District;
use App\Models\OrderStatus;
use App\Models\Order;
use App\Models\OrderDetails;
use App\Models\Shipping;
use App\Models\ShippingCharge;
use App\Models\Payment;
use App\Models\Product;
use App\Models\Category;
use App\Models\User;
use Session;
use Carbon\Carbon;
use Cart;
use Toastr;
use Mail;
class OrderController extends Controller
{
    
    public function index($slug,Request $request){
        if($slug == 'all'){
            $order_status = (object) [
            'name' => 'All',
             'orders_count'=> Order::count(),
            ];
            $show_data = Order::latest()->with('orderdetails', 'shipping','status');
            if($request->keyword){
                $show_data = $show_data->where(function ($query) use ($request) {
                    $query->orWhere('invoice_id', 'LIKE', '%' . $request->keyword . '%')
                          ->orWhereHas('shipping', function ($subQuery) use ($request) {
                              $subQuery->where('phone', $request->keyword);
                          });
                });
            }
           $show_data = $show_data->paginate(100);
        }else{
            $order_status = OrderStatus::where('slug',$slug)->withCount('orders')->first();
            $show_data = Order::where(['order_status'=>$order_status->id])->latest()->with('orderdetails', 'shipping','status')->paginate(100);
        }
        $users = User::get();
        return view('backEnd.order.index',compact('show_data','order_status','users'));
    } 
    
    public function invoice($invoice_id){
        $order = Order::where(['invoice_id'=>$invoice_id])->with('orderdetails.order_variants','payment','shipping','customer')->firstOrFail();
        return view('backEnd.order.invoice',compact('order'));
    }
    
    public function process($invoice_id){
        $data = Order::where(['invoice_id'=>$invoice_id])->select('id','invoice_id','order_status', 'note', 'admin_note')->with('orderdetails')->first();
        $shippingcharge = ShippingCharge::where('status',1)->orderBy('id', 'DESC')->get();
        return view('backEnd.order.process',compact('data','shippingcharge'));
    }
    public function order_process(Request $request){
        $link = OrderStatus::find($request->status)->slug;
        $order = Order::find($request->id);
        $courier = $order->order_status;
        $order->order_status = $request->status;
        $order->admin_note   = $request->admin_note;
        $order->save();
        
        if($request->status == 7){
            $orders_details = OrderDetails::select('id','order_id', 'qty', 'product_id')->where('order_id', $order->id)->get();
            foreach($orders_details as $order_details){
                $product = Product::select('id','stock')->find($order_details->product_id);
                $product->stock += $order_details->qty;
                $product->save();
            }
        } 

        $shipping_update = Shipping::where('order_id',$order->id)->first();
        $shippingfee  = ShippingCharge::find($request->area);
        if($shippingfee->name != $request->area){
           if($order->shipping_charge > $shippingfee->amount){
                $total = $order->amount + ($shippingfee->amount-$order->shipping_charge);
                $order->shipping_charge = $shippingfee->amount;
                $order->amount = $total;
                $order->save();
           }else{
              $total = $order->amount + ($shippingfee->amount-$order->shipping_charge);
                $order->shipping_charge = $shippingfee->amount;
                $order->amount = $total;
                $order->save();
           }
        }
        

        $shipping_update->name   = $request->name;
        $shipping_update->phone   = $request->phone;
        $shipping_update->address   = $request->address;
        $shipping_update->area   = $shippingfee->name;
        $shipping_update->save();

        if($request->status == 9 && $courier != 9){
                // return "ok";
            $consignmentData = [
                'invoice' => $order->invoice_id,
                'recipient_name' => $order->shipping?$order->shipping->name:'ZeroBajar',
                'recipient_phone' => $order->shipping?$order->shipping->phone:'01716737436',
                'recipient_address' => $order->shipping?$order->shipping->address:'Shewrapara, Mirpur, Dhaka',
                'cod_amount' => $order->amount
            ];
            // $client = new Client();
            // $response = $client->post('https://portal.steadfast.com.bd/api/v1/create_order', [
            //     'json' => $consignmentData,
            //     'headers' => [
            //         'Api-Key' => 'ukxekyx5syepwpudsbl20z9pb4pfguwh',
            //         'Secret-Key' => 'ymezbnmwjfcmdkfuses7riu6',
            //         'Accept' => 'application/json',
            //     ],
            // ]);
        
            $responseData = json_decode($response->getBody(), true);
        }
        Toastr::success('Success','Order status change successfully');
        return redirect('admin/order/'.$link);
    }
    
    public function destroy(Request $request){
        $order = Order::where('id',$request->id)->delete();
        $order_details = OrderDetails::where('order_id',$request->id)->get();
        foreach($order_details as $order_detail){
            $product = Product::find($order_detail->product_id);
            $product->stock += $order_detail->qty;
            $product->save();
            $order_detail->delete();
        }
        
        $shipping = Shipping::where('order_id',$request->id)->delete();
        $payment = Payment::where('order_id',$request->id)->delete();
        Toastr::success('Success','Order delete success successfully');
        return redirect()->back();
    }
    public function order_assign(Request $request){
        $products = Order::whereIn('id', $request->input('order_ids'))->update(['user_id' => $request->user_id]);
        return response()->json(['status'=>'success','message'=>'Order user id assign']);
    }
    public function order_status(Request $request){
        $orders = Order::whereIn('id', $request->input('order_ids'))->update(['order_status' => $request->order_status]);

        if($request->order_status == 7){
            $orders = Order::whereIn('id', $request->input('order_ids'))->get();
            foreach($orders as $order){
                $orders_details = OrderDetails::select('id','order_id','product_id', 'qty')->where('order_id',$order->id)->get();
                foreach($orders_details as $order_details){
                    $product = Product::select('id','stock')->find($order_details->product_id);
                    $product->stock += $order_details->qty;
                    $product->save();
                }
            }
        } elseif($request->order_status == 9){
            $orders = Order::whereIn('id', $request->input('order_ids'))->get();
            foreach($orders as $order){
                // return "ok";
                $consignmentData = [
                    'invoice' => $order->invoice_id,
                    'recipient_name' => $order->shipping?$order->shipping->name:'ZeroBajar',
                    'recipient_phone' => $order->shipping?$order->shipping->phone:'01716737436',
                    'recipient_address' => $order->shipping?$order->shipping->address:'Shewrapara, Mirpur, Dhaka',
                    'cod_amount' => $order->amount
                ];
                // $client = new Client();
                // $response = $client->post('https://portal.steadfast.com.bd/api/v1/create_order', [
                //     'json' => $consignmentData,
                //     'headers' => [
                //         'Api-Key' => 'ukxekyx5syepwpudsbl20z9pb4pfguwh',
                //         'Secret-Key' => 'ymezbnmwjfcmdkfuses7riu6',
                //         'Accept' => 'application/json',
                //     ],
                // ]);
            
                $responseData = json_decode($response->getBody(), true);
            }
        }
        return response()->json(['status'=>'success','message'=>'Order status change successfully']);
    }
    public function bulk_destroy(Request $request){
        $orders_id = $request->order_ids;
        foreach($orders_id as $order_id){
            $order = Order::where('id',$order_id)->delete();
            $order_details = OrderDetails::where('order_id',$order_id)->get();
            foreach($order_details as $order_detail){
                $product = Product::find($order_detail->product_id);
                $product->stock += $order_detail->qty;
                $product->save();
                $order_detail->delete();
            }
            $shipping = Shipping::where('order_id',$order_id)->delete();
            $payment = Payment::where('order_id',$order_id)->delete();
        }
        return response()->json(['status'=>'success','message'=>'Order delete successfully']);
    }
    public function order_print(Request $request){
        $orders = Order::whereIn('id', $request->input('order_ids'))->with('orderdetails','payment','shipping','customer')->get();
        $view = view('backEnd.order.print', ['orders' => $orders])->render();
        return response()->json(['status' => 'success', 'view' => $view]);
    }
    public function Lastbulk_courier (Request $request){
        // return "stop";
        // return $request;
        $orders_id = $request->order_ids;
        $success = 0;
        $failed = 0;
        foreach($orders_id as $order_id){
            $order = Order::find($order_id);
            $courier = $order->order_status;
            
            $consignmentData = [
                'invoice' => $order->invoice_id,
                'recipient_name' => $order->shipping?$order->shipping->name:'ZeroBajar',
                'recipient_phone' => $order->shipping?$order->shipping->phone:'01716737436',
                'recipient_address' => $order->shipping?$order->shipping->address:'Shewrapara, Mirpur, Dhaka',
                'cod_amount' => $order->amount
            ];
           
            $client = new Client();
            $response = $client->post('https://portal.steadfast.com.bd/api/v1/create_order', [
                'json' => $consignmentData,
                'headers' => [
                    'Api-Key' => '15d6pbwpj1xm72sezgmnxnpmyecsji77',
                    'Secret-Key' => 'tfha4vgdg8jufuomzd3qpaxj',
                    'Accept' => 'application/json',
                ],
            ]);
        
            $responseData = json_decode($response->getBody(), true);

            if($responseData['status']==200){
                $success++;
                $message = 'Your order placed to courier successfully';
                $status = 'success';
                $order->order_status = 9;
                $order->save();
            }else{
                $failed++;
            }
            
        }
        if($success>0){
            return response()->json(['status'=>'success','message'=>"$failed Failed!"]);
        }
        else return response()->json(['status'=>'failed', 'message'=>'Something went wrong!']);
    }
    public function bulk_courier(Request $request)
{
    try {
        $orders_id = $request->order_ids;

        if (empty($orders_id)) {
            return response()->json(['status' => 'failed', 'message' => 'No orders selected']);
        }

        $success = 0;
        $failed = 0;
        $logReport = [];

        foreach ($orders_id as $order_id) {
            \Log::info("🚀 Starting courier process for Order ID: {$order_id}");

            $order = Order::find($order_id);
            if (!$order) {
                \Log::warning("⚠️ Order not found for ID: {$order_id}");
                $failed++;
                $logReport[] = "Order {$order_id}: Not found.";
                continue;
            }

            $shipping = $order->shipping;
            if (!$shipping) {
                \Log::warning("⚠️ Shipping info missing for Order: {$order_id}");
                $failed++;
                $logReport[] = "Order {$order_id}: Missing shipping data.";
                continue;
            }

            // Prepare data
            $consignmentData = [
                'invoice' => $order->invoice_id,
                'recipient_name' => $shipping->name ?? 'Unknown',
                'recipient_phone' => $shipping->phone ?? '01700000000',
                'recipient_address' => $shipping->address ?? 'No Address',
                'recipient_city' => $shipping->city ?? 'Dhaka',
                'recipient_zone' => $shipping->area ?? 'Mirpur',
                'cod_amount' => $order->amount,
                'item_type' => 'Parcel',
            ];

            \Log::info("📦 Courier Data Sent for Order {$order_id}: " . json_encode($consignmentData));

            try {
                $client = new \GuzzleHttp\Client();
                $response = $client->post('https://portal.packzy.com/api/v1/create_order', [
                    'json' => $consignmentData,
                    'headers' => [
                        // 'Api-Key' => 'glbx3jj1zm4pn1h7wsxg1qntb67vgqe2',
                        // 'Secret-Key' => 'hhsk5rxjftwxxhl69o4kobx1',
                                'Api-Key' => 'loh9zbq5u6bv4zjxhdaud1bqa75qqzck',
                        'Secret-Key' => 'ntzuzre1svni4kcgvesytf8r',
                         
                        'Accept' => 'application/json',
                    ],
                ]);

                $body = (string) $response->getBody();
                $responseData = json_decode($body, true);

                \Log::info("📬 Packzy Response for Order {$order_id}: " . $body);

                if (isset($responseData['status']) && $responseData['status'] == 200) {
                    $order->order_status = 9;
                    $order->consignment_id = $responseData['consignment']['consignment_id'] ?? null;
                    $order->save();

                    $success++;
                    $logReport[] = "Order {$order_id}: ✅ Success";
                } else {
                    $failed++;
                    $msg = $responseData['message'] ?? 'Unknown error from Packzy';
                    $logReport[] = "Order {$order_id}: ❌ Failed - {$msg}";
                }

            } catch (\GuzzleHttp\Exception\RequestException $e) {
                $failed++;
                $errMsg = $e->getMessage();
                \Log::error("❌ Guzzle RequestException for Order {$order_id}: {$errMsg}");
                $logReport[] = "Order {$order_id}: RequestException - {$errMsg}";
            } catch (\Exception $ex) {
                $failed++;
                $errMsg = $ex->getMessage();
                \Log::error("❌ Exception for Order {$order_id}: {$errMsg}");
                $logReport[] = "Order {$order_id}: Exception - {$errMsg}";
            }
        }

        \Log::info("📊 Courier Summary: {$success} success, {$failed} failed");

        return response()->json([
            'status' => 'success',
            'message' => "{$success} Success, {$failed} Failed",
            'report' => $logReport
        ]);

    } catch (\Throwable $t) {
        \Log::error('💥 Bulk Courier Fatal Error: ' . $t->getMessage());
        return response()->json([
            'status' => 'failed',
            'message' => 'Fatal Error: ' . $t->getMessage()
        ], 500);
    }
}
    public function stock_report(Request $request){
        $products = Product::with('attributes')->select('id', 'name','new_price','stock')
            ->where('status', 1);
        if ($request->keyword) {
            $products = $products->where('name', 'LIKE', '%' . $request->keyword . "%");
        }
        if ($request->category_id) {
            $products = $products->where('category_id', $request->category_id);
        }
        if ($request->start_date && $request->end_date) {
            $products =$products->whereBetween('updated_at', [$request->start_date,$request->end_date]);
        }
        $total_purchase = $products->sum(\DB::raw('purchase_price * stock'));
        $total_stock = $products->sum('stock');
        $total_price = $products->sum(\DB::raw('new_price * stock'));
        $products = $products->paginate(10);
        // paginate(10)
        $categories = Category::where('status',1)->get();
    
        
        return view('backEnd.reports.stock',compact('products','categories','total_purchase','total_stock','total_price'));
    }
    public function order_report(Request $request){
        $users = User::where('status',1)->get();
        $orders = OrderDetails::with('shipping','order')->whereHas('order', function ($query){
                $query->where('order_status', 6);
            });
        if ($request->keyword) {
            $orders = $orders->where('name', 'LIKE', '%' . $request->keyword . "%");
        }
        if ($request->user_id) {
            $orders = $orders->whereHas('order', function ($query) use ($request) {
                $query->where('user_id', $request->user_id);
            });
        }
        if ($request->start_date && $request->end_date) {
            $startDate = Carbon::parse($request->start_date)->startOfDay();
            $endDate = Carbon::parse($request->end_date)->endOfDay();
            $orders =$orders->whereBetween('updated_at', [$startDate,$endDate]);
        }
        $total_purchase = $orders->sum(\DB::raw('purchase_price * qty'));
        $total_item = $orders->sum('qty');
        $total_sales = $orders->sum(\DB::raw('sale_price * qty'));
        $orders = $orders->paginate(10);
        return view('backEnd.reports.order',compact('orders','users','total_purchase','total_item','total_sales'));
    }

    public function order_create(){
        $products = Product::select('id','name','new_price','product_code')->where(['status'=>1])->get();
        $cartinfo  = Cart::instance('pos_shopping')->content();
        $shippingcharge = ShippingCharge::where('status',1)->get();
        return view('backEnd.order.create',compact('products','cartinfo','shippingcharge'));
    }
    
    public function order_store(Request $request){
        $this->validate($request,[
            'name'=>'required',
            'phone'=>'required',
            'address'=>'required',
            'area'=>'required',
            
        ]);

        if(Cart::instance('pos_shopping')->count() <= 0) {
            Toastr::error('Your shopping empty', 'Failed!');
            return redirect()->back();
        }

        $subtotal = Cart::instance('pos_shopping')->subtotal();
        $subtotal = str_replace(',','',$subtotal);
        $subtotal = str_replace('.00', '',$subtotal);
        $discount = Session::get('pos_discount')+Session::get('product_discount');
        $shippingfee  = ShippingCharge::find($request->area);
        
        $exits_customer = Customer::where('phone',$request->phone)->select('phone','id')->first();
        if($exits_customer){
            $customer_id = $exits_customer->id;
        }else{
            $password = rand(111111,999999);
            $store              = new Customer();
            $store->name        = $request->name;
            $store->slug        = $request->name;
            $store->phone       = $request->phone;
            $store->password    = bcrypt($password);
            $store->verify      = 1;
            $store->status      = 'active';
            $store->save();
            $customer_id = $store->id;
        }
 
         // order data save
        $order                   = new Order();
        $order->invoice_id       = rand(11111,99999);
        $order->amount           = ($subtotal + $shippingfee->amount) - $discount;
        $order->discount         = $discount ? $discount : 0;
        $order->shipping_charge  = $shippingfee->amount;
        $order->customer_id      =  $customer_id;
        $order->order_status     = 1;
        $order->note             = $request->note;
        $order->save();

        // shipping data save
        $shipping              =   new Shipping();
        $shipping->order_id    =   $order->id;
        $shipping->customer_id =   $customer_id;
        $shipping->name        =   $request->name;
        $shipping->phone       =   $request->phone;
        $shipping->address     =   $request->address;
        $shipping->area        =   $shippingfee->name;
        $shipping->save();

        // payment data save
        $payment                 = new Payment();
        $payment->order_id       = $order->id;
        $payment->customer_id    = $customer_id;
        $payment->payment_method = 'Cash On Delivery';
        $payment->amount         = $order->amount;
        $payment->payment_status = 'pending';
        $payment->save();

       // order details data save
        foreach(Cart::instance('pos_shopping')->content() as $cart){
            $order_details                   =   new OrderDetails();
            $order_details->order_id         =   $order->id;
            $order_details->product_id       =   $cart->id;
            $order_details->product_name     =   $cart->name;
            $order_details->purchase_price   =   $cart->options->purchase_price;
            $order_details->product_discount =   $cart->options->product_discount;
            $order_details->sale_price       =   $cart->price;
            $order_details->qty              =   $cart->qty;
            $order_details->save();
            
            $product = Product::find($order_details->product_id);
            $product->stock -= $order_details->qty;
            $product->save();
        }
        Cart::instance('pos_shopping')->destroy();
        Session::forget('pos_shipping');
        Session::forget('pos_discount');
        Session::forget('product_discount');
        Toastr::success('Thanks, Your order place successfully', 'Success!');
        return redirect('admin/order/pending');
    }
    public function cart_add(Request $request){
        $product = Product::select('id','name','stock','new_price','old_price','purchase_price','slug')->where(['id' => $request->id])->first();
        $qty = 1;
        $cartinfo = Cart::instance('pos_shopping')->add([
            'id' => $product->id,
            'name' => $product->name,
            'qty' => $qty,
            'price' => $product->new_price,
            'options' => [
                'slug' => $product->slug,
                'image' => $product->image->image,
                'old_price' => $product->old_price,
                'purchase_price' => $product->purchase_price,
                'product_discount' => 0,
            ],
        ]);
        return response()->json(compact('cartinfo'));
    }
    public function cart_content(){
        $cartinfo = Cart::instance('pos_shopping')->content();
        // return $cartinfo;
        return view('backEnd.order.cart_content',compact('cartinfo'));
    }
    public function cart_details(){
        $cartinfo = Cart::instance('pos_shopping')->content();
        $discount = 0;
        foreach($cartinfo as $cart){
            $discount += $cart->options->product_discount*$cart->qty;
        }
        // Session::put('product_discount',$discount);
        Session::put('item_discount',$discount);
        
        // return Session::get('item_discount');
        return view('backEnd.order.cart_details',compact('cartinfo'));
    }
    public function cart_increment(Request $request){
        $qty = $request->qty + 1;
        $cartinfo = Cart::instance('pos_shopping')->update($request->id, $qty);
        return response()->json($cartinfo);
    }
    public function cart_decrement(Request $request){
        $qty = $request->qty - 1;
        $cartinfo = Cart::instance('pos_shopping')->update($request->id, $qty);
        return response()->json($cartinfo);
    }
    public function cart_remove(Request $request){
        $cart = Cart::instance('pos_shopping')->content()->where('rowId', $request->id)->first();
        
        $cartDeletedIds = Session::get('cartDeletedIds', []); 
        $deleteId = $cart->options->details_id;
        $cartDeletedIds[] = $deleteId;
        Session::put('cartDeletedIds', $cartDeletedIds);
        
        
        $remove = Cart::instance('pos_shopping')->remove($request->id);
        $cartinfo = Cart::instance('pos_shopping')->content();
        return response()->json($cartinfo);
    }
    public function product_discount(Request $request){
        // dd($request->all());
        $discount = $request->discount;
        $cart = Cart::instance('pos_shopping')->content()->where('rowId', $request->id)->first();
        $cartinfo = Cart::instance('pos_shopping')->update($request->id, [
            'options' => [
                'slug' => $cart->options->slug,
                'image' => $cart->options->image,
                'old_price' => $cart->options->old_price,
                'purchase_price' => $cart->options->purchase_price,
                'product_discount' => $request->discount,
                'details_id' => $cart->options->details_id
            ],
        ]);
        return response()->json($cartinfo);
    }
    public function cart_shipping(Request $request){
        $shipping = ShippingCharge::where(['id' => $request->id])->first();
        Session::put('pos_shipping', $shipping->amount);
        return response()->json($shipping);
    }
    public function cart_clear(Request $request){
        $cartinfo = Cart::instance('pos_shopping')->destroy();
        Session::forget('pos_shipping');
        Session::forget('pos_discount');
        Session::forget('product_discount');
        return redirect()->back();
    }
    public function order_edit($invoice_id){
        $products = Product::select('id','name','new_price','product_code')->where(['status'=>1])->get();
        $shippingcharge = ShippingCharge::where('status',1)->get();
        $order = Order::where('invoice_id',$invoice_id)->first();
        $cartinfo  = Cart::instance('pos_shopping')->destroy();
        $shippinginfo  = Shipping::where('order_id',$order->id)->orderBy('id', 'DESC')->first();
        Session::put('product_discount',$order->discount);
        Session::put('pos_shipping',$order->shipping_charge);
        Session::forget('cartDeletedIds');
        $orderdetails = OrderDetails::where('order_id',$order->id)->get();
        foreach($orderdetails as $ordetails){
            $cartinfo = Cart::instance('pos_shopping')->add([
                'id' => $ordetails->product_id,
                'name' => $ordetails->product_name,
                'qty' => $ordetails->qty,
                'price' => $ordetails->sale_price,
                'options' => [
                    'image' => $ordetails->image->image,
                    'purchase_price' => $ordetails->purchase_price,
                    'product_discount' => $ordetails->product_discount,
                    'details_id' => $ordetails->id,
                ],
            ]);
        }
        $cartinfo  = Cart::instance('pos_shopping')->content();
        return view('backEnd.order.edit',compact('products','cartinfo','shippingcharge','shippinginfo','order'));
    }
    public function order_update(Request $request){
        // dd($request->all());
        // return Session::get('cartDeletedIds', []);
        // return $request;
        // return Cart::instance('pos_shopping')->content();
        $this->validate($request,[
            'name'=>'required',
            'phone'=>'required',
            'address'=>'required',
            'area'=>'required',
        ]);

        if(Cart::instance('pos_shopping')->count() <= 0) {
            Toastr::error('Your shopping empty', 'Failed!');
            return redirect()->back();
        }

        $subtotal = Cart::instance('pos_shopping')->subtotal();
        $subtotal = str_replace(',','',$subtotal);
        $subtotal = str_replace('.00', '',$subtotal);
        $discount = Session::get('pos_discount')+Session::get('product_discount');
        $shippingfee  = ShippingCharge::find($request->area);

        $exits_customer = Customer::where('phone',$request->phone)->select('phone','id')->first();
        if($exits_customer){
            $customer_id = $exits_customer->id;
        }else{
            $password = rand(111111,999999);
            $store              = new Customer();
            $store->name        = $request->name;
            $store->slug        = $request->name;
            $store->phone       = $request->phone;
            $store->password    = bcrypt($password);
            $store->verify      = 1;
            $store->status      = 'active';
            $store->save();
            $customer_id = $store->id;
        }
 
         // order data save
        $order                   = Order::where('id',$request->order_id)->first();
        $order->invoice_id       = rand(11111,99999);
        $order->amount           = ($subtotal + $shippingfee->amount) - $discount;
        $order->discount         = $discount ? $discount : 0;
        $order->shipping_charge  = $shippingfee->amount;
        $order->customer_id      =  $customer_id;
        $order->order_status     = 1;
        $order->note             = $request->note;
        $order->save();


        // shipping data save
        $shipping              =   Shipping::where('order_id',$request->order_id)->first();
        $shipping->order_id    =   $order->id;
        $shipping->customer_id =   $customer_id;
        $shipping->name        =   $request->name;
        $shipping->phone       =   $request->phone;
        $shipping->address     =   $request->address;
        $shipping->area        =   $shippingfee->name;
        $shipping->save();

        // payment data save
        $payment                 =  Payment::where('order_id',$request->order_id)->first();
        $payment->order_id       = $order->id;
        $payment->customer_id    = $customer_id;
        $payment->payment_method = 'Cash On Delivery';
        $payment->amount         = $order->amount;
        $payment->payment_status = 'pending';
        $payment->save();
        
        $cartDeletedIds = Session::get('cartDeletedIds', []);    
        OrderDetails::whereIn('id', $cartDeletedIds)->delete();
        
        
       // order details data save
        // return Cart::instance('pos_shopping')->content();
        foreach(Cart::instance('pos_shopping')->content() as $cart){
            $exists = OrderDetails::where('id',$cart->options->details_id)->first();
            if($exists){
                // dump($cart->options->product_discount);
                $order_details                   =   OrderDetails::find($exists->id);
                $order_details->product_discount =   $cart->options->product_discount;
                $order_details->sale_price       =   $cart->price;
                $order_details->qty              =   $cart->qty;
                $order_details->update();
                
            }else{
                $order_details                   =   new OrderDetails();
                $order_details->order_id         =   $order->id;
                $order_details->product_id       =   $cart->id;
                $order_details->product_name     =   $cart->name;
                $order_details->purchase_price   =   $cart->options->purchase_price;
                $order_details->product_discount =   $cart->options->product_discount;
                $order_details->sale_price       =   $cart->price;
                $order_details->qty              =   $cart->qty;
                $order_details->save();
            }
            
        }
        Cart::instance('pos_shopping')->destroy();
        Session::forget('cartDeletedIds');
        Session::forget('pos_shipping');
        Session::forget('pos_discount');
        Session::forget('product_discount');
        Session::forget('item_discount');
        Toastr::success('Thanks, Your order place successfully', 'Success!');
        return redirect('admin/order/pending');
    }

}
