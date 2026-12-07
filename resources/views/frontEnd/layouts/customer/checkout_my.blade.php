@extends('frontEnd.layouts.master')
@section('title','Customer Checkout')
@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/select2.min.css')}}">
@endpush
@section('content')
    @php
        $subtotal = Cart::instance('shopping')->subtotal();
        $subtotal=str_replace(',','',$subtotal);
        $subtotal=str_replace('.00', '',$subtotal);
        $shipping = Session::get('shipping')?Session::get('shipping'):0;
        $coupon = Session::get('discountCoupon');
        $discount = Session::get('discountAmount')?Session::get('discountAmount'):0;
    @endphp

    <!-- checkout -->
    <section id="quicktech-checkout" class="pt-100">
      <div class="container quicktec-container">
        <div class="row mt-5">

          <!-- Billing & Shipping Section -->
          <div class="col-lg-8">
            <h4 class="quicktec-title">BILLING & SHIPPING</h4>
            <div class="row">
              <div class="col-md-6">
                <input type="text" class="form-control quicktec-form-control" name="name" id="name" value="{{ old('name') }}" placeholder="Name">
              </div>
              <div class="col-md-6">
                <input type="text" class="form-control quicktec-form-control" name="phone" id="phone" value="{{ old('phone') }}" placeholder="8801720299987">
              </div>
            </div>
            <input type="text" class="form-control quicktec-form-control" name="address" id="address" value="{{ old('address') }}" placeholder="Address">
            <input type="email" class="form-control quicktec-form-control" name="email" id="email" value="{{ old('email') }}" placeholder="demo@accountkit.com">
            <textarea class="form-control quicktec-form-control" name="order_note" id="order_note" value="{{ old('order_note') }}" rows="2" placeholder="Order Note (optional)"></textarea>
          </div>

          <!-- Summary Section -->
          <div class="col-lg-4 quicktec-summary" id="checkoutSummary">
            <h4 class="quicktec-title text-danger">Have Coupon / Voucher?</h4>
            <form action="{{ route('coupon.apply') }}" method="POST">
                @csrf
                <div class="quicktech-coupon">
                  <input type="text" id="promoCode" name="couponcode" placeholder="Eter your Coupon / Voucher">
                  <input type="hidden" name="cartamount" value="{{ $subtotal }}">
                  <button class="apply-btn">Apply</button>
                </div>
            </form>
            <br>
            @if($discount && $coupon)
            <div class="d-flex justify-content-between">
                <h6 class="text-bold">Coupon : {{ $coupon }}</h6>
                <span>৳{{ $discount }}</span>
            </div>
            <hr>
            @endif

            <form action="{{route('customer.ordersave')}}" method="POST" data-parsley-validate="">
                @csrf

                <input type="hidden" name="name" id="hidden_name">
                <input type="hidden" name="phone" id="hidden_phone">
                <input type="hidden" name="email" id="hidden_email">
                <input type="hidden" name="address" id="hidden_address">
                <input type="hidden" name="order_note" id="hidden_order_note">

                <h6>Choose Shipping Method</h6>
                @foreach($shippingcharge as $key => $value)
                <div class="form-check">
                  <input class="form-check-input shippingcharge_id" type="radio" name="shippingcharge_id" id="{{ $value->id }}" value="{{ $value->id }}" {{ $key == 0 ? 'checked' : '' }} >
                  <label class="form-check-label" for="quicktec-outsideDhaka"> {{$value->name}} </label>
                </div>
                @endforeach
                <br>
                <p>Total MRP: ৳{{ $subtotal }}</p>
                <hr>
                <h6>Total Amount</h6>
                <p class="quicktec-total" id="total-amount">৳{{ ($subtotal + $shipping) - $discount }}</p>
                <h6>Choose Payment Method</h6>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="quicktec-paymentMethod" id="quicktec-cod" checked>
                  <label class="form-check-label" for="quicktec-cod"> Cash on delivery </label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="quicktec-paymentMethod" id="quicktec-bkash">
                  <label class="form-check-label" for="quicktec-bkash"> Bkash </label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="quicktec-paymentMethod" id="quicktec-card">
                  <label class="form-check-label" for="quicktec-card"> Pay with Card/Mobile Wallet </label>
                </div>
                <button type="submit" class="btn quicktec-order-btn mt-3">PLACE ORDER</button>
            </form>

          </div>

        </div>
      </div>
    </section>
    <!-- checkout -->

@endsection
@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/select2.min.js"></script>
@endpush
