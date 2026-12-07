<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Product;
use App\Models\Question;
use Toastr;
use File;
class QuestionController extends Controller
{

    function __construct()
    {
         $this->middleware('permission:question-list|question-create|question-edit|question-delete', ['only' => ['index','store']]);
         $this->middleware('permission:question-create', ['only' => ['create','store']]);
         $this->middleware('permission:question-edit', ['only' => ['edit','update']]);
         $this->middleware('permission:question-delete', ['only' => ['destroy']]);
    }

    public function index(Request $request)
    {
        $show_data = Question::with('customer', 'user')->orderBy('id','DESC')->get();
        return view('backEnd.question.index',compact('show_data'));
    }
    public function create()
    {
        // $products = Product::where(['status'=>1])->select('id','name')->get();
        // return view('backEnd.question.create',compact('products'));
    }
    public function store(Request $request)
    {
        // $this->validate($request, [
        //     'name' => 'required',
        //     'email' => 'required',
        //     'rating' => 'required',
        //     'review' => 'required',
        //     'product_id' => 'required',
        //     'status' => 'required',
        // ]);
        // $input = $request->all();
        // $input['status'] = $request->status==1?'active':'pending';
        // Question::create($input);
        // Toastr::success('Success','Data insert successfully');
        // return redirect()->route('questions.index');
    }

    public function edit($id)
    {
        $edit_data = Question::find($id);
        return view('backEnd.question.edit',compact('edit_data'));
    }

    public function update(Request $request)
    {
        $this->validate($request, [
            'answer' => 'required|string',
        ]);
        $input = $request->except('hidden_id');
        $input['user_id'] = auth()->id();
        $update_data = Question::find($request->hidden_id);
        $update_data->update($input);

        Toastr::success('Success','Data update successfully');
        return redirect()->route('questions.index');
    }

    // public function pending(){
    //     $data = Question::where('status','pending')->get();
    //     return view('backEnd.question.pending',compact('data'));
    // }
    public function inactive(Request $request){
        $inactive = Question::find($request->hidden_id);
        $inactive->status = 'pending';
        $inactive->save();
        Toastr::success('Success','Data inactive successfully');
        return redirect()->back();
    }
    public function active(Request $request){
        $active = Question::find($request->hidden_id);
        $active->status = 'active';
        $active->save();
        Toastr::success('Success','Data active successfully');
        return redirect()->back();
    }
    public function destroy(Request $request)
    {
        $delete_data = Question::find($request->hidden_id);
        $delete_data->delete();
        Toastr::success('Success','Data delete successfully');
        return redirect()->back();
    }



}
