<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Offercategory;
use Toastr;
use Image;
use File;
use Str;

class OffercategoryController extends Controller
{

    function __construct()
    {
         $this->middleware('permission:offercategory-list|offercategory-create|offercategory-edit|offercategory-delete', ['only' => ['index','store']]);
         $this->middleware('permission:offercategory-create', ['only' => ['create','store']]);
         $this->middleware('permission:offercategory-edit', ['only' => ['edit','update']]);
         $this->middleware('permission:offercategory-delete', ['only' => ['destroy']]);
    }


    public function index()
    {
        $data = Offercategory::orderBy('id','DESC')->get();
        return view('backEnd.category.offercategory.index',compact('data'));
    }

    public function create()
    {
        $offercategories = Offercategory::orderBy('id','DESC')->select('id','name')->get();
        return view('backEnd.category.offercategory.create',compact('offercategories'));
    }
    public function store(Request $request)
    {
        $this->validate($request, [
            'name' => 'required',
            'status' => 'required',
        ]);

        $input = $request->all();
        $input['slug'] = strtolower(Str::slug($request->name));
        Offercategory::create($input);
        Toastr::success('Success','Data insert successfully');
        return redirect()->route('offercategories.index');
    }

    public function edit($id)
    {
        $edit_data = Offercategory::find($id);
        $offercategories = Offercategory::select('id','name')->get();
        return view('backEnd.category.offercategory.edit',compact('edit_data','offercategories'));
    }

    public function update(Request $request)
    {
        $this->validate($request, [
            'name' => 'required',
        ]);
        $update_data = Offercategory::find($request->id);
        $input = $request->all();
        $input['slug'] = strtolower(Str::slug($request->name));
        $input['status'] = $request->status?1:0;

        $update_data->update($input);

        Toastr::success('Success','Data update successfully');
        return redirect()->route('offercategories.index');
    }

    public function inactive(Request $request)
    {
        $inactive = Offercategory::find($request->hidden_id);
        $inactive->status = 0;
        $inactive->save();
        Toastr::success('Success','Data inactive successfully');
        return redirect()->back();
    }
    public function active(Request $request)
    {
        $active = Offercategory::find($request->hidden_id);
        $active->status = 1;
        $active->save();
        Toastr::success('Success','Data active successfully');
        return redirect()->back();
    }
    public function destroy(Request $request)
    {
        $delete_data = Offercategory::find($request->hidden_id);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }




}
