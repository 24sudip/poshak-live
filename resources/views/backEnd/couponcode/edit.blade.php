@extends('backEnd.layouts.master')
@section('title','Coupon Code Edit')
@section('css')
<link href="{{asset('public/backEnd')}}/assets/libs/select2/css/select2.min.css" rel="stylesheet" type="text/css" />
@endsection
@section('content')
<div class="container-fluid">

    <!-- start page title -->
    <div class="row">
        <div class="col-12">
            <div class="page-title-box">
                <div class="page-title-right">
                    <a href="{{url('/admin/couponcode/manage')}}" class="btn btn-primary rounded-pill">Coupon Code Edit information</a>
                </div>
                <h4 class="page-title">Coupon Code Edit</h4>
            </div>
        </div>
    </div>
    <!-- end page title -->
   <div class="row justify-content-center">
    <div class="col-lg-8">
        <div class="card">
            <div class="card-body">
                <form action="{{url('/admin/couponcode/update')}}" method="POST" class=row data-parsley-validate=""  enctype="multipart/form-data">
                    @csrf

                    <input type="hidden" value="{{$edit_data->id}}" name="hidden_id">

                    <div class="col-sm-12">
                        <div class="form-group mb-3">
                            <label for="couponcode" class="form-label">Coupon Code </label>
                            <input type="text" class="form-control @error('couponcode') is-invalid @enderror" name="couponcode" value="{{ $edit_data->couponcode }}" id="couponcode" {{-- required="" --}}>
                            @error('couponcode')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                    </div>
                    {{-- @dd($edit_data->toArray()) --}}
                    <!-- col-end -->
                    <div class="col-sm-12">
                        <div class="form-group mb-3">
                            <label for="expairdate" class="form-label">Expair Date </label>
                            <input type="date" id="datepkr" class="form-control @error('expairdate') is-invalid @enderror" name="expairdate" value="{{ \Carbon\Carbon::parse($edit_data->expairdate)->format('Y-m-d') }}" id="expairdate" {{-- required="" --}}>
                            @error('expairdate')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                    </div>
                    <!-- col-end -->
                    <div class="col-sm-12">
                        <div class="form-group mb-3">
                            <label for="offertype" class="form-label">Offer Type</label>
                             <select class="form-control select2-multiple @error('offertype') is-invalid @enderror" name="offertype" data-toggle="select2"  data-placeholder="Choose ..." value="{{ old('offertype') }}">
                                <optgroup >
                                    <option value="">=== Select Option ===</option>
                                    <option value="1" @if($edit_data->offertype==1)selected @endif>Persentance</option>
                                    <option value="2" @if($edit_data->offertype==2)selected @endif>Amount</option>
                                </optgroup>
                            </select>
                            @error('offertype')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                    </div>
                    <!-- col end -->
                     <div class="col-sm-12">
                        <div class="form-group mb-3">
                            <label for="amount" class="form-label">Amount </label>
                            <input type="text" class="form-control @error('amount') is-invalid @enderror" name="amount" value="{{ $edit_data->amount}}" id="amount" {{-- required="" --}}>
                            @error('amount')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                    </div>
                    <!-- col-end -->
                     <div class="col-sm-12">
                        <div class="form-group mb-3">
                            <label for="buyammount" class="form-label">Minimum Buy </label>
                            <input type="text" class="form-control @error('buyammount') is-invalid @enderror" name="buyammount" value="{{$edit_data->buyammount}}" id="buyammount" {{-- required="" --}}>
                            @error('buyammount')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                    </div>
                    <!-- col-end -->
                    <div class="col-sm-12 mb-3">
                        <div class="form-group">
                            <label for="status" class="d-block">Status</label>
                            <label class="switch">
                              <input type="checkbox" value="1" name="status" @if($edit_data->status==1)checked @endif>
                              <span class="slider round"></span>
                            </label>
                            @error('status')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                            @enderror
                        </div>
                    </div>
                    <!-- col end -->
                    <div>
                        <input type="submit" class="btn btn-success" value="Submit">
                    </div>

                </form>

            </div> <!-- end card-body-->
        </div> <!-- end card-->
    </div> <!-- end col-->
   </div>
</div>
@endsection


@section('script')
<script src="{{asset('public/backEnd/')}}/assets/libs/parsleyjs/parsley.min.js"></script>
<script src="{{asset('public/backEnd/')}}/assets/js/pages/form-validation.init.js"></script>
<script src="{{asset('public/backEnd/')}}/assets/libs/select2/js/select2.min.js"></script>
<script src="{{asset('public/backEnd/')}}/assets/js/pages/form-advanced.init.js"></script>
@endsection
