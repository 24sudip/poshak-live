<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Category;
use App\Models\Product;
use App\Models\District;
use App\Models\CreatePage;
use App\Models\Campaign;
use App\Models\Banner;
use App\Models\ShippingCharge;
use App\Models\SocialMedia;
use Session;
use Toastr;
use Cart;

class FrontendController extends Controller
{


    public function index(){

        $frontcategory = Category::where(['status' => 1])
        ->select('id','name' , 'image', 'slug', 'status')
        ->get();


        $sliders = Banner::where(['status' => 1, 'category_id' => 1])
        ->select('id', 'image', 'link')
        ->get();

        $hotdeal_top = Product::where(['status' => 1, 'topsale' => 1])
        ->select('id', 'name', 'slug','new_price','old_price')
        ->limit(12)
        ->get();

        $hotdeal_bottom = Product::where(['status' => 1, 'topsale' => 1])
        ->select('id', 'name', 'slug','new_price','old_price')
        ->skip(12)
        ->limit(12)
        ->get();

        $products = Product::where(['status' => 1, 'feature_product'=>1])
        ->select('id', 'name', 'slug','new_price','old_price')
        ->paginate(24);


        return view('frontEnd.layouts.pages.index', compact('sliders','frontcategory','hotdeal_top','hotdeal_bottom','products'));

    }

    public function hotdeals(){

        $products = Product::where(['status' => 1, 'topsale' => 1])
        ->select('id', 'name', 'slug','new_price','old_price')
        ->paginate(36);
        return view('frontEnd.layouts.pages.hotdeals', compact('products'));
    }
    public function category ($slug)
    {
        $category = Category::where(['slug'=>$slug,'status'=>1])->first();
        $products = Product::where(['status' => 1, 'category_id' => $category->id])
        ->select('id', 'name', 'slug','new_price','old_price','category_id')
         ->get();

        $childcat = Category::where('parent_id', $category->id)->get();
        if($childcat){
            foreach($childcat as $cat){
                $catpro = Product::where(['status' => 1, 'category_id' => $cat->id])
                ->select('id', 'name', 'slug','new_price','old_price','category_id')
                 ->get();
                 $products = $products->merge($catpro);
            }
        }
        return view('frontEnd.layouts.pages.category', compact('category','products'));
    }
    public function allproducts ()
    {
        // $category = Category::where(['slug'=>$slug,'status'=>1])->first();
        $products = Product::where(['status' => 1])->orderBy('id', 'DESC')
        ->select('id', 'name', 'slug','new_price','old_price','category_id')
         ->paginate(36);
        return view('frontEnd.layouts.pages.allproducts', compact('products'));
    }

    public function details($slug){
        $details = Product::where(['slug' => $slug, 'status' => 1])
            ->with('image', 'images')
            ->firstOrFail();
        $products = Product::where(['category_id' => $details->category_id, 'status' => 1])
            ->with('procolors')
            ->with('prosizes')
            ->with('image')
            ->select('id', 'name', 'slug','new_price','old_price')
            ->get();
        $impproducts = Product::where(['status' => 1])
            ->with('image')
            ->limit(3)
            ->select('id', 'name', 'slug')
            ->get();

        $shippingcharge = ShippingCharge::where('status',1)->get();
        return view('frontEnd.layouts.pages.details', compact('details', 'products','shippingcharge','impproducts'));
    }
    public function livesearch(Request $request){
        $products = Product::select('id', 'name', 'slug','new_price','old_price')
            ->where('status', 1)
            ->with('image');
        if ($request->keyword) {
            $products = $products->where('name', 'LIKE', '%' . $request->keyword . "%");
        }
        if ($request->category) {
            $products = $products->where('category_id', $request->category);
        }
        $products = $products->get();

        if (empty($request->category) && empty($request->keyword)) {
            $products = [];
        }
        return view('frontEnd.layouts.ajax.search', compact('products'));
    }
    public function search(Request $request){
        $products = Product::select('id', 'name', 'slug','new_price','old_price')
            ->where('status', 1)
            ->with('image');
        if ($request->keyword) {
            $products = $products->where('name', 'LIKE', '%' . $request->keyword . "%");
        }
        if ($request->category_id) {
            $products = $products->where('category_id', $request->category_id);
        }
        $products = $products->paginate(36);
        $keyword = $request->keyword;
        return view('frontEnd.layouts.pages.search', compact('products','keyword'));
    }

    public function shipping_charge(Request $request){
        $shipping = ShippingCharge::where(['id' => $request->id])->first();
        Session::put('shipping', $shipping->amount);
        return view('frontEnd.layouts.ajax.cart');
    }

    public function contact(Request $request){
        $socials = SocialMedia::where('status', 1)->get();
        return view('frontEnd.layouts.pages.contact', compact('socials'));
    }

    public function page($slug){
        $page = CreatePage::where('slug', $slug)->firstOrFail();
        return view('frontEnd.layouts.pages.page', compact('page'));
    }
     public function districts(Request $request){
        $areas = District::where(['district'=>$request->id])->pluck('area_name','id');
        return response()->json($areas);
    }
    public function campaign($slug) {
        $campaign_data = Campaign::where('slug', $slug)->with('images')->first();
        $product = Product::where('id', $campaign_data->product_id)
        ->where('status', 1)
        ->with('image', 'images')
        ->first();
        if(!$product){
            Toastr::error('Product not available');
            return redirect()->back();
        }
        Cart::instance('shopping')->destroy();
        $cart_count = Cart::instance('shopping')->count();
        if($cart_count == 0) {
            Cart::instance('shopping')->add([
                'id' => $product->id,
                'name' => $product->name,
                'qty' => 1,
                'price' => $product->new_price,
                'options' => [
                    'slug' => $product->slug,
                    'image' => $product->image->image,
                    'old_price' => $product->old_price,
                    'purchase_price' => $product->purchase_price,
                ],
            ]);
        }
        $shippingcharge = ShippingCharge::where('status',1)->get();
        $select_charge = ShippingCharge::where('status',1)->first();
        Session::put('shipping',$select_charge->amount);
        return view('frontEnd.layouts.pages.campaign.campaign', compact('campaign_data', 'product','shippingcharge', 'slug'));
    }
}
