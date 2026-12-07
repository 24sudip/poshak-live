<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Section;
use Toastr;
use Image;
use File;
use Str;
class SectionController extends Controller
{
    // function __construct()
    // {
    //      $this->middleware('permission:section-list|section-create|section-edit|section-delete', ['only' => ['index','store']]);
    //      $this->middleware('permission:section-create', ['only' => ['create','store']]);
    //      $this->middleware('permission:section-edit', ['only' => ['edit','update']]);
    //      $this->middleware('permission:section-delete', ['only' => ['destroy']]);
    // }

    public function index(Request $request)
    {
        $data = Section::orderBy('id','DESC')->get();
        return view('backEnd.section.index',compact('data'));
    }
    public function create()
    {
        return view('backEnd.section.create');
    }
    
    public function store(Request $request)
    {
        $this->validate($request, [
            'title' => 'required',
            'status' => 'required',
        ]);
        

        $input = $request->all();
        
        $input['slug'] = strtolower(Str::slug($request->title));
        
        Section::create($input);
        Toastr::success('Success','Data insert successfully');
        return redirect()->route('section.index');
    }

    public function edit($id)
    {
        $edit_data = Section::find($id);
        return view('backEnd.section.edit',compact('edit_data'));
    }

    public function update(Request $request)
    {
        $this->validate($request, [
            'title' => 'required',
        ]);
        
        $update_data = Section::find($request->id);
        $input = $request->all();
        
        $input['slug'] = strtolower(Str::slug($request->title));
        
        $input['status'] = $request->status ? 1 : 0;

        $update_data->update($input);

        Toastr::success('Success','Data update successfully');
        return redirect()->route('section.index');
    }

    public function inactive(Request $request)
    {
        $inactive = Section::find($request->hidden_id);
        $inactive->status = 0;
        $inactive->save();
        Toastr::success('Success','Data inactive successfully');
        return redirect()->back();
    }
    public function active(Request $request)
    {
        $active = Section::find($request->hidden_id);
        $active->status = 1;
        $active->save();
        Toastr::success('Success','Data active successfully');
        return redirect()->back();
    }
    public function destroy(Request $request)
    {
        $delete_data = Section::find($request->hidden_id);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }
}
