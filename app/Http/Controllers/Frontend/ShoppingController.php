<?php

namespace App\Http\Controllers\Frontend;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Productprice;
use App\Models\Product;
use App\Models\Attribute;
use App\Models\Variant;
use Toastr;
use Cart;
class ShoppingController extends Controller
{
    // public function cart_store(Request $request)
    // {

    //     // dd(Cart::instance('shopping')->content());

    //     $product = Product::with('variants.attributes', 'image')->find($request->id);
    //     // dd($product->toArray());

    //     if (!$product) {
    //         Toastr::error('Product not found', 'Error!');
    //         return redirect()->back();
    //     }

    //     if($product){
    //         if($product->variants){
    //             // dd($product->variants->toArray());
    //             foreach($product->variants as $variant){
    //                 // dd($variant->attributes->toArray());
    //                 foreach($variant->attributes as $attribute){
    //                     // dd($attribute->toArray());
    //                     if(!$request->input('attributes')){
    //                         Toastr::success('Select Product Attribute First!!', 'Error!');
    //                         // Toastr::success('Product successfully added to cart', 'Success!');
    //                         return redirect()->back();
    //                     }
    //                 }
    //             }
    //         }
    //     }

    //     $attributes = $request->input('attributes');
    //     // dd($attributes->toArray());

    //     $quantity = $request->qty ?? 1;


    //     $data = Attribute::with('variant')->whereIn('id', $attributes)->get();

    //     $cartAttributes = [];
    //     foreach ($data as $attribute) {
    //         // dump($attribute->toArray());
    //         $cartAttributes[] = [
    //             'variant_id' => $attribute->variant->id,
    //             'variant_name' => $attribute->variant->variant_name,
    //             'attribute_id' => $attribute->id,
    //             'attribute_name' => $attribute->attribute_name,
    //             'attribute_price' => $attribute->attribute_price,
    //         ];
    //     }
    //     // dd($cartAttributes);

    //     Cart::instance('shopping')->add([
    //         'id' => $product->id,
    //         'name' => $product->name,
    //         'qty' => $quantity,
    //         'price' => $product->new_price,
    //         'options' => [
    //             'slug' => $product->slug,
    //             'image' => $product->image->image,
    //             // 'image' => $product->image->image ?? 'default_image.jpg',
    //             'old_price' => $product->new_price,
    //             'purchase_price' => $product->purchase_price,
    //             'attributes' => $cartAttributes
    //         ],
    //     ]);

    //     Toastr::success('Product successfully added to cart', 'Success!');
    //     return redirect()->back();
    // }

    // public function cart_store(Request $request)
    // {
    //     // Retrieve the product with variants, attributes, and image
    //     $product = Product::with('variants.attributes', 'image')->find($request->id);

    //     if (!$product) {
    //         Toastr::error('Product not found', 'Error!');
    //         return redirect()->back();
    //     }

    //     // Check if any attributes are selected, if attributes exist for the product
    //     if ($product->variants->isNotEmpty() && !$request->input('attributes')) {
    //         Toastr::error('Please select product attributes first!', 'Error!');
    //         return redirect()->back();
    //     }

    //     $quantity = $request->qty ?? 1;

    //     if($request->input('attributes')){
    //         $attributes = $request->input('attributes');

    //         // Fetch attribute details based on selected attribute IDs
    //         $data = Attribute::with('variant')->whereIn('id', $attributes)->get();

    //         // Prepare attributes for storing in the cart
    //         $cartAttributes = [];
    //         if($data){
    //             foreach ($data as $attribute) {
    //                 $cartAttributes[] = [
    //                     'variant_id' => $attribute->variant->id,
    //                     'variant_name' => $attribute->variant->variant_name,
    //                     'attribute_id' => $attribute->id,
    //                     'attribute_name' => $attribute->attribute_name,
    //                     'attribute_price' => $attribute->attribute_price,
    //                 ];
    //             }
    //         }
    //     }else{
    //         $cartAttributes = [];
    //     }


    //     // Check if the product with the same attributes already exists in the cart
    //     $cartItem = Cart::instance('shopping')->search(function ($cartItem) use ($product, $cartAttributes) {
    //         return $cartItem->id === $product->id && $cartItem->options->attributes == $cartAttributes;
    //     })->first();

    //     if ($cartItem) {
    //         // If the product with the same attributes exists, update the quantity
    //         Cart::instance('shopping')->update($cartItem->rowId, $cartItem->qty + $quantity);
    //         Toastr::success('Cart updated successfully!', 'Success!');
    //     } else {
    //         // If the product is not in the cart, add it as a new item
    //         Cart::instance('shopping')->add([
    //             'id' => $product->id,
    //             'name' => $product->name,
    //             'qty' => $quantity,
    //             'price' => $product->new_price,
    //             'options' => [
    //                 'slug' => $product->slug,
    //                 'image' => $product->image->image ?? 'default_image.jpg',
    //                 'old_price' => $product->old_price,
    //                 'purchase_price' => $product->purchase_price,
    //                 'attributes' => $cartAttributes,
    //             ],
    //         ]);

    //         Toastr::success('Product successfully added to cart!', 'Success!');
    //     }

    //     return redirect()->back();
    // }



    // ------------------- Add to Cart (store) (ajax) --------------------
    public function cart_store(Request $request)
    {
        // dd($request->all());
        
        // Validate the incoming request
        $request->validate([
            'id' => 'required|exists:products,id', 
            'qty' => 'required|integer|min:1',
            'attributes' => 'array|nullable',
        ]);
    
        // Retrieve the product with variants, attributes, and image
        $product = Product::with('variants.attributes', 'image')->find($request->id);
    
        if (!$product) {
            Toastr::success('Product not found!', 'Error!');
            return redirect()->back();
            
            // return response()->json([
            //     'success' => false,
            //     'message' => 'Product not found',
            // ]);
        }
    
       
        // if ($product->variants->isNotEmpty() && !$request->input('attributes')) {
        //     // Toastr::success('Please select product attributes first!', 'Error!');
        //     // return redirect()->route('product', ['slug' => $product->slug]);
            
        //     return response()->json([
        //         'success' => false,
        //         'message' => 'Please select product attributes first!',
        //     ]);
        // }
    
        $quantity = $request->qty ?? 1;
        
        // if($request->size){
        //     $size = $request->size;
        // }else{
        //     $size = '';
        // }
        
        // if($request->color){
        //     $color = $request->color;
        // }else{
        //     $color = '';
        // }
              $color =    $request->attributecolor;
               
                 $size =   $request->attributesize;
                 $var_id =   $request->variant_id;
                 
                
    
        if ($request->input('attributes')) {
            
            $attributes = $request->input('attributes');
    
         
            $data = Attribute::with('variant')->whereIn('id', $attributes)->get();
        
            $cartAttributes = [];
            
            if ($data) {
                foreach ($data as $attribute) {
                    $cartAttributes[] = [
                        
                        // 'variant_id' => $attribute->variant->id,
                        'variant_id' =>$var_id,
                        'variant_name' => $attribute->variant->variant_name,
                        'attribute_id' => $attribute->id,
                        'attribute_name' => $attribute->attribute_name,
                        'attribute_price' => $attribute->attribute_price,
                        'attribute_size' => $size,
                        'attribute_color' => $color,
                      
                    //     'attribute_color' =>$request->attributecolor,
                    //   'attribute_size' => $request->attributesize,
                    ];
                }
            }
        } else {
            $cartAttributes = [];
        }
    
        // Check if the product with the same attributes already exists in the cart
        // $cartItem = Cart::instance('shopping')->search(function ($cartItem) use ($product, $cartAttributes) {
        //     return $cartItem->id === $product->id && $cartItem->options->attributes == $cartAttributes;
            
        // })->first();
        $cartItem = Cart::instance('shopping')->search(function ($cartItem) use ($var_id, $color, $size,$product, $cartAttributes) {
   
    return $cartItem->id === $product->id && 
          $cartItem->options->variant_id === $var_id && 
          $cartItem->options->color === $color && 
          $cartItem->options->size === $size && $cartItem->options->attributes == $cartAttributes;
            })->first();
    
        if ($cartItem) {
            // If the product with the same attributes exists, update the quantity
            Cart::instance('shopping')->update($cartItem->rowId, $cartItem->qty + $quantity);
            $message = 'Cart updated successfully!';
        } else {
            // If the product is not in the cart, add it as a new item
            
            
            Cart::instance('shopping')->add([
                'id' => $product->id,
                'name' => $product->name,
                'qty' => $quantity,
                'size' => $size,
                'color' => $color,
                'price' => $product->new_price,
                'options' => [
                    'slug' => $product->slug,
                    'image' => $product->image->image ?? 'default_image.jpg',
                    'old_price' => $product->old_price,
                    'purchase_price' => $product->purchase_price,
                    // 'attributes' => $cartAttributes,
                    'size'=>   $size,
                     'color' =>$color,
                      'variant_id' =>  $var_id, // Adding variant_id
                     
                ],
            ]);
            $message = 'Product successfully added to cart!';
        }
    
        // Prepare the response
        $hangingCartView = view('frontEnd.layouts.inc.hanging_cart')->render();
        $cartCount = Cart::instance('shopping')->count(); 
        
    
        return response()->json([
            'success' => true,
            'message' => $message,
            'hanging_cart' => $hangingCartView,
            'cart_count' => $cartCount,
           
        ]);
    }






    // ------------------------------------------------------------------
    public function cart_remove(Request $request)
    {
        $remove = Cart::instance('shopping')->update($request->rowId, 0);
        $data = Cart::instance('shopping')->content();
        // return view('frontEnd.layouts.ajax.cart', compact('data'));
        $offcanvas_show = 'show';
        return view('frontEnd.layouts.inc.hanging_cart', compact('data', 'offcanvas_show'));
    }
    public function cart_increment(Request $request)
    {
        $item = Cart::instance('shopping')->get($request->rowId);
        $qty = $item->qty + 1;
        $increment = Cart::instance('shopping')->update($request->rowId, $qty);
        $data = Cart::instance('shopping')->content();
        // dd($data);
        // return view('frontEnd.layouts.ajax.cart', compact('data'));
        $offcanvas_show = 'show';
        return view('frontEnd.layouts.inc.hanging_cart', compact('data', 'offcanvas_show'));
    }
    public function cart_decrement(Request $request)
    {
        // dd($request->all());
        $item = Cart::instance('shopping')->get($request->rowId);
        $qty = $item->qty - 1;
        $decrement = Cart::instance('shopping')->update($request->rowId, $qty);
        $data = Cart::instance('shopping')->content();
        // dd($data);
        // return view('frontEnd.layouts.ajax.cart', compact('data'));
        $offcanvas_show = 'show';
        return view('frontEnd.layouts.inc.hanging_cart', compact('data', 'offcanvas_show'));
    }
    // public function cart_count(Request $request)
    // {
    //     $data = Cart::instance('shopping')->count();
    //     return view('frontEnd.layouts.ajax.cart_count', compact('data'));
    // }
    // public function mobilecart_qty(Request $request)
    // {
    //     $data = Cart::instance('shopping')->count();
    //     return view('frontEnd.layouts.ajax.mobilecart_qty', compact('data'));
    // }

}
