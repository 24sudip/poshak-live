<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Customer;
use App\Models\District;
use App\Models\Order;
use App\Models\ShippingCharge;
use App\Models\OrderDetails;
use App\Models\Payment;
use App\Models\Shipping;
use App\Models\Product;
use App\Models\Review;
use App\Models\Couponcode;
use App\Models\BillingAddress;
use App\Models\OrderVariant;
use App\Models\Wishlist;
use App\Models\Question;
use App\Models\Attribute;
use Illuminate\Support\Facades\Validator;
use Session;
use Toastr;
use Hash;
use Auth;
use Cart;
use Mail;
use Image;
use DB;
use Str;


class CustomerController extends Controller
{
    function __construct()
    {
        $this->middleware('customer', ['except' => ['register','store','verify','verifyView' ,'resendotp', 'resendcode','account_verify','loginView','login','signin','logout','checkout','forgot_password','forgot_verify','forgot_reset','forgot_store','forgot_resend','order_save','order_success','order_track','order_track_result', 'wishlist']]);
    }



    public function reviewStore(Request $request)
    {
        // dd($request->all());
        $validator = Validator::make($request->all(), [
            'rating' => 'required|integer|min:1|max:5',
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255',
            'review' => 'required|string|min:10|max:1000',
            'image' => 'nullable|image|mimes:webp,jpg,jpeg,png,gif|max:2048',
            'product_id' => 'required|exists:products,id',
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                Toastr::error($error);
            }
            return redirect()->back()->withErrors($validator)->withInput();
        }

        $data = $request->all();

        if($request->file('image')){
            $image = $request->file('image');
            $name =  time().'-'.$image->getClientOriginalName();
            $name = strtolower(preg_replace('/\s+/', '-', $name));
            // $uploadPath = 'public/uploads/review/';
            $uploadPath = 'uploads/review/';
            $image->move($uploadPath,$name);
            $imageUrl =$uploadPath.$name;
            $data['image'] = $imageUrl;
        }


        Review::create($data);

        Toastr::success('Your review has been submitted successfully.');
        return redirect()->back();
    }


    // =============== Login (OTP) & Logout ===============
    public function loginView() {

            if (Auth::guard('customer')->check()) {
                // return redirect()->route('customer.dashboard');
                return redirect('/');
            }

            return view('frontEnd.layouts.customer.login');
        }

    public function login(Request $request) {
        $request->validate([
            'phone' => 'required',
        ]);

        // dd($request->all());

        $customer = Customer::where('phone', $request->phone)->first();

        $verifyToken = rand(1111, 9999);

        if ($customer != NULL) {
            $customer->verify = $verifyToken;
            $customer->password    = bcrypt($verifyToken);
            $customer->status      = 0;
            $customer->save();
        } else {
            $customer               = new Customer();
            $customer->phone        = $request->phone;
            $customer->name         = '';
            $customer->slug         = '';
            $customer->verify       = $verifyToken;
            $customer->password     = bcrypt($verifyToken);
            $customer->status       = 0;
            $customer->save();
        }

        $url  = "https://api.sms.net.bd/sendsms";
        $data = [
            "api_key" => "UT4mfbTdRpqM7i8q50F7X12n4yKq6N4goTm85w5E",
            "to"      => '88' . $customer->phone,
            "msg"     => "Your verify Token is $verifyToken ,Thanks for using Ready Electronics",
        ];

        $curl = curl_init();

        curl_setopt_array($curl, array(
          CURLOPT_URL => $url,
          CURLOPT_RETURNTRANSFER => true,
          CURLOPT_ENCODING => '',
          CURLOPT_MAXREDIRS => 10,
          CURLOPT_TIMEOUT => 0,
          CURLOPT_FOLLOWLOCATION => true,
          CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
          CURLOPT_CUSTOMREQUEST => 'POST',
          CURLOPT_POSTFIELDS => json_encode($data),
          CURLOPT_HTTPHEADER => array(
            'Content-Type: application/json',
            'Cookie: PHPSESSID=mm7vl8234lptvjqp8cs5556jsp'
          ),
        ));

        $response = curl_exec($curl);

        curl_close($curl);

        Session::put('verifyPhone', $request->phone);

        return redirect('/customer/verify');
    }

    public function verifyView() {
        $phone = Session::get('verifyPhone');

        if (!$phone) {
            return redirect()->route('customer.login');
        }

        return view('frontEnd.layouts.customer.verify', compact('phone'));
    }

    public function resendcode(Request $request) {
        $phone = Session::get('verifyPhone');

        if (!$phone) {
            return redirect()->route('customer.login');
        }

        // dd($phone);

        $findcustomer               = Customer::where('phone', $phone)->first();
        $verifyToken                = rand(1111, 9999);
        $findcustomer->verify       = $verifyToken;
        $findcustomer->save();

        $url  = "https://api.sms.net.bd/sendsms";
        $data = [
            "api_key" => "UT4mfbTdRpqM7i8q50F7X12n4yKq6N4goTm85w5E",
            "to"      => '88' . $findcustomer->phone,
            "msg"     => "Your verify Token is $verifyToken ,Thanks for using Ready Electronics",
        ];

        $curl = curl_init();

        curl_setopt_array($curl, array(
          CURLOPT_URL => $url,
          CURLOPT_RETURNTRANSFER => true,
          CURLOPT_ENCODING => '',
          CURLOPT_MAXREDIRS => 10,
          CURLOPT_TIMEOUT => 0,
          CURLOPT_FOLLOWLOCATION => true,
          CURLOPT_HTTP_VERSION => CURL_HTTP_VERSION_1_1,
          CURLOPT_CUSTOMREQUEST => 'POST',
          CURLOPT_POSTFIELDS => json_encode($data),
          CURLOPT_HTTPHEADER => array(
            'Content-Type: application/json',
            'Cookie: PHPSESSID=mm7vl8234lptvjqp8cs5556jsp'
          ),
        ));

        $response = curl_exec($curl);

        curl_close($curl);

        Toastr::success('message', 'OTP Resend to the Phone number!!');
        return redirect()->back();

    }

    public function verify(Request $request) {

        if (!$request->verifyToken) {
            return redirect()->back();
        }

        $customerphone = Session::get('verifyPhone');

        $verified        = Customer::where('phone', $customerphone)->first();
        $verifydbtoken   = $verified->verify;
        $verifyformtoken = $request->verifyToken;

        if ($verifydbtoken == $verifyformtoken) {
            $verified->verify       = 1;
            $verified->status       = 1;
            $verified->save();
            $credentials = ['phone' => $customerphone, 'password' => $request->verifyToken];

            Auth::guard('customer')->login($verified);

            // Toastr::success('message', 'Logged In Successfully!!');

            if (Auth::guard('customer')->check()) {
                Toastr::success('message', 'Logged In Successfully!!');

                Session::forget('verifyPhone');

                return redirect()->route('customer.account');
                // return redirect('/');
            } else {
                return redirect()->back()->withErrors(['error' => 'Unable to log in the customer.']);
            }

        } else {
            Toastr::error('message', 'Token not matched!!');
            return redirect()->back();
        }

    }

    public function logout() {

        if (auth()->guard('customer')->check()) {

            auth()->guard('customer')->logout();

            if (!auth()->guard('customer')->check()) {
                Toastr::success('message', 'Logout successfully!!');
                return redirect('/');
            } else {
                Toastr::error('message', 'Logout failed!!');
                return redirect()->back();
            }

        } else {
            Toastr::error('message', 'No user is currently logged in!!');
                return redirect()->back();
        }

    }
    // ===========================================

    public function account(){
        $orders     = Order::where('customer_id', Auth::guard('customer')->user()->id)->with('status', 'orderdetails', 'shipping', 'customer', 'payment')->latest()->get();
        // dd($orders->toArray());
        $address    = BillingAddress::first();
        $customer   = Customer::where('id', auth()->guard('customer')->user()->id)->first();
        $wishlists  = Wishlist::with('product.image')->where('customer_id', auth()->guard('customer')->user()->id)->latest()->get();

        return view('frontEnd.layouts.customer.account', compact('orders', 'address', 'customer', 'wishlists'));
    }

    // ================ Order Details (customer) ==============
    public function order_details($id){
        $order = Order::findOrFail($id);
        $order_details = OrderDetails::with('order_variants')->where('order_id', $id)->latest()->get();
        // dd($order_details->toArray());
        return view('frontEnd.layouts.customer.order_details', compact('order_details', 'order'))->with('activeTab', 'orders');
    }

    // ============== Billing Address (Update)(customer) ===========
    public function address_update(Request $request){
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'phone' => 'required|numeric|min:11',
            'email' => 'required|email|max:255',
            'address' => 'required|string|max:500',
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                Toastr::error($error);
            }
            return redirect()->back()->withErrors($validator)->withInput()->with('activeTab', 'address-error');
        }

        // dd($request->all());

        $data = BillingAddress::first();
        $data->update($request->all());
        Toastr::success('Success! Address updated successfully!!');
        return redirect()->back()->with('activeTab', 'address');
    }

    // ============== Account (Update)(customer) ===========
    public function account_update(Request $request){
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            // 'phone' => 'required|numeric|min:11',
            // 'email' => 'required|email|max:255',
            'address' => 'required|string|max:500',
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                Toastr::error($error);
            }
            return redirect()->back()->withErrors($validator)->withInput()->with('activeTab', 'account');
        }

        // dd($request->all());
        $data = $request->all();

        $data['slug'] = \Str::slug($request->name);

        $customer = Customer::findOrFail(auth()->guard('customer')->user()->id);
        $customer->name = $request->name;
        $customer->slug = $data['slug'];
        $customer->email = $request->email;
        $customer->address = $request->address;
        $customer->save();

        Toastr::success('Success! Account data updated successfully!!');
        return redirect()->back()->with('activeTab', 'account');
    }

    public function checkout(){
        $shippingcharge = ShippingCharge::where('status',1)->get();
        $select_charge = ShippingCharge::where('status',1)->first();
        Session::put('shipping',$select_charge->amount);
        return view('frontEnd.layouts.customer.checkout',compact('shippingcharge'));
    }

    // =============== Coupon Apply ===============
    public function couponapply(Request $request) {
        if(session()->has('discountCoupon') || session()->has('discountAmount')){
            session()->forget('discountCoupon');
            session()->forget('discountAmount');
        }

        $findcoupon = Couponcode::where('couponcode', $request->couponcode)->first();

        if ($findcoupon == NULL) {
            Toastr::error('Opps! Your enter coupon code not valid');
        } else {
            $cartamount  = $request->cartamount;
            $currentdate = date('Y-m-d');
            $expairdate  = $findcoupon->expairdate;

            if ($currentdate <= $expairdate) {

                if ($cartamount >= $findcoupon->buyammount) {

                    if ($cartamount >= $findcoupon->buyammount) {
                        Session::put('discountCoupon', $findcoupon->couponcode);
                        Toastr::success('Success! Your coupon code accepted');

                        if ($findcoupon->offertype == 1) {
                            $discountammount = (($cartamount * $findcoupon->amount) / 100);
                            Session::put('discountAmount', $discountammount);

                        } else {
                            $discountammount = $findcoupon->amount;
                            Session::put('discountAmount', $discountammount);
                        }

                        return redirect()->back();
                    }

                } else {
                    Toastr::error('Opps!  Your total shopping amount not available for offer');

                    return response()->json(['status' => 'lowamount', 'message' => 'Opps!  Your total shopping amount not available for offer']);
                }

            } else {
                Toastr::error('Opps!  Sorry your promo code date expaire');
            }

        }

        return redirect()->back();
    }

    public function order_save(Request $request){
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'phone' => 'required|numeric|digits:11',
            // min:11
            
            'email' => 'nullable|email',
            'address' => 'required|string|max:500',
             'thana' => 'required|string|max:500',
              'zilla' => 'required|string|max:500',
            'order_note' => 'nullable|string|max:500',
        ]);

    
    
        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                Toastr::error($error);
            }
            return redirect()->back()->withErrors($validator)->withInput();
        }

        // dd($request->all());
        // dump(Cart::instance('shopping')->content());
        
        Cart::instance('shopping')->content();
        if(Cart::instance('shopping')->count() <= 0) {
            Toastr::error('Your shopping empty', 'Failed!');
            return redirect()->back();
        }

        // $subtotal = Cart::instance('shopping')->subtotal();
        // $subtotal = str_replace(',','',$subtotal);
        // $subtotal = str_replace('.00', '',$subtotal);
        $subtotal = 0;
        foreach (Cart::instance('shopping')->content() as $value) {
            $extra_price = collect($value->options->attributes)->sum('attribute_price');
            $item_price = ($value->price + $extra_price) * $value->qty;
            $subtotal += $item_price;

            // foreach($value->options->attributes as $row){
            //     // dump($row);
            //     // $variant_attribute = json_encode($row);
            //     // dump($variant_attribute);
            // }
        }
        // dump($subtotal);
        // dd();

        $discount = Session::get('discountAmount') ?? 0;
        $shippingfee  = ShippingCharge::find($request->shippingcharge_id);
       
        // $customer_id = auth()->guard('customer')->user()->id;



               $customer_id = null;

    // Check if customer is authenticated
    if (Auth::guard('customer')->check()) {
        $customer_id = Auth::guard('customer')->user()->id;
    } else {
        // Check if phone number exists
        $customer = Customer::where('phone', $request->phone)->first();
        
        if ($customer) {
            // If customer exists, get the ID and log them in
            $customer_id = $customer->id;
            Auth::guard('customer')->login($customer);
        } else {
            // If no customer with this phone, register a new one
            $slug = \Str::slug($request->name);
            $customer               = new Customer();
            $customer->phone        = $request->phone;
            $customer->name         = $request->name;
            $customer->slug         = $slug;
            $customer->verify       = 1; // Assuming verified by default
            $customer->password     = bcrypt($request->phone);
            $customer->status       = 1; // Active status
            $customer->save();

            // Log in the newly registered customer
            Auth::guard('customer')->login($customer);

            // Get the newly created customer's ID
            $customer_id = $customer->id;
        }
    }
       
        // dump($shippingfee);
        // dd();

         // order data save
        $order                   = new Order();
        $order->invoice_id       = rand(11111,99999);
        $order->amount           = ($subtotal + $shippingfee->amount) - $discount;
        $order->discount         = $discount;
        $order->shipping_charge  = $shippingfee->amount;
        $order->customer_id      = $customer_id;
        $order->customer_ip      = request()->ip();
        $order->order_status     = 1;
        $order->note             = $request->order_note ?? '';
        $order->save();

        // shipping data save
        $shipping              =   new Shipping();
        $shipping->order_id    =   $order->id;
        $shipping->customer_id =   $customer_id;
        $shipping->name        =   $request->name;
        $shipping->phone       =   $request->phone;
        $shipping->email       =   $request->email;
        $shipping->address     =   $request->address;
        
        $shipping->thana    =   $request->thana;
        $shipping->zilla    =   $request->zilla ;
        $shipping->area      =   $shippingfee->name;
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
        foreach(Cart::instance('shopping')->content() as $cart){
          
            $order_details                  =   new OrderDetails();
            $order_details->order_id        =   $order->id;
            $order_details->product_id      =   $cart->id;
            $order_details->product_name    =   $cart->name;
            $order_details->purchase_price  =   $cart->options->purchase_price;
            // $order_details->product_color   =   $cart->options->size;
            $order_details->product_color =   $cart->options->size . ' - ' . $cart->options->color;
            $order_details->sale_price      =   $cart->price;
            $order_details->qty             =   $cart->qty;
            $order_details->save();

            // foreach($value->options->attributes as $row){
            // foreach($cart->options->attributes as $row){
            //     // dd($order_details->id);
            //     $order_variant = OrderVariant::create([
            //         'orderdetails_id' => $order_details->id,
            //         'variant_name' => $row['variant_name'],
            //         'attribute_name' => $row['attribute_name'],
            //         'attribute_price' => $row['attribute_price'],
            //     ]);
            //     // dump($order_variant->toArray());
            // }

            $product = Product::find($order_details->product_id);
            $product->stock -= $order_details->qty;
            $product->save();
             $variant_id = $cart->options->variant_id;
            // dd($variant_id);
          
        $variant_id = $cart->options->variant_id;
  $size = $cart->options->size; 
        $attribute = Attribute::where('variant_id', $variant_id)->where('attribute_size', $size) ->first();
      
        
        if ($attribute) {
            $attribute->attribute_qty -= $order_details->qty;
            $attribute->save();
        }
  
            
            
            
        }

        Cart::instance('shopping')->destroy();

        Session::forget('shipping');
        Session::forget('discountCoupon');
        Session::forget('discountAmount');

        Toastr::success('Thanks, Your order place successfully', 'Success!');
        // return redirect('/');
        return redirect()->route('customer.account')->with('activeTab', 'orders');
        // return redirect('customer/order-success/'.$order->id);
    }

    public function orders()
    {
        $orders = Order::where('customer_id',Auth::guard('customer')->user()->id)->with('status')->latest()->get();
        return view('frontEnd.layouts.customer.orders',compact('orders'));
    }
    public function order_success($id) {
        $order = Order::where('id',$id)->with('orderdetails','payment','shipping','customer')->firstOrFail();
        return view('frontEnd.layouts.customer.order_success',compact('order'));
    }
    public function invoice(Request $request)
    {
        $order = Order::where(['id'=>$request->id,'customer_id'=>Auth::guard('customer')->user()->id])->with('orderdetails','payment','shipping','customer')->firstOrFail();
        return view('frontEnd.layouts.customer.invoice',compact('order'));
    }
    public function order_note(Request $request)
    {
        $order = Order::where(['id'=>$request->id,'customer_id'=>Auth::guard('customer')->user()->id])->firstOrFail();
        return view('frontEnd.layouts.customer.order_note',compact('order'));
    }

    // public function profile_edit(Request $request)
    // {
    //     $profile_edit = Customer::where(['id'=>Auth::guard('customer')->user()->id])->firstOrFail();
    //     $districts = District::distinct()->select('district')->get();
    //     $areas = District::where(['district'=>$profile_edit->district])->select('area_name','id')->get();
    //     return view('frontEnd.layouts.customer.profile_edit',compact('profile_edit','districts','areas'));
    // }
    // public function profile_update(Request $request)
    // {
    //     $update_data = Customer::where(['id'=>Auth::guard('customer')->user()->id])->firstOrFail();

    //     $image = $request->file('image');
    //     if($image){
    //         // image with intervention
    //         $name =  time().'-'.$image->getClientOriginalName();
    //         $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp',$name);
    //         $name = strtolower(Str::slug($name));
    //         $uploadpath = 'public/uploads/category/';
    //         $imageUrl = $uploadpath.$name;
    //         $img=Image::make($image->getRealPath());
    //         $img->encode('webp', 90);
    //         $width = 120;
    //         $height = 120;
    //         $img->resize($width, $height);
    //         $img->save($imageUrl);
    //         $imageUrl = $imageUrl;
    //     }else{
    //         $imageUrl = $update_data->image;
    //     }

    //     $update_data->name        =   $request->name;
    //     $update_data->phone       =   $request->phone;
    //     $update_data->email       =   $request->email;
    //     $update_data->address     =   $request->address;
    //     $update_data->district    =   $request->district;
    //     $update_data->area        =   $request->area;
    //     $update_data->image       =   $imageUrl;
    //     $update_data->save();

    //     Toastr::success('Your profile update successfully', 'Success!');
    //    return redirect()->route('customer.account');
    // }
    // public function change_pass(){
    //     return view('frontEnd.layouts.customer.change_password');
    // }

    //  public function password_update(Request $request)
    // {
    //     $this->validate($request, [
    //         'old_password'=>'required',
    //         'new_password'=>'required',
    //         'confirm_password' => 'required_with:new_password|same:new_password|'
    //     ]);

    //     $customer = Customer::find(Auth::guard('customer')->user()->id);
    //     $hashPass = $customer->password;

    //     if (Hash::check($request->old_password, $hashPass)) {

    //         $customer->fill([
    //             'password' => Hash::make($request->new_password)
    //         ])->save();

    //         Toastr::success('Success', 'Password changed successfully!');
    //         return redirect()->route('customer.account');
    //     }else{
    //         Toastr::error('Failed', 'Old password not match!');
    //         return redirect()->back();
    //     }
    // }

    public function order_track(){
        return view('frontEnd.layouts.customer.order_track');
    }

    public function order_track_result(Request $request){
        $order = DB::table('orders')
        ->join('shippings','orders.id','=','shippings.order_id')
        ->where(['shippings.phone' => $request->phone, 'orders.invoice_id' => $request->invoice_id])
        ->first();
        return view('frontEnd.layouts.customer.tracking_result',compact('order'));
    }


    public function wishlist(Request $request)
    {
        // Check if the user is logged in
        if (!auth()->guard('customer')->check()) {
            return response()->json(['success' => false, 'message' => 'Please login first']);
        }

        $productId = $request->product_id;
        $customerId = auth()->guard('customer')->user()->id;

        // Check if the product is already in the wishlist
        $wishlist = Wishlist::where('customer_id', $customerId)->where('product_id', $productId)->first();
        if (!$wishlist) {
            Wishlist::create([
                'customer_id' => $customerId,
                'product_id' => $productId
            ]);
            return response()->json(['success' => 'add', 'message' => 'Product added to wishlist']);
        }else{
            $wishlist->delete();
            return response()->json(['success' => 'remove', 'message' => 'Product remove from wishlist']);
        }

    }

    // ---------- wishlist (customer) ---------
    public function wishlistRemove(Request $request){
        // dd($request->all());
        if(!$request->wishlist_id){
            Toastr::error('First select a item!!');
            return redirect()->back()->with('activeTab', 'wishlists');
        }

        $wishlist = Wishlist::findOrFail($request->wishlist_id);
        if(!$wishlist){
            Toastr::error('Not found in wishlist!!');
            return redirect()->back()->with('activeTab', 'wishlists');
        }

        $wishlist->delete();
        Toastr::success('Product remove from wishlist successfully!!');
        return redirect()->back()->with('activeTab', 'wishlists');
    }


    public function questionAdd(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'question' => 'required|string',
            'product_id' => 'required|exists:products,id',
        ]);

        if ($validator->fails()) {
            foreach ($validator->errors()->all() as $error) {
                Toastr::error($error);
            }
            return redirect()->back()->withErrors($validator)->withInput();
        }

        if (!auth()->guard('customer')->check()) {
            Toastr::error('Please login first!!');
            return redirect()->back();
        }

        Question::create([
            'customer_id' => auth()->guard('customer')->user()->id,
            'product_id' => $request->product_id,
            'question' => $request->question,
            'status' => 'pending',
        ]);

        Toastr::success('Question send successfully!!');
        return redirect()->back();
    }




}
