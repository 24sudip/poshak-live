<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Outlet;
use App\Models\Outletimage;
use Toastr;
use Image;
use File;

class OutletController extends Controller
{
    
	function __construct()
	{
	     $this->middleware('permission:outlet-list|outlet-create|outlet-edit|outlet-delete', ['only' => ['index','store']]);
	     $this->middleware('permission:outlet-create', ['only' => ['create','store']]);
	     $this->middleware('permission:outlet-edit', ['only' => ['edit','update']]);
	     $this->middleware('permission:outlet-delete', ['only' => ['destroy']]);
	}

	/**
	 * Display a listing of the resource.
	 *
	 * @return \Illuminate\Http\Response
	 */
	public function index()
	{
	    $data = Outlet::orderBy('id','DESC')->get();
	    return view('backEnd.outlet.index',compact('data'));
	}

	/**
	 * Show the form for creating a new resource.
	 *
	 * @return \Illuminate\Http\Response
	 */
	public function create()
	{
	    return view('backEnd.outlet.create');
	}

	/**
	 * Store a newly created resource in storage.
	 *
	 * @param  \Illuminate\Http\Request  $request
	 * @return \Illuminate\Http\Response
	 */
	public function store(Request $request)
	{
	    $request->validate([
	        'image.*' => 'required|image|mimes:jpeg,png,jpg,gif,svg|max:5240',
	        'name' => 'required|string|max:255',
	        'phone' => 'required|string|min:11|max:15',
	        'address' => 'required|string',
	        'google_map' => 'required|string',
	        'status' => 'nullable|boolean',
	    ]);


	    // // image with intervention
	    // $image = $request->file('image');
	    // $name =  time().'-'.$image->getClientOriginalName();
	    // $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp',$name);
	    // $name = strtolower(preg_replace('/\s+/', '-', $name));
	    // $uploadpath = 'uploads/outlet/';
	    // $imageUrl = $uploadpath.$name;
	    // $img=Image::make($image->getRealPath());
	    // $img->encode('webp', 90);
	    // $width = '';
	    // $height = '';
	    // $img->height() > $img->width() ? $width=null : $height=null;
	    // $img->resize($width, $height, function ($constraint) {
	    //     $constraint->aspectRatio();
	    // });
	    // $img->save($imageUrl);



	    // $input = $request->all();
	    $input = $request->except(['image']);
	    $input['status'] = $request->status?1:0;
	    // $input['image'] = $imageUrl;
	    $save_data = Outlet::create($input);

	    // image with intervention
        $images = $request->file('image');
        if($images){
            foreach ($images as $key => $image) {
                $name =  time().'-'.$image->getClientOriginalName();
                $name = strtolower(preg_replace('/\s+/', '-', $name));
            	$uploadPath = 'uploads/outlet/';
            	$image->move($uploadPath,$name);
            	$imageUrl =$uploadPath.$name;

                $oimage             = new Outletimage();
                $oimage->outlet_id = $save_data->id;
                $oimage->image      = $imageUrl;
                $oimage->save();
            }
        }

	    Toastr::success('Success','Data insert successfully');
	    return redirect()->route('outlets.index');
	}

	/**
	 * Display the specified resource.
	 *
	 * @param  int  $id
	 * @return \Illuminate\Http\Response
	 */
	public function show($id)
	{
	    //
	}

	/**
	 * Show the form for editing the specified resource.
	 *
	 * @param  int  $id
	 * @return \Illuminate\Http\Response
	 */
	public function edit($id)
	{
	    $edit_data = Outlet::find($id);
	    return view('backEnd.outlet.edit',compact('edit_data'));
	}

	/**
	 * Update the specified resource in storage.
	 *
	 * @param  \Illuminate\Http\Request  $request
	 * @param  int  $id
	 * @return \Illuminate\Http\Response
	 */
	public function update(Request $request)
	{
	    $request->validate([
	        'image.*' => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
	        'name' => 'required|string|max:255',
	        'phone' => 'required|string|min:11|max:15',
	        'address' => 'required|string',
	        'google_map' => 'required|string',
	        'status' => 'nullable|boolean',
	    ]);
	    // dd($request->all());
	    $update_data = Outlet::find($request->id);
	    // $input = $request->all();
	    $input = $request->except(['image']);

	    // $image = $request->file('image');
	    // if($image){
	    //     // image with intervention
	    //     $name =  time().'-'.$image->getClientOriginalName();
	    //     $name = preg_replace('"\.(jpg|jpeg|png|webp)$"', '.webp',$name);
	    //     $name = strtolower(preg_replace('/\s+/', '-', $name));
	    //     $uploadpath = 'uploads/outlet/';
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
	    //     $input['image'] = $imageUrl;
	    //     File::delete($update_data->image);
	    // }else{
	    //     $input['image'] = $update_data->image;
	    // }

	    $input['status'] = $request->status?1:0;
	    $update_data->update($input);

	    // image with intervention
        $images = $request->file('image');
        if($images){
            foreach ($images as $key => $image) {
                $name =  time().'-'.$image->getClientOriginalName();
                $name = strtolower(preg_replace('/\s+/', '-', $name));
            	$uploadPath = 'uploads/outlet/';
            	$image->move($uploadPath,$name);
            	$imageUrl =$uploadPath.$name;

                $oimage             = new Outletimage();
                $oimage->outlet_id = $update_data->id;
                $oimage->image      = $imageUrl;
                $oimage->save();
            }
        }

	    Toastr::success('Success','Data update successfully');
	    return redirect()->route('outlets.index');
	}

	public function inactive(Request $request)
	{
	    $inactive = Outlet::find($request->hidden_id);
	    $inactive->status = 0;
	    $inactive->save();
	    Toastr::success('Success','Data inactive successfully');
	    return redirect()->back();
	}
	public function active(Request $request)
	{
	    $active = Outlet::find($request->hidden_id);
	    $active->status = 1;
	    $active->save();
	    Toastr::success('Success','Data active successfully');
	    return redirect()->back();
	}
	public function destroy(Request $request)
	{
	    $delete_data = Outlet::find($request->hidden_id);
	    $delete_data->delete();
	    Toastr::success('Success','Data delete successfully');
	    return redirect()->back();
	}

	public function imgdestroy(Request $request)
    {
        $delete_data = Outletimage::find($request->id);
        File::delete($delete_data->image);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }


}
