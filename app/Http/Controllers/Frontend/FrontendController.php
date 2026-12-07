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
use App\Models\Section;
use App\Models\Attribute;
use App\Models\ShippingCharge;
use App\Models\SocialMedia;
use App\Models\Concern;
use App\Models\Offercategory;
use App\Models\ProductOffercategory;
use App\Models\Brand;
use App\Models\About;
use App\Models\Outlet;
use App\Models\Magazine;
use Session;
use Toastr;
use Cart;

class FrontendController extends Controller
{


    public function index(){

        // -------------- Testing Catgory, Subcategory & Childcategory ----------
        // $data = Category::where('parent_id', 0)->whereStatus(1)->get();
        // $data = Category::with('categories')->where('parent_id', 0)->whereStatus(1)->get();
        // $data = Category::with('categories.childrenCategories')->where('parent_id', 0)->whereStatus(1)->get();
        // $data = Category::with('categories')->where('id', 2)->whereStatus(1)->get();
        // $data = Category::with('categories.childrenCategories')->where('id', 2)->whereStatus(1)->get();
        // $data = Category::with('category')->where('id', 27)->whereStatus(1)->get();
        // $data = Category::with('categories')->where('id', 27)->whereStatus(1)->get();
        // $data = Category::with('category')->where('id', 44)->whereStatus(1)->get();
        // $data = Category::with('category.category')->where('id', 44)->whereStatus(1)->get();
        // dd($data->toArray());
        // ---------------------------------------------------------------------
        $data['sections'] = Section::where(['status' => 1])->get();
        
        $data['frontcategory'] = Category::where('parent_id', 0)
                        ->where(['status' => 1])
                        ->select('id','name' , 'image', 'slug', 'status')
                        ->latest()
                        ->limit(6)
                        ->get();

        $data['sliders'] = Banner::where(['status' => 1, 'category_id' => 1])
                    ->select('id', 'image', 'link')
                    ->get();

        $data['concerns'] = Concern::where(['status' => 1])
                    ->select('id', 'link', 'image')
                    ->latest()
                    ->get();

        $data['bestsells'] = Product::with('image')->where(['status' => 1, 'topsale' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->limit(4)
                    ->get();
        
        $data['newarivals'] = Product::with('image')->where(['status' => 1, 'new_arival' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->limit(4)
                    ->get();
        
        $data['trendings'] = Product::with('image')->where(['status' => 1, 'trending' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->limit(4)
                    ->get();
                    
        $data['feature_products'] = Product::with('image')->where(['status' => 1, 'feature_product' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->limit(4)
                    ->get();
// dd($data);
        return view('frontEnd.layouts.pages.index', $data);
    }

    public function hotdeals(){

        $products = Product::where(['status' => 1, 'topsale' => 1])
        ->select('id', 'name', 'slug','new_price','old_price')
        ->paginate(36);
        return view('frontEnd.layouts.pages.hotdeals', compact('products'));
    }
    
    public function newArivalProduct(){

        $data['newarivals'] = Product::with('image')->where(['status' => 1, 'new_arival' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->paginate(36);
        
        
        return view('frontEnd.layouts.pages.newarival', $data);
    }
    
    public function featuredProduct(){
            
        $data['feature_products'] = Product::with('image')->where(['status' => 1, 'feature_product' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->paginate(36);
                    
        return view('frontEnd.layouts.pages.featured', $data);
    }
    
    public function trendingProduct(){

        $data['trendings'] = Product::with('image')->where(['status' => 1, 'trending' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->paginate(36);
                    
        return view('frontEnd.layouts.pages.trending', $data);
    }
    
    public function bestSale(){
        
        $data['bestsells'] = Product::with('image')->where(['status' => 1, 'topsale' => 1])
                    ->select('id', 'name', 'slug','new_price','old_price')
                    ->paginate(36);
        return view('frontEnd.layouts.pages.bestsell', $data);
    }
    
    public function category(Request $request, $slug)
    {
        // dd($request->all());
        
        $topbanner = Banner::where(['status' => 1, 'category_id' => 3])
        ->select('id', 'image', 'link')
        ->first();
        // dd($topbanner->toArray());

        $category = Category::with('categories.childrenCategories', 'products.variants.attributes')
        ->where(['slug'=>$slug,'status'=>1])
        ->first();
        // dd($category->toArray());
        
        $topsellCount = Product::where(['category_id' => $category->id, 'status' => 1,'topsale' => 1])->count();
        // dd($topsellCount);

        $products = Product::where(['status' => 1, 'category_id' => $category->id])
            // ->with('variants.attributes')
            ->select('id', 'name', 'slug','new_price','old_price','category_id');
            // ->get();

        if($request->min_price && $request->max_price){
            $products = $products->where('new_price', '>=', $request->min_price)->where('new_price', '<=', $request->max_price);
        }
        if($request->brand){
            $products = $products->whereIn('brand_id', $request->brand);
        }
        if($request->topsale == 'topsale'){
            $products = $products->where(['status' => 1,'topsale' => 1]);
        }
        if($request->filter == 2){
            $products = $products->orderBy('new_price', 'asc')->get();
        }
        elseif($request->filter == 3){
            $products = $products->orderBy('new_price', 'desc')->get();
        }
        else{
            $products = $products->get();
            // dd($products->toArray());
        }
        

        if($category->categories->count() > 0){
            foreach($category->categories as $subcategory){
                $subProducts = Product::where(['status' => 1, 'category_id' => $subcategory->id])
                ->select('id', 'name', 'slug','new_price','old_price','category_id')
                 ->get();
                 $products = $products->merge($subProducts);

                 if($subcategory->childrenCategories->count() > 0){
                     foreach($subcategory->childrenCategories as $childcategory){
                         $childProducts = Product::where(['status' => 1, 'category_id' => $childcategory->id])
                         ->select('id', 'name', 'slug','new_price','old_price','category_id')
                          ->get();
                          $products = $products->merge($childProducts);
                     }
                 }

            }
        }
        // dd($products->toArray());

        $categories = Category::with('products')->whereStatus(1)->latest()->get();

        $allCategories = Category::withCount(['products' => function ($query) {
                    $query->where('status', 1); // Filter products with status = 1
                }])
                ->with(['products' => function ($query) {
                    $query->where('status', 1); // Load products with status = 1
                }])
                ->whereStatus(1)
                ->where('parent_id', 0)
                ->orderBy('name', 'asc')
                ->get();
        // dd($allCategories->toArray());

        // $allBrands = Brand::withCount('products')
        //         ->whereStatus(1)
        //         ->orderBy('name', 'asc')
        //         ->get();
        $allBrands = Brand::withCount(['products' => function ($query) {
                    $query->where('status', 1); // Count only products where status == 1
                }])
                ->whereStatus(1) // Only brands with status == 1
                ->orderBy('name', 'asc')
                ->get();
        // dd($allBrands->toArray());

        $minPrice = $products->min('new_price') ?? 0;
        $maxPrice = $products->max('new_price') ?? 0;
        // dd($minPrice);
        // dd($maxPrice);

        return view('frontEnd.layouts.pages.category', compact('category','products', 'categories', 'allCategories', 'allBrands', 'minPrice', 'maxPrice', 'topbanner', 'topsellCount'));
    }

    // public function offercategory($slug){
    //     $category = Offercategory::with('products')->where(['slug'=>$slug,'status'=>1])->first();
    //     // dd($category->productIds());

    //     // ========== It's also work =========
    //     // $product_ids = ProductOffercategory::where('offercategory_id', $category->id)->pluck('product_id')->toArray();
    //     // $products = Product::where(['status' => 1])
    //     //         ->whereIn('id', $product_ids)
    //     //         ->select('id', 'name', 'slug','new_price','old_price','category_id')
    //     //         ->get();
    //     // dd($products->toArray());
    //     // ===================================

    //     $products = Product::where(['status' => 1])
    //             ->whereIn('id', $category->productIds())
    //             ->select('id', 'name', 'slug','new_price','old_price','category_id')
    //             ->get();

    //     return view('frontEnd.layouts.pages.category', compact('category','products'));
    // }


    public function offercategory(Request $request, $slug){
        $topbanner = Banner::where(['status' => 1, 'category_id' => 4])
        ->select('id', 'image', 'link')
        ->first();
        // dd($topbanner->toArray());
        
        $category = Offercategory::with('products')->where(['slug'=>$slug,'status'=>1])->first();
        // dd($category->productIds());
        
        $topsalecat = Offercategory::with(['products' => function($query) {
            $query->where('topsale', 1)
                  ->where('status', 1);
        }])->where(['slug' => $slug, 'status' => 1])->first();
        // Get the product IDs
        $topsaleProductIds = $topsalecat->products->pluck('id')->toArray(); 
        $topsellCount = $topsalecat->products->count(); 
        // dd($topsellCount);


        // ========== It's also work =========
        // $product_ids = ProductOffercategory::where('offercategory_id', $category->id)->pluck('product_id')->toArray();
        // $products = Product::where(['status' => 1])
        //         ->whereIn('id', $product_ids)
        //         ->select('id', 'name', 'slug','new_price','old_price','category_id')
        //         ->get();
        // dd($products->toArray());
        // ===================================

        $products = Product::where(['status' => 1])
                ->whereIn('id', $category->productIds())
                ->select('id', 'name', 'slug','new_price','old_price','category_id');
                // ->get();


        if($request->min_price && $request->max_price){
            $products = $products->where('new_price', '>=', $request->min_price)->where('new_price', '<=', $request->max_price);
        }
        if($request->brand){
            $products = $products->whereIn('brand_id', $request->brand);
        }
        if($request->topsale == 'topsale'){
            $products = $products->where(['status' => 1,'topsale' => 1]);
        }
        if($request->filter == 2){
            $products = $products->orderBy('new_price', 'asc')->get();
        }
        elseif($request->filter == 3){
            $products = $products->orderBy('new_price', 'desc')->get();
        }
        else{
            $products = $products->get();
            // dd($products->toArray());
        }


        $categories = Category::with('products')->whereStatus(1)->latest()->get();

        $allCategories = Category::withCount('products')
                ->with('products')
                ->whereStatus(1)
                ->where('parent_id', 0)
                ->orderBy('name', 'asc')
                ->get();
        // dd($allCategories->toArray());

        $allBrands = Brand::withCount('products')
                ->whereStatus(1)
                ->orderBy('name', 'asc')
                ->get();
        // dd($allBrands->toArray());

        $minPrice = $products->min('new_price') ?? 0;
        $maxPrice = $products->max('new_price') ?? 0;


        return view('frontEnd.layouts.pages.category', compact('category','products', 'categories', 'allCategories', 'allBrands', 'minPrice', 'maxPrice', 'topbanner', 'topsellCount'));
    }


    public function brand(Request $request, $slug){
        $topbanner = Banner::where(['status' => 1, 'category_id' => 5])
        ->select('id', 'image', 'link')
        ->first();
        // dd($topbanner->toArray());
        
        $category = Brand::with('products')->where(['slug'=>$slug,'status'=>1])->first();
        // dd($category->id);
        
        $topsellCount = Product::where(['brand_id' => $category->id, 'status' => 1,'topsale' => 1])->count();
        // dd($topsellCount);

        $products = Product::where(['status' => 1])
                ->where('brand_id', $category->id)
                ->select('id', 'name', 'slug','new_price','old_price','category_id');
                // ->get();

        if($request->min_price && $request->max_price){
            $products = $products->where('new_price', '>=', $request->min_price)->where('new_price', '<=', $request->max_price);
        }
        if($request->brand){
            $products = $products->whereIn('brand_id', $request->brand);
        }
        if($request->topsale == 'topsale'){
            $products = $products->where(['status' => 1,'topsale' => 1]);
        }
        if($request->filter == 2){
            $products = $products->orderBy('new_price', 'asc')->get();
        }
        elseif($request->filter == 3){
            $products = $products->orderBy('new_price', 'desc')->get();
        }
        else{
            $products = $products->get();
            // dd($products->toArray());
        }


        $categories = Category::with('products')->whereStatus(1)->latest()->get();

        $allCategories = Category::withCount('products')
                ->with('products')
                ->whereStatus(1)
                ->where('parent_id', 0)
                ->orderBy('name', 'asc')
                ->get();
        // dd($allCategories->toArray());

        $allBrands = Brand::withCount('products')
                ->whereStatus(1)
                ->orderBy('name', 'asc')
                ->get();
        // dd($allBrands->toArray());

        $minPrice = $products->min('new_price') ?? 0;
        $maxPrice = $products->max('new_price') ?? 0;


        return view('frontEnd.layouts.pages.category', compact('category','products', 'categories', 'allCategories', 'allBrands', 'minPrice', 'maxPrice', 'topbanner', 'topsellCount'));
    }






    public function allproducts ()
    {
        // $category = Category::where(['slug'=>$slug,'status'=>1])->first();
        $products = Product::where(['status' => 1])->orderBy('id', 'DESC')
        ->select('id', 'name', 'slug','new_price','old_price','category_id')
         ->paginate(36);
        return view('frontEnd.layouts.pages.allproducts', compact('products'));
    }

public function details($slug)
{
    // Fetch product details along with related data
    $details = Product::where(['slug' => $slug, 'status' => 1])
        ->with('image', 'images', 'brand', 'reviews', 'variants.attributes', 'questions.user', 'questions.customer', 'wishlist')
        ->firstOrFail();

    // Initialize an array to store attribute images grouped by product_id
   $attributeImages = [];

if (!empty($details->variants)) {
    foreach ($details->variants as $variant) {
        if (!empty($variant->attributes)) {
            foreach ($variant->attributes as $attribute) {
                
                $images = json_decode($attribute->attribute_image, true);

                if (!empty($images) && is_array($images)) {
                    $attributeId = $attribute->id;

                    // Ensure the array is set for this attribute_id
                    if (!isset($attributeImages[$attributeId])) {
                        $attributeImages[$attributeId] = [];
                    }

                    // Store images under the respective attribute_id
                    $attributeImages[$attributeId] = array_merge($attributeImages[$attributeId], $images);
                }
            }
        }
    }
}

     
     
     // Initialize an empty array to store first images
    $firstAttributeImages = [];

    // Loop through variants and attributes
    if (!empty($details->variants)) {
        foreach ($details->variants as $variant) {
            if (!empty($variant->attributes)) {
                foreach ($variant->attributes as $attribute) {
                    $images = json_decode($attribute->attribute_image, true);

                    // Check if images exist and take only the first image
                    if (!empty($images) && is_array($images)) {
                        $firstAttributeImages[] = $images[0]; // Store first image
                    }
                }
            }
        }
    }
    
    
    
    // Fetch related products
    $products = Product::where(['category_id' => $details->category_id, 'status' => 1])
        ->with('procolors', 'prosizes', 'image', 'reviews', 'wishlist')
        ->select('id', 'name', 'slug', 'new_price', 'old_price')
        ->limit(12)
        ->get();

    $impproducts = Product::where(['status' => 1])
        ->with('image', 'reviews')
        ->limit(3)
        ->select('id', 'name', 'slug')
        ->get();

    $shippingcharge = ShippingCharge::where('status', 1)->get();
    $averageRating = $details->averageRating() ?? 0;

    // Pass data to the view
    return view('frontEnd.layouts.pages.details', [
        'attributeImages' => $attributeImages,
         // Get attribute_id from query string
        'firstAttributeImages' => $firstAttributeImages,
        'details' => $details,
        'products' => $products,
        'shippingcharge' => $shippingcharge,
        'impproducts' => $impproducts,
        'averageRating' => $averageRating
    ]);
}
    public function olddetails($slug){
       
        $details = Product::where(['slug' => $slug, 'status' => 1])
            ->with('image', 'images', 'brand', 'reviews','variants.attributes', 'questions.user', 'questions.customer', 'wishlist')
            ->firstOrFail();
          $attributeImages = [];
    if (!empty($details->variants)) {
        foreach ($details->variants as $variant) {
            if (!empty($variant->attributes)) {
                foreach ($variant->attributes as $attribute) {
                    $images = json_decode($attribute->attribute_image, true);
                    if (!empty($images) && is_array($images)) {
                        $attributeImages = array_merge($attributeImages, $images);
                    }
                }
            }
        }
    }

        $products = Product::where(['category_id' => $details->category_id, 'status' => 1])
            ->with('procolors')
            ->with('prosizes')
            ->with('image')
            ->with('reviews')
            ->with('wishlist')
            ->select('id', 'name', 'slug','new_price','old_price')
            ->limit(12)
            ->get();
            
        $impproducts = Product::where(['status' => 1])
            ->with('image')
            ->with('reviews')
            ->limit(3)
            ->select('id', 'name', 'slug')
            ->get();

        $shippingcharge = ShippingCharge::where('status',1)->get();

        $averageRating = $details->averageRating() ?? 0;

        // dd(Cart::instance('shopping')->content());
        
        // dd($details->toArray());
         $data['attributeImages'] = $attributeImages;
        $data['details']=$details;
        $data['products']=$products;
        $data['shippingcharge']=$shippingcharge;
        $data['impproducts']=$impproducts;
        $data['averageRating']=$averageRating;
        
        return view('frontEnd.layouts.pages.details', $data);
    }
    
   
    
    public function getVarient(Request $request){
        
        $item = Attribute::where(['id' => $request->id])->first();
        return response()->json($item);
    }
    
    
    public function livesearch(Request $request){
        $products = Product::select('id', 'name', 'slug','new_price','old_price')
            ->where('status', 1)
            ->with('image');
        if ($request->keyword) {
            $products = $products->where('name', 'LIKE', '%' . $request->keyword . "%");
        }
        // if ($request->category) {
        //     $products = $products->where('category_id', $request->category);
        // }
        $products = $products->get();

        // if (empty($request->category) && empty($request->keyword)) {
        //     $products = [];
        // }
        if (empty($request->keyword)) {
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
        // if ($request->category_id) {
        //     $products = $products->where('category_id', $request->category_id);
        // }
        $products = $products->paginate(36);
        $keyword = $request->keyword;
        return view('frontEnd.layouts.pages.search', compact('products','keyword'));
    }

    public function shipping_charge(Request $request){
        $shipping = ShippingCharge::where(['id' => $request->id])->first();
        Session::put('shipping', $shipping->amount);
        $shipping = Session::get('shipping');
        // // dd($shipping);
        // return view('frontEnd.layouts.ajax.cart');
        // return view('frontEnd.layouts.inc.checkout_summary');

        return response()->json($shipping);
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


    // others page
    public function outlet(){
        $page = Outlet::with('images')->where('status', 1)->latest()->get();
        // dd($page->toArray());
        return view('frontEnd.layouts.pages.outlet', compact('page'));
    }
    public function magazine(){
        $page = Magazine::where('status', 1)->latest()->get();
        return view('frontEnd.layouts.pages.magazine', compact('page'));
    }
    public function about(){
        $page = About::with('images')->first();
        return view('frontEnd.layouts.pages.about', compact('page'));
    }


    // Brands (render ajax)
    public function filterBrands($id){
        $brands = Brand::where('id', $id)->get();
        // dd($brands->toArray());
        // return view('brands', compact('frontEnd.layouts.ajax.brands'))->render();
        return view('frontEnd.layouts.ajax.brands', compact('brands'))->render();
    }








}
