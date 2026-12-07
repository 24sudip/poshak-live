<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Category;
use Toastr;
use Image;
use File;
use Str;
class CategoryController extends Controller
{
    function __construct()
    {
         $this->middleware('permission:category-list|category-create|category-edit|category-delete', ['only' => ['index','store']]);
         $this->middleware('permission:category-create', ['only' => ['create','store']]);
         $this->middleware('permission:category-edit', ['only' => ['edit','update']]);
         $this->middleware('permission:category-delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {

        // $categories = Category::with('categories.childrenCategories')->where('parent_id', 0)->whereStatus(1)->get();
        // $categories = Category::with('childrenCategories')->where('parent_id', 0)->whereStatus(1)->get();
        // $categories = Category::with('category')->where('id', 27)->whereStatus(1)->first();
        // $categories = Category::with('categories')->where('id', 27)->whereStatus(1)->first();
        // $categories = Category::with('category')->where('id', 44)->whereStatus(1)->first();
        // dd($categories->toArray());

        $data = Category::orderBy('id','DESC')->with('category')->get();
        return view('backEnd.category.index',compact('data'));
    }
    public function create()
    {
        $categories = Category::orderBy('id','DESC')->select('id','name')->get();
        return view('backEnd.category.create',compact('categories'));
    }
    public function store(Request $request)
    {
        $this->validate($request, [
            'name' => 'required',
            'status' => 'required',
        ]);
        // image with intervention
        $image = $request->file('image');
    if ($image) {
    // Generate a unique name with .webp extension
    $name = time() . '-' . $image->getClientOriginalName();
    $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp', $name);
    $name = strtolower(preg_replace('/\s+/', '-', $name));

    // Define upload path
    $uploadPath = 'uploads/category/';
    $imageUrl = $uploadPath . $name;

    // Move the uploaded file to the desired location
    $image->move(public_path($uploadPath), $name);

    // Optionally, handle any other image-related operations (like resizing) here if needed
}else{
            $imageUrl = null;
        }

        $input = $request->all();
        $input['slug'] = strtolower(Str::slug($request->name));
        $input['parent_id'] = $request->parent_id?$request->parent_id:0;
        $input['front_view'] = $request->front_view ? 1 : 0;
        $input['image'] = $imageUrl;
        Category::create($input);
        Toastr::success('Success','Data insert successfully');
        return redirect()->route('categories.index');
    }

    public function edit($id)
    {
        $edit_data = Category::find($id);
        $categories = Category::select('id','name')->get();
        return view('backEnd.category.edit',compact('edit_data','categories'));
    }

    public function update(Request $request)
    {
        $this->validate($request, [
            'name' => 'required',
        ]);
        $update_data = Category::find($request->id);
        $input = $request->all();
       
        $image = $request->file('image');
if ($image) {
    // Generate a unique name with .webp extension
    $name = time() . '-' . $image->getClientOriginalName();
    $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp', $name);
    $name = strtolower(preg_replace('/\s+/', '-', $name));

    // Define upload path
    $uploadPath = 'uploads/category/';
    $imageUrl = $uploadPath . $name;

    // Move the uploaded file to the desired location
    $image->move(public_path($uploadPath), $name);

    // Store image path in the database
    $input['image'] = $imageUrl;

    // Delete the old image if it exists
    if (!empty($update_data->image) && file_exists(public_path($update_data->image))) {
        unlink(public_path($update_data->image));
    }
}else{
            $input['image'] = $update_data->image;
        }
        $input['slug'] = strtolower(Str::slug($request->name));
        $input['parent_id'] = $request->parent_id?$request->parent_id:0;
        $input['front_view'] = $request->front_view ? 1 : 0;
        $input['status'] = $request->status?1:0;

        $update_data->update($input);

        Toastr::success('Success','Data update successfully');
        return redirect()->route('categories.index');
    }

    public function inactive(Request $request)
    {
        $inactive = Category::find($request->hidden_id);
        $inactive->status = 0;
        $inactive->save();
        Toastr::success('Success','Data inactive successfully');
        return redirect()->back();
    }
    public function active(Request $request)
    {
        $active = Category::find($request->hidden_id);
        $active->status = 1;
        $active->save();
        Toastr::success('Success','Data active successfully');
        return redirect()->back();
    }
    public function destroy(Request $request)
    {
        $delete_data = Category::find($request->hidden_id);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }
}
