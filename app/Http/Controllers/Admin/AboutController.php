<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\About;
use App\Models\Aboutimage;
use Toastr;
use Image;
use File;

class AboutController extends Controller
{

    function __construct()
    {
         $this->middleware('permission:about-list|about-create|about-edit|about-delete', ['only' => ['index','store']]);
         $this->middleware('permission:about-create', ['only' => ['create','store']]);
         $this->middleware('permission:about-edit', ['only' => ['edit','update']]);
         $this->middleware('permission:about-delete', ['only' => ['destroy']]);
    }


    // public function index()
    // {
    //     $data = About::orderBy('id','DESC')->get();
    //     return view('backEnd.about.index',compact('data'));
    // }


    // public function create()
    // {
    //     return view('backEnd.about.create');
    // }


    // public function store(Request $request)
    // {
    //     $request->validate([
    //         'image' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
    //         'name' => 'required|string|max:255',
    //         'description' => 'required|string',
    //         'description_top' => 'required|string',
    //         'status' => 'nullable|boolean',
    //     ]);
    //     // image with intervention
    //     $image = $request->file('image');
    //     $name =  time().'-'.$image->getClientOriginalName();
    //     $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp',$name);
    //     $name = strtolower(preg_replace('/\s+/', '-', $name));
    //     $uploadpath = 'uploads/about/';
    //     $imageUrl = $uploadpath.$name;
    //     $img=Image::make($image->getRealPath());
    //     $img->encode('webp', 90);
    //     $width = '';
    //     $height = '';
    //     $img->height() > $img->width() ? $width=null : $height=null;
    //     $img->resize($width, $height, function ($constraint) {
    //         $constraint->aspectRatio();
    //     });
    //     $img->save($imageUrl);

    //     $input = $request->all();
    //     $input['status'] = $request->status?1:0;
    //     $input['image'] = $imageUrl;
    //     About::create($input);
    //     Toastr::success('Success','Data insert successfully');
    //     return redirect()->route('abouts.index');
    // }


    // public function show($id)
    // {
    //     //
    // }


    public function edit()
    {
        $edit_data = About::first();
        return view('backEnd.about.edit',compact('edit_data'));
    }


    public function update(Request $request)
    {
        $request->validate([
            'image' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'name' => 'required|string|max:255',
            'description' => 'required|string',
            'description_top' => 'required|string',
        ]);
        $update_data = About::find($request->id);
        $input = $request->except(['multi_image', 'id']);
        // $input = $request->all();
        $image = $request->file('image');
        if($image){
            // image with intervention
            $name =  time().'-'.$image->getClientOriginalName();
            $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp',$name);
            $name = strtolower(preg_replace('/\s+/', '-', $name));
            $uploadpath = 'uploads/about/';
            $imageUrl = $uploadpath.$name;
            $img=Image::make($image->getRealPath());
            $img->encode('webp', 90);
            $width = '';
            $height = '';
            $img->height() > $img->width() ? $width=null : $height=null;
            $img->resize($width, $height, function ($constraint) {
                $constraint->aspectRatio();
            });
            $img->save($imageUrl);
            $input['image'] = $imageUrl;
            File::delete($update_data->image);
        }else{
            $input['image'] = $update_data->image;
        }

        $update_data->update($input);

        // image with intervention
        $images = $request->file('multi_image');
        if($images){
            foreach ($images as $key => $image) {
                $name =  'multi_image_'.time().'-'.$image->getClientOriginalName();
                $name = strtolower(preg_replace('/\s+/', '-', $name));
                $uploadPath = 'uploads/about/';
                $image->move($uploadPath,$name);
                $imageUrl =$uploadPath.$name;

                $aboutImage             = new Aboutimage();
                $aboutImage->about_id = $update_data->id;
                $aboutImage->image      = $imageUrl;
                $aboutImage->save();
            }

        }

        Toastr::success('Success','Data update successfully');
        // return redirect()->route('abouts.index');
        return redirect()->back();
    }


    public function imgdestroy(Request $request)
    {
        $delete_data = Aboutimage::find($request->id);
        File::delete($delete_data->image);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }

    // public function inactive(Request $request)
    // {
    //     $inactive = About::find($request->hidden_id);
    //     $inactive->status = 0;
    //     $inactive->save();
    //     Toastr::success('Success','Data inactive successfully');
    //     return redirect()->back();
    // }
    // public function active(Request $request)
    // {
    //     $active = About::find($request->hidden_id);
    //     $active->status = 1;
    //     $active->save();
    //     Toastr::success('Success','Data active successfully');
    //     return redirect()->back();
    // }
    // public function destroy(Request $request)
    // {
    //     $delete_data = About::find($request->hidden_id);
    //     $delete_data->delete();
    //     Toastr::success('Success','Data delete successfully');
    //     return redirect()->back();
    // }



}
