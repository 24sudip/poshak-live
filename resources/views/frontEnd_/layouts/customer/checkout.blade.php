@extends('frontEnd.layouts.master')
@section('title','Customer Checkout')
@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/select2.min.css')}}">
@endpush
@section('content')
<section class="chheckout-section">
    @php
        $subtotal = Cart::instance('shopping')->subtotal();
        $subtotal=str_replace(',','',$subtotal);
        $subtotal=str_replace('.00', '',$subtotal);
        $shipping = Session::get('shipping')?Session::get('shipping'):0;

    @endphp

      <style>
      .parsley-error {
	border: 1px solid #ddd !important;
}
                                            </style>

    <div class="container">


        <div class="row">
            <div class="col-sm-5">
                <div class="checkout-shipping">
                    <form action="{{route('customer.ordersave')}}" method="POST" data-parsley-validate="">
                    @csrf
                    <div class="card">
                        <div class="card-header text-center">
                            <h6 class="potro_font">
                            অর্ডারটি কনফার্ম করতে আপনার নাম, ঠিকানা, মোবাইল নাম্বার লিখে<span style="color: red;" >  অর্ডার  কনফার্ম করুন </span>          বাটনে ক্লিক করুন
                            </h6>
                        </div>
                        <div class="card-body">
                            <div class="row">
                                <div class="col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="name">আপনার নাম *</label>
                                        <input type="text" id="name" class="form-control @error('name') is-invalid @enderror" name="name" value="{{old('name')}}" placeholder="আপনার নাম" required>
                                        @error('name')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                    </div>
                                </div>
                                <!-- col-end -->
                                <div class="col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="phone">আপনার মোবাইল *</label>
                                        <input type="text" minlength="11" id="number" maxlength="11" pattern="0[0-9]+" title="please enter number only and 0 must first character" title="Please enter an 11-digit number." id="phone" class="form-control @error('phone') is-invalid @enderror" name="phone" value="{{old('phone')}}" placeholder="+৮৮ বাদে ১১ সংখ্যা "  required>
                                        @error('phone')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                    </div>
                                </div>
                                <!-- col-end -->
                                <div class="col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="address">আপনার ঠিকানা  *</label>
                                        <input type="address" id="address" class="form-control @error('address') is-invalid @enderror" placeholder="রোড নাম্বার,বাসা নাম্বার, সহ সম্পূর্ণ ঠিকানা" name="address" value="{{old('address')}}"  required>
                                        @error('email')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                    </div>
                                </div>
                                <div class="col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="note">ডেলিভারি নোট (যদি থাকে) </label>
                                        <input type="note" id="note" class="form-control @error('note') is-invalid @enderror" placeholder="কালার, সাইজ,, অর্ডার অথবা ডেলিভারি সম্পর্কে" name="note" value="{{old('note')}}" >
                                        @error('email')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                    </div>
                                </div>
                                <div class="col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="area">আপনার এরিয়া সিলেক্ট করুন  *</label>

                                        @foreach($shippingcharge as $key=>$value)
                                            <div class="form-check">
                                              <input class="form-check-input area" type="radio" name="area" value="{{$value->id}}" id="id{{$value->id}}" required/>
                                              <label class="form-check-label" for="id{{$value->id}}" style="color: #000000 !important">
                                                {{$value->name}}
                                              </label>
                                            </div>
                                          @endforeach
                                        @error('email')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror
                                    </div>
                                </div>

                                <div class="col-sm-12">
                                    <div class="form-group mb-3">
                                        <label for="area">পেমেন্ট মেথড   *</label>
                                        <select type="area" id="area" class="form-control @error('area') is-invalid @enderror" name="method" required>
                                            <option value="{{$value->id}}" selected > ক্যাশ অন ডেলিভারি </option>
                                        </select>

                                        @error('email')
                                            <span class="invalid-feedback" role="alert">
                                                <strong>{{ $message }}</strong>
                                            </span>
                                        @enderror

                                    </div>
                                </div>

                                <!-- col-end -->
                                <div class="col-sm-12">
                                    <div class="form-group">
                                        <button class="order_place animate-up-down" type="submit" >অর্ডার কনফার্ম করুন </button>
                                    </div>
                                    <div class="text-center text-sm mt-3">
                                        <h6 style="font-size: 13px;"><b>
                                            বিঃদ্রঃ ১০০ % শিউর না হয়ে অহেতুক অর্ডার করবেন না, দয়া করে!!
                                        </b></h6>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- card end -->
                </form>
                </div>
            </div>
            <!-- col end -->
            <div class="col-sm-7 cust-order-1">
                <div class="cart_details table-responsive-sm">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="potro_font">অর্ডার ইনফরমেশন</h5>
                        </div>
                        <div class="card-body cartlist">
                            <table class="cart_table table table-bordered table-striped text-center mb-0">
                                <thead>
                                    <tr>
                                        <th style="width: 10%;"></th>
                                        <th style="width: 20%;">Product</th>
                                        <th style="width: 10%;">Color</th>
                                        <th style="width: 20%;">Price</th>
                                        <th style="width: 20%;">Qty</th>
                                        <th style="width: 20%;">Total</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    @foreach(Cart::instance('shopping')->content() as $value)
                                    <tr>
                                        <td>
                                            <button class="cart_remove" data-id="{{$value->rowId}}"><i class="fas fa-trash text-danger"></i></button>
                                        </td>
                                        <td class="text-left">
                                            <a style="font-size: 14px;" href="{{route('product',$value->options->slug)}}"><img src="{{asset($value->options->image)}}" style="height: 30px;" width="30"> {{Str::limit($value->name,20)}}</a>
                                        </td>
                                        <td>{{ $value->options->color }}</td>
                                        <td>৳{{$value->price}}</td>
                                        <td width="15%" class="cart_qty">
                                            <div class="qty-cart vcart-qty">
                                                <div class="quantity">
                                                    <button class="minus cart_decrement"  data-id="{{$value->rowId}}">-</button>
                                                    <input type="text" value="{{$value->qty}}" readonly />
                                                    <button class="plus  cart_increment" data-id="{{$value->rowId}}">+</button>
                                                </div>
                                            </div>
                                        </td>
                                        <td>৳{{$value->price*$value->qty}}</td>
                                    </tr>
                                    @endforeach
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <th colspan="4" class="text-end px-4">Net Total</th>
                                        <td><span id="net_total">৳{{$subtotal}}</span></td>
                                    </tr>
                                    <tr>
                                        <th colspan="4" class="text-end px-4">Shipping Cost</th>
                                        <td>
                                            <span id="cart_shipping_cost">৳{{$shipping}}</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th colspan="4" class="text-end px-4">Grand Total</th>
                                        <td>
                                            <span id="grand_total">৳{{$subtotal+$shipping}}</span>
                                        </td>
                                    </tr>
                                </tfoot>
                            </table>

                        </div>
                    </div>
                </div>
            </div>
            <!-- col end -->
        </div>
    </div>
</section>
@endsection
@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/select2.min.js"></script>
<script>
    $(document).ready(function() {
        $('.select2').select2();

        dataLayer.push({
            event :'Initiate Checkout',
            ecommerce : {
               currency: 'BDT',
               netTotal : {{$subtotal}},
               shipping : {{$shipping}},
               grandTotal : {{$subtotal+$shipping}}
            }
        });
    });
</script>
<script>
     $(".area").on("change", function () {
        var id = $(this).val();
        $.ajax({
            type: "GET",
            data: { id: id },
            url: "{{route('shipping.charge')}}",
            dataType: "html",
            success: function(response){
                $('.cartlist').html(response);
            }
        });
    });
</script>
@endpush
