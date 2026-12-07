<?php

namespace App\Http\Controllers\Admin;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Product;
use App\Models\Productimage;
use App\Models\Productprice;
use App\Models\Productcolor;
use App\Models\Productsize;
use App\Models\Category;
use App\Models\Brand;
use App\Models\Color;
use App\Models\Size;
use Toastr;
use File;
use Str;
use DB;
use Image;
use App\Models\Variant;
use App\Models\Attribute;
use App\Models\Offercategory;
use App\Models\ProductOffercategory;
use App\Models\AttributeImage;

class ProductController extends Controller
{
    function __construct()
    {
         $this->middleware('permission:product-list|product-create|product-edit|product-delete', ['only' => ['index','show']]);
         $this->middleware('permission:product-create', ['only' => ['create','store']]);
         $this->middleware('permission:product-edit', ['only' => ['edit','update']]);
         $this->middleware('permission:product-delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        if($request->keyword){
            $data = Product::orderBy('id','DESC')->where('name', 'LIKE', '%' . $request->keyword . "%")->with('image','category')->paginate(10);
        }else{
            $data = Product::orderBy('id','DESC')->with('image','category')->paginate(10);
        }
        return view('backEnd.product.index',compact('data'));
    }
    public function create()
    {
        $categories = Category::where('parent_id','=','0')->where('status',1)->select('id','name','status')->with('childrenCategories')->get();
        $brands = Brand::where('status','1')->select('id','name','status')->get();
        $colors = Color::where('status','1')->get();
        $sizes = Size::where('status','1')->get();
        $offercategories = Offercategory::where('status','1')->get();
        return view('backEnd.product.create',compact('categories','brands','colors','sizes', 'offercategories'));
    }
    
public function store(Request $request)
{
    // Validate the incoming request data
    $this->validate($request, [
        'name' => 'required',
        'category_id' => 'required',
        'new_price' => 'required',
        'purchase_price' => 'required',
        'stock' => 'required',
        'description' => 'required',
        'short_description' => 'required',
        'variant_name.*' => 'nullable|string',
        'attribute_name.*.*' => 'nullable|string',
        'attribute_image.*.*' => 'nullable|array', // Accepting multiple images
        'offercategory_id.*' => 'nullable|exists:offercategories,id',
    ]);

    // Prepare data for the new product
    $last_id = Product::orderBy('id', 'desc')->select('id')->first();
    $last_id = $last_id ? $last_id->id + 1 : 1;

    // Input data excluding unnecessary fields
    $input = $request->except([
        'image', 'files', 'proSize', 'proColor', 
        'variant_name', 'attribute_name', 'attribute_qty', 
        'attribute_size', 'attribute_image', 'offercategory_id'
    ]);
    unset($input['variant_id']);
    
    // Ensure the slug and product code are strings
    $input['slug'] = strtolower(Str::slug($request->name . '-' . $last_id));
    $input['status'] = $request->status ? 1 : 0;
    $input['topsale'] = $request->topsale ? 1 : 0;
    $input['feature_product'] = $request->feature_product ? 1 : 0;
    $input['trending'] = $request->trending ? 1 : 0;
    $input['new_arival'] = $request->new_arival ? 1 : 0;
    $input['product_code'] = 'PK' . str_pad($last_id, 4, '0', STR_PAD_LEFT);

    // Create the product
    $save_data = Product::create($input);

    // Attach sizes and colors, ensuring they are arrays
    if (is_array($request->proSize)) {
        $save_data->sizes()->attach($request->proSize);
    }

    if (is_array($request->proColor)) {
        $save_data->colors()->attach($request->proColor);
    }

    // Process offer categories
    $offercategory_ids = $request->input('offercategory_id');
    if (is_array($offercategory_ids)) {
        foreach ($offercategory_ids as $id) {
            ProductOffercategory::create([
                'product_id' => $save_data->id,
                'offercategory_id' => $id,
            ]);
        }
    }

    // Handle product images
    $images = $request->file('image');
    if ($images) {
        foreach ($images as $image) {
            $name = time() . '-' . $image->getClientOriginalName();
            $name = strtolower(preg_replace('/\s+/', '-', $name));
            $uploadPath = 'uploads/product/';
            $image->move($uploadPath, $name);
            $imageUrl = $uploadPath . $name;

            $pimage = new Productimage();
            $pimage->product_id = $save_data->id;
            $pimage->image = $imageUrl;
            $pimage->save();
        }
    }

    // Initialize the total attribute quantity for stock calculation
    $totalAttributeQty = 0;

    // Ensure variants are filled and handle each variant
    if ($request->filled('variant_name')) {
        foreach ($request->variant_name as $variantIndex => $variantName) {
            if (!empty($variantName)) {
                $variantId = $request->variant_id[$variantIndex] ?? null;

                // Fetch or create a new variant
                $variant = $variantId ? Variant::where('id', $variantId)->first() : new Variant();

                if (!$variant) {
                    $variant = new Variant(); // Ensure a new instance is created if not found
                }

                // Set and save the variant details
                $variant->product_id = $save_data->id;
                $variant->variant_name = $variantName;
                $variant->save(); // Ensure we have a variant ID

                // Handle sizes, quantities, and images for each variant
                if (!empty($request->attribute_size[$variantIndex])) {
                    foreach ($request->attribute_size[$variantIndex] as $attributeIndex => $attributeSize) {
                        if (!empty($attributeSize)) {
                            // Get attribute quantity
                            $attributeQty = (int)($request->attribute_qty[$variantIndex][$attributeIndex] ?? 0);
                            $attributeImagePaths = [];

                            // Handle multiple images for the attribute
                            if ($request->hasFile("attribute_image.$variantIndex.$attributeIndex")) {
                                foreach ($request->file("attribute_image.$variantIndex.$attributeIndex") as $image) {
                                    $imageName = time() . '-' . $image->getClientOriginalName();
                                    $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
                                    $uploadPath = 'uploads/attributes/';
                                    $image->move(public_path($uploadPath), $imageName);
                                    $attributeImagePaths[] = $uploadPath . $imageName;
                                }
                            }

                            // Insert new attribute data
                            Attribute::create([
                                'product_id' => $save_data->id,
                                'variant_id' => $variant->id, // Correctly linking variant_id
                                'attribute_name' => $request->attribute_name[$variantIndex][$attributeIndex] ?? '',
                                'attribute_size' => $attributeSize,
                                'attribute_qty' => $attributeQty,
                                'attribute_image' => json_encode($attributeImagePaths), // Store multiple images
                            ]);

                            // Update total stock
                            $totalAttributeQty += $attributeQty;
                        }
                    }
                }
            }
        }
    }

    // Increment product stock with the total attribute quantity
    $updatedStock = $save_data->stock + $totalAttributeQty;
    $save_data->update(['stock' => $updatedStock]);

    Toastr::success('Success', 'Data inserted successfully');
    return redirect()->route('products.index');
}







    public function yesstore(Request $request)
{
    // Validate the incoming request data
    $this->validate($request, [
        'name' => 'required',
        'category_id' => 'required',
        'new_price' => 'required',
        'purchase_price' => 'required',
        'stock' => 'required',
        'category_id' => 'required',
        'description' => 'required',
        'short_description' => 'required',
        'variant_name.*' => 'nullable|string',
        'attribute_name.*.*' => 'nullable|string',
        'offercategory_id.*' => 'nullable|exists:offercategories,id',
    ]);

    // Prepare data for the new product
    $last_id = Product::orderBy('id', 'desc')->select('id')->first();
    $last_id = $last_id ? $last_id->id + 1 : 1;
    $input = $request->except(['image','files','proSize','proColor', 'variant_name', 'attribute_name', 'attribute_qty', 'attribute_size', 'attribute_image', 'offercategory_id']);
    // Ensure 'variant_id' is not included in $input

    $input['slug'] = strtolower(Str::slug($request->name . '-' . $last_id));
    $input['status'] = $request->status ? 1 : 0;
    $input['topsale'] = $request->topsale ? 1 : 0;
    $input['trending'] = $request->trending ? 1 : 0;
    $input['new_arival'] = $request->new_arival ? 1 : 0;
    $input['feature_product'] = $request->feature_product ? 1 : 0;
    $input['product_code'] = 'PK' . str_pad($last_id, 4, '0', STR_PAD_LEFT);

    // Create the product and associate sizes/colors
    $save_data = Product::create($input);
    $save_data->sizes()->attach($request->proSize);
    $save_data->colors()->attach($request->proColor);

    // Process offer categories
    $offercategory_ids = $request->input('offercategory_id');
    if ($offercategory_ids) {
        foreach ($offercategory_ids as $id) {
            ProductOffercategory::create([
                'product_id' => $save_data->id,
                'offercategory_id' => $id,
            ]);
        }
    }

    // Handle image uploads
    $images = $request->file('image');
    if ($images) {
        foreach ($images as $image) {
            $name = time() . '-' . $image->getClientOriginalName();
            $name = strtolower(preg_replace('/\s+/', '-', $name));
            $uploadPath = 'uploads/product/';
            $image->move($uploadPath, $name);
            $imageUrl = $uploadPath . $name;

            $pimage = new Productimage();
            $pimage->product_id = $save_data->id;
            $pimage->image = $imageUrl;
            $pimage->save();
        }
    }

   // Calculate the total attribute_qty to be added to stock
    $totalAttributeQty = 0;
    if ($request->filled('variant_name')) {
        foreach ($request->variant_name as $variantIndex => $variantName) {
            if (!empty($variantName)) {
                $variant = Variant::create([
                    'product_id' => $save_data->id,
                    'variant_name' => $variantName,
                ]);

                if (!empty($request->attribute_name[$variantIndex])) {
                    foreach ($request->attribute_name[$variantIndex] as $attributeIndex => $attributeName) {
                        if (!empty($attributeName)) {
                            $attributeImagePaths = [];

                            // Handle Attribute Image Upload (multiple images)
                            if (isset($request->attribute_image[$variantIndex][$attributeIndex])) {
                                $images = $request->attribute_image[$variantIndex][$attributeIndex]; // Multiple images
                                foreach ($images as $image) {
                                    if ($image) {
                                        $imageName = time() . '-' . $image->getClientOriginalName();
                                        $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
                                        $uploadPath = 'uploads/attributes/';
                                        $image->move(public_path($uploadPath), $imageName);
                                        $attributeImagePaths[] = $uploadPath . $imageName; // Add image path to array
                                    }
                                }
                            }

                            // Create the Attribute and calculate the total quantity to be added
                            $attributeQty = (int)($request->attribute_qty[$variantIndex][$attributeIndex] ?? 0);
                            $totalAttributeQty += $attributeQty;

                            Attribute::create([
                                'product_id' => $save_data->id,
                                'variant_id' => $variant->id,
                                'attribute_name' => $attributeName,
                                'attribute_size' => $request->attribute_size[$variantIndex][$attributeIndex] ?? null,
                                'attribute_qty' => $attributeQty,
                                'attribute_image' => json_encode($attributeImagePaths), // JSON-encoded array of image paths
                            ]);
                        }
                    }
                }
            }
        }
    }

    // Add total attribute quantity to the product's stock
    $updatedStock = $save_data->stock + $totalAttributeQty;
    $save_data->update(['stock' => $updatedStock]);

    // Success message
    Toastr::success('Success', 'Data inserted successfully');
    return redirect()->route('products.index');
}
//yESTERDAY
    public function oldstore(Request $request)
    {
        
        // dd($request->all());
        
        $this->validate($request, [
            'name' => 'required',
            'category_id' => 'required',
            'new_price' => 'required',
            'purchase_price' => 'required',
            'stock' => 'required',
            'category_id' => 'required',
            'description' => 'required',
            'short_description' => 'required',
            

            'variant_name.*' => 'nullable|string',
            'attribute_name.*.*' => 'nullable|string',

            'offercategory_id.*' => 'nullable|exists:offercategories,id',
        ]);

        // dd($request->all());
        // dd($request['variant_name']);

        $last_id = Product::orderBy('id', 'desc')->select('id')->first();
        $last_id = $last_id?$last_id->id+1:1;
        $input = $request->except(['image','files','proSize','proColor', 'variant_name', 'attribute_name', 'attribute_qty', 'attribute_size', 'attribute_image', 'offercategory_id']);
        $input['slug'] = strtolower(Str::slug($request->name.'-'.$last_id));
        $input['status'] = $request->status?1:0;
        $input['topsale'] = $request->topsale?1:0;
        $input['trending'] = $request->trending?1:0;
        $input['new_arival'] = $request->new_arival?1:0;
        $input['feature_product'] = $request->feature_product?1:0;
        $input['product_code'] = 'PK' . str_pad($last_id, 4, '0', STR_PAD_LEFT);
        
        $save_data = Product::create($input);
        $save_data->sizes()->attach($request->proSize);
        $save_data->colors()->attach($request->proColor);

        // dd(10);

        // offer categories product save
        $offercategory_ids = $request->input('offercategory_id');
        if($offercategory_ids){
            foreach($offercategory_ids as $id){
                ProductOffercategory::create([
                    'product_id' => $save_data->id,
                    'offercategory_id' => $id,
                ]);
            }
        }

        // image with intervention
        $images = $request->file('image');
        if($images){
            foreach ($images as $key => $image) {
                $name =  time().'-'.$image->getClientOriginalName();
                $name = strtolower(preg_replace('/\s+/', '-', $name));
            	$uploadPath = 'uploads/product/';
            	$image->move($uploadPath,$name);
            	$imageUrl =$uploadPath.$name;

                $pimage             = new Productimage();
                $pimage->product_id = $save_data->id;
                $pimage->image      = $imageUrl;
                $pimage->save();
            }

        }

       




if ($request->filled('variant_name')) {
    foreach ($request->variant_name as $variantIndex => $variantName) {
        if (!empty($variantName)) {
            $variant = Variant::create([
                'product_id' => $save_data->id,
                'variant_name' => $variantName,
            ]);

            if (!empty($request->attribute_name[$variantIndex])) {
                foreach ($request->attribute_name[$variantIndex] as $attributeIndex => $attributeName) {
                    if (!empty($attributeName)) {
                        $attributeImagePaths = [];  // Initialize an empty array to hold image paths

                        // Handle Attribute Image Upload (multiple images)
                        if (isset($request->attribute_image[$variantIndex][$attributeIndex])) {
                            $images = $request->attribute_image[$variantIndex][$attributeIndex]; // Multiple images
//  dd($images);
                            foreach ($images as $image) {
                               
                                if ($image) {
                                    $imageName = time() . '-' . $image->getClientOriginalName();
                                    $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
                                    $uploadPath = 'uploads/attributes/';
                                    $image->move(public_path($uploadPath), $imageName);
                                    $attributeImagePaths[] = $uploadPath . $imageName; // Add the image path to the array
                                }
                            }
                        }
//  dd($attributeImagePaths);
                        // Create the Attribute with the JSON-encoded image paths
                        $attribute = Attribute::create([
                            'product_id' => $save_data->id,
                            'variant_id' => $variant->id,
                            'attribute_name' => $attributeName,
                            'attribute_size' => $request->attribute_size[$variantIndex][$attributeIndex] ?? null,
                            'attribute_qty' => $request->attribute_qty[$variantIndex][$attributeIndex] ?? null,
                            'attribute_image' => json_encode($attributeImagePaths), // Store the JSON-encoded array of image paths
                        ]);
                    }
                }
            }
        }
    }
}


        Toastr::success('Success','Data insert successfully');
        return redirect()->route('products.index');
    }
    



    public function edit($id)
    {
        $edit_data = Product::with('images', 'attributes', 'offerCategories')->find($id);
        $categories = Category::where('parent_id','=','0')->where('status',1)->select('id','name','status')->get();
        $brands = Brand::where('status','1')->select('id','name','status')->get();
        $totalsizes = Size::where('status',1)->get();
        $totalcolors = Color::where('status',1)->get();
        $selectcolors = Productcolor::where('product_id',$id)->get();
        $selectsizes = Productsize::where('product_id',$id)->get();
        $offercategories = Offercategory::with('products_offercategories')->where('status', 1)->get();
        // dd($data);
  foreach ($edit_data->attributes as $attribute) {
        $attribute->decoded_images = json_decode($attribute->attribute_image, true); // Convert JSON to array
    }
        $data['edit_data']=$edit_data;
        $data['categories']=$categories;
        $data['brands']=$brands;
        $data['totalsizes']=$totalsizes;
        $data['totalcolors']=$totalcolors;
        $data['selectcolors']=$selectcolors;
        $data['selectsizes']=$selectsizes;
        $data['offercategories']=$offercategories;

        return view('backEnd.product.edit', $data);
    }
    
    public function update(Request $request)
{
    $this->validate($request, [
        'name' => 'required',
        'category_id' => 'required',
        'new_price' => 'required',
        'purchase_price' => 'required',
        'stock' => 'required',
        'category_id' => 'required',
        'description' => 'required',
        'short_description' => 'required',
        'variant_name.*' => 'nullable|string',
        'attribute_name.*.*' => 'nullable|string',
        'attribute_image.*.*' => 'nullable|array', // Accepting multiple images
        'offercategory_id.*' => 'nullable|exists:offercategories,id',
    ]);

    $update_data = Product::find($request->id);
    $input = $request->except([
        'image', 'files', 'proSize', 'proColor',
        'variant_name', 'attribute_name', 'attribute_size', 'attribute_qty',
        'attribute_image', 'offercategory_id'
    ]);

// Ensure 'variant_id' is not included in $input
unset($input['variant_id']);

    $input['slug'] = strtolower(Str::slug($request->name . '-' . $update_data->id));
    $input['status'] = $request->status ? 1 : 0;
    $input['topsale'] = $request->topsale ? 1 : 0;
    $input['feature_product'] = $request->feature_product ? 1 : 0;
    $input['trending'] = $request->trending ? 1 : 0;
    $input['new_arival'] = $request->new_arival ? 1 : 0;

    $update_data->update($input);
    $update_data->sizes()->sync($request->proSize);
    $update_data->colors()->sync($request->proColor);

    // Handle offer categories
    $offercategory_ids = $request->offercategory_id;
    ProductOffercategory::where('product_id', $update_data->id)->delete();
    if ($offercategory_ids) {
        foreach ($offercategory_ids as $id) {
            ProductOffercategory::create([
                'product_id' => $update_data->id,
                'offercategory_id' => $id,
            ]);
        }
    }

    // Handle product images
    $images = $request->file('image');
    if ($images) {
        foreach ($images as $image) {
            $imageName = time() . '-' . $image->getClientOriginalName();
            $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
            $uploadPath = 'uploads/product/';
            $image->move(public_path($uploadPath), $imageName);
            $imageUrl = $uploadPath . $imageName;

            Productimage::create([
                'product_id' => $update_data->id,
                'image' => $imageUrl,
            ]);
        }
    }
$totalAttributeQty = 0;
if ($request->filled('variant_name')) {
    foreach ($request->variant_name as $variantIndex => $variantName) {
        if (!empty($variantName)) {
            $variantId = $request->variant_id[$variantIndex] ?? null;

            // Ensure we fetch or create a single variant
            $variant = $variantId ? Variant::where('id', $variantId)->first() : new Variant();

            if (!$variant) {
                $variant = new Variant(); // Ensure a new instance is created if not found
            }

            $variant->product_id = $update_data->id;
            $variant->variant_name = $variantName;
            $variant->save(); // Ensures we have a variant ID

            // Ensure multiple sizes, quantities, and images are properly inserted
            if (!empty($request->attribute_size[$variantIndex])) {
                foreach ($request->attribute_size[$variantIndex] as $attributeIndex => $attributeSize) {
                    if (!empty($attributeSize)) {
                        $attributeQty = (int)($request->attribute_qty[$variantIndex][$attributeIndex] ?? 0);
                        $attributeImagePaths = [];

                        // Handle multiple images
                        if ($request->hasFile("attribute_image.$variantIndex.$attributeIndex")) {
                            foreach ($request->file("attribute_image.$variantIndex.$attributeIndex") as $image) {
                                $imageName = time() . '-' . $image->getClientOriginalName();
                                $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
                                $uploadPath = 'uploads/attributes/';
                                $image->move(public_path($uploadPath), $imageName);
                                $attributeImagePaths[] = $uploadPath . $imageName;
                            }
                        }

                        // Insert a new row for each size/quantity pair with images
                        Attribute::create([
                            'product_id' => $update_data->id,
                            'variant_id' => $variant->id, // Correctly linking variant_id
                            'attribute_name' => $request->attribute_name[$variantIndex][$attributeIndex] ?? '',
                            'attribute_size' => $attributeSize,
                            'attribute_qty' => $attributeQty,
                            'attribute_image' => json_encode($attributeImagePaths), // Store multiple images
                        ]);

                        // Update total stock
                        $totalAttributeQty += $attributeQty;
                    }
                }
            }
        }
    }
}

// Increment product stock
$update_data->increment('stock', $totalAttributeQty);
Toastr::success('Success', 'Data updated successfully');
return redirect()->back();

}
public function yesterdayupdate(Request $request)
{
    $this->validate($request, [
        'name' => 'required',
        'category_id' => 'required',
        'new_price' => 'required',
        'purchase_price' => 'required',
        'stock' => 'required',
        'category_id' => 'required',
        'description' => 'required',
        'short_description' => 'required',
        'variant_name.*' => 'nullable|string',
        'attribute_name.*.*' => 'nullable|string',
        'attribute_image.*.*' => 'nullable|array', // Accepting multiple images
        'offercategory_id.*' => 'nullable|exists:offercategories,id',
    ]);

    $update_data = Product::find($request->id);
    $input = $request->except([
        'image', 'files', 'proSize', 'proColor',
        'variant_name', 'attribute_name', 'attribute_size', 'attribute_qty',
        'attribute_image', 'offercategory_id'
    ]);

    $input['slug'] = strtolower(Str::slug($request->name . '-' . $update_data->id));
    $input['status'] = $request->status ? 1 : 0;
    $input['topsale'] = $request->topsale ? 1 : 0;
    $input['feature_product'] = $request->feature_product ? 1 : 0;
    $input['trending'] = $request->trending ? 1 : 0;
    $input['new_arival'] = $request->new_arival ? 1 : 0;

    $update_data->update($input);
    $update_data->sizes()->sync($request->proSize);
    $update_data->colors()->sync($request->proColor);

    // Handle offer categories
    $offercategory_ids = $request->offercategory_id;
    ProductOffercategory::where('product_id', $update_data->id)->delete();
    if ($offercategory_ids) {
        foreach ($offercategory_ids as $id) {
            ProductOffercategory::create([
                'product_id' => $update_data->id,
                'offercategory_id' => $id,
            ]);
        }
    }

    // Handle product images
    $images = $request->file('image');
    if ($images) {
        foreach ($images as $image) {
            $imageName = time() . '-' . $image->getClientOriginalName();
            $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
            $uploadPath = 'uploads/product/';
            $image->move(public_path($uploadPath), $imageName);
            $imageUrl = $uploadPath . $imageName;

            Productimage::create([
                'product_id' => $update_data->id,
                'image' => $imageUrl,
            ]);
        }
    }

    // Update Variants & Attributes and calculate stock update
    $totalAttributeQty = 0; // Initialize a variable to accumulate the total quantity of all attributes

    if ($request->filled('variant_name')) {
        foreach ($request->variant_name as $variantIndex => $variantName) {
            if (!empty($variantName)) {
                $variant = Variant::updateOrCreate(
                    ['product_id' => $update_data->id, 'variant_name' => $variantName]
                );

                if (!empty($request->attribute_name[$variantIndex])) {
                    foreach ($request->attribute_name[$variantIndex] as $attributeIndex => $attributeName) {
                        if (!empty($attributeName)) {
                            $attributeImagePaths = []; // Initialize array for multiple image paths

                            // Handle multiple Attribute Image Uploads
                            if ($request->hasFile("attribute_image.$variantIndex.$attributeIndex")) {
                                $images = $request->file("attribute_image.$variantIndex.$attributeIndex");
                                foreach ($images as $image) {
                                    $imageName = time() . '-' . $image->getClientOriginalName();
                                    $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
                                    $uploadPath = 'uploads/attributes/';
                                    $image->move(public_path($uploadPath), $imageName);
                                    $attributeImagePaths[] = $uploadPath . $imageName;
                                }
                            }

                            // Create or update the attribute
                            $attribute = Attribute::updateOrCreate(
                                [
                                    'product_id' => $update_data->id,
                                    'variant_id' => $variant->id,
                                    'attribute_name' => $attributeName
                                ],
                                [
                                    'attribute_size' => $request->attribute_size[$variantIndex][$attributeIndex] ?? null,
                                    'attribute_qty' => $request->attribute_qty[$variantIndex][$attributeIndex] ?? 0, // Default to 0 if no quantity is provided
                                    'attribute_image' => json_encode($attributeImagePaths), // Storing JSON-encoded image array
                                ]
                            );

                            // Add the attribute quantity to the total stock update value
                            $totalAttributeQty += (int)($request->attribute_qty[$variantIndex][$attributeIndex] ?? 0);
                        }
                    }
                }
            }
        }
    }

    // After processing all variants and attributes, update the product stock by adding the total attribute quantity
    $updatedStock = $update_data->stock + $totalAttributeQty;
    $update_data->update(['stock' => $updatedStock]);

    Toastr::success('Success', 'Data updated successfully');
    return redirect()->back();
}

    public function oldupdate(Request $request)
    {
       $this->validate($request, [
            'name' => 'required',
            'category_id' => 'required',
            'new_price' => 'required',
            'purchase_price' => 'required',
            'stock' => 'required',
            'category_id' => 'required',
            'description' => 'required',
            'short_description' => 'required',
            'ingredients' => 'required',
            'how_to_use' => 'required',

            'variant_name.*' => 'nullable|string',
            'attribute_name.*.*' => 'nullable|string',
            'attribute_image.*.*' => 'nullable|image',

            'offercategory_id.*' => 'nullable|exists:offercategories,id',
        ]);

        // dd($request->all());

        $update_data = Product::find($request->id);
        $input = $request->except(['image','files','proSize','proColor', 'variant_name', 'attribute_name', 'attribute_size', 'attribute_qty', 'attribute_image', 'offercategory_id']);
        $input['slug'] = strtolower(Str::slug($request->name.'-'.$update_data->id));
        $input['status'] = $request->status?1:0;
        $input['topsale'] = $request->topsale?1:0;
        $input['feature_product'] = $request->feature_product?1:0;
        $input['trending'] = $request->trending?1:0;
        $input['new_arival'] = $request->new_arival?1:0;
        
        $update_data->update($input);
        $update_data->sizes()->sync($request->proSize);
        $update_data->colors()->sync($request->proColor);


        // offer categories product update
        $offercategory_ids = $request->offercategory_id;
        if($offercategory_ids){
            $products_offercategories = ProductOffercategory::where('product_id', $update_data->id)->get();
            foreach($products_offercategories as $row){
                $row->delete();
            }
            foreach($offercategory_ids as $id){
                ProductOffercategory::create([
                    'product_id' => $update_data->id,
                    'offercategory_id' => $id,
                ]);
            }
        }
        else{
            $products_offercategories = ProductOffercategory::where('product_id', $update_data->id)->get();
            foreach($products_offercategories as $row){
                $row->delete();
            }
        }


        // image with intervention
        $images = $request->file('image');
        
        dd($images);  
        if($images){
            foreach ($images as $key => $image) {
                $name =  time().'-'.$image->getClientOriginalName();
                $name = strtolower(preg_replace('/\s+/', '-', $name));
            	$uploadPath = 'uploads/product/';
            	$image->move($uploadPath,$name);
            	$imageUrl =$uploadPath.$name;

                $pimage             = new Productimage();
                $pimage->product_id = $update_data->id;
                $pimage->image      = $imageUrl;
                $pimage->save();
            }
        }

        // Update Variants & Attributes
        if ($request->filled('variant_name')) {
            foreach ($request->variant_name as $variantIndex => $variantName) {
                if (!empty($variantName)) {
                    $variant = Variant::create([
                        'product_id' => $update_data->id,
                        'variant_name' => $variantName,
                    ]);
    $attributeImagePaths = [];
                    if (!empty($request->attribute_name[$variantIndex])) {
                        foreach ($request->attribute_name[$variantIndex] as $attributeIndex => $attributeName) {
                            if (!empty($attributeName)) {
                                $attributeImagePath = null;
    
                                // Handle Attribute Image Upload
                                if ($request->hasFile("attribute_image.$variantIndex.$attributeIndex")) {
                                    $image = $request->file("attribute_image.$variantIndex.$attributeIndex");
                                    $imageName = time() . '-' . $image->getClientOriginalName();
                                    $imageName = strtolower(preg_replace('/\s+/', '-', $imageName));
                                    $uploadPath = 'uploads/attributes/';
                                    $image->move(public_path($uploadPath), $imageName);
                                    $attributeImagePath = $uploadPath . $imageName;
                                }
     dd($attributeImagePaths);
                                Attribute::create([
                                    'product_id' => $update_data->id,
                                    'variant_id' => $variant->id,
                                    'attribute_name' => $attributeName,
                                    'attribute_size' => $request->attribute_size[$variantIndex][$attributeIndex] ?? null,
                                    'attribute_qty' => $request->attribute_qty[$variantIndex][$attributeIndex] ?? null,
                                     'attribute_image' => json_encode($attributeImagePaths),
                                ]);
                            }
                        }
                    }
                }
            }
        }

        Toastr::success('Success','Data update successfully');
        return redirect()->route('products.index');
    }

    public function inactive(Request $request)
    {
        $inactive = Product::find($request->hidden_id);
        $inactive->status = 0;
        $inactive->save();
        Toastr::success('Success','Data inactive successfully');
        return redirect()->back();
    }
    public function active(Request $request)
    {
        $active = Product::find($request->hidden_id);
        $active->status = 1;
        $active->save();
        Toastr::success('Success','Data active successfully');
        return redirect()->back();
    }
    public function destroy(Request $request)
    {
        $delete_data = Product::find($request->hidden_id);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }
    public function imgdestroy(Request $request)
    {
        $delete_data = Productimage::find($request->id);
        File::delete($delete_data->image);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }
    public function pricedestroy(Request $request)
    {
        $delete_data = Productprice::find($request->id);
        $delete_data->delete();
        Toastr::success('Success','Product price delete successfully');
        return redirect()->back();
    }
    public function update_deals(Request $request){
        $products = Product::whereIn('id', $request->input('product_ids'))->update(['topsale' => $request->status]);
        return response()->json(['status'=>'success','message'=>'Hot deals product status change']);
    }
    public function update_feature(Request $request){
        $products = Product::whereIn('id', $request->input('product_ids'))->update(['feature_product' => $request->status]);
        return response()->json(['status'=>'success','message'=>'Feature product status change']);
    }
    public function update_status(Request $request){
        $products = Product::whereIn('id', $request->input('product_ids'))->update(['status' => $request->status]);
        return response()->json(['status'=>'success','message'=>'Product status change successfully']);
    }


    // Variant & Attribute
    // public function attributeDestroy($id)
    // {
    //     $delete_data = Attribute::find($id);
    //     $delete_data->delete();
    //     Toastr::success('Success','Data delete successfully');
    //     return redirect()->back();
    // }
    
    
    public function attributeDestroy($id)
{
    
             
    $delete_data = Attribute::findOrFail($id); // Ensure attribute exists
    $product = Product::findOrFail($delete_data->product_id); // Get related product

    // Subtract attribute quantity from product stock
    $product->update([
        'stock' => max(0, $product->stock - $delete_data->attribute_qty) // Prevents negative stock
    ]);

    // Delete the attribute
    $delete_data->delete();

    Toastr::success('Success', 'Data deleted successfully');
    return redirect()->back();
}
    // public function variantDestroy($id)
    // {
    //     $delete_data = Variant::find($id);
    //     if($delete_data){
    //         foreach($delete_data->attributes as $attribute){
    //             $attribute->delete();
    //         }
    //     }
    //     $delete_data->delete();
    //     Toastr::success('Success','Data delete successfully');
    //     return redirect()->back();
    // }
    
    public function variantDestroy($id)
{
    $delete_data = Variant::find($id);
    
    if ($delete_data) {
        $product = Product::findOrFail($delete_data->product_id); // Get related product
        $total_variant_stock = 0;

        // Delete all attributes and calculate total attribute stock
        foreach ($delete_data->attributes as $attribute) {
            $total_variant_stock += $attribute->attribute_qty; // Sum attribute quantities
            $attribute->delete();
        }

        // Reduce product stock by the total stock of the deleted variant
        $product->update([
            'stock' => max(0, $product->stock - $total_variant_stock) // Ensure stock doesn't go negative
        ]);

        // Delete the variant
        $delete_data->delete();
    }

    Toastr::success('Success', 'Data deleted successfully');
    return redirect()->back();
}
    
    
    
    public function variantAttributeDestroy($slug)
    {
        $product = Product::where('slug', $slug)->first();
        $delete_variants = Variant::where('product_id', $product->id)->latest()->get();
        $delete_attributes = Attribute::where('product_id', $product->id)->latest()->get();
        if($delete_variants){
            foreach($delete_variants as $variant){
                $variant->delete();
            }
        }
        if($delete_attributes){
            foreach($delete_attributes as $attribute){
                $attribute->delete();
            }
        }
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }
    
    

public function attributeupdate(Request $request, $id)
{
    // Validate the request
    $request->validate([
        'attribute_size' => 'required|string|max:255',
        'attribute_qty' => 'required|integer|min:1',
    ]);
   
//   dd($request->all());
    // Find the attribute and product
    $attribute = Attribute::findOrFail($id);

    $product = Product::findOrFail($attribute->product_id);

    // Calculate the difference in attribute quantity
    $qtyDifference = $request->attribute_qty - $attribute->attribute_qty;

    // Update the attribute details
    $attribute->update([
        'attribute_size' => $request->attribute_size,
        'attribute_qty' => $request->attribute_qty,
    ]);

    // Update the product stock by adjusting with the difference
    $product->update([
        'stock' => $product->stock + $qtyDifference
    ]);

    
    return redirect()->back()->with('success', 'Attribute updated successfully!');
}
public function attrupdate(Request $request, $id)
{
    // Validate incoming request
    $request->validate([
        'attribute_size' => 'required|string|max:255',
        'attribute_qty' => 'required|integer|min:1',
    ]);

    // Find the attribute
    $attribute = Attribute::findOrFail($id);

    // Find the associated product
    $product = Product::findOrFail($attribute->product_id);

    // Calculate the difference in attribute quantity
    $qtyDifference = $request->attribute_qty - $attribute->attribute_qty;

    // Update the attribute details
    $attribute->update([
        'attribute_size' => $request->attribute_size,
        'attribute_qty' => $request->attribute_qty,
    ]);

    // Update the product stock based on the quantity difference
    $product->update([
        'stock' => $product->stock + $qtyDifference,
    ]);

    // Return success response for AJAX
    return response()->json(['message' => 'Attribute updated successfully!']);
}


}
