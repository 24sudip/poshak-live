@extends('frontEnd.layouts.master')
@section('title','Customer Checkout')
@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/select2.min.css')}}">
@endpush
@section('content')
    @php
        $subtotal = str_replace([',', '.00'], '', Cart::instance('shopping')->subtotal());
        $shipping = Session::get('shipping') ?? 0;
        $coupon = Session::get('discountCoupon');
        $discount = Session::get('discountAmount') ?? 0;
        
        $total_amount = 0;
        foreach (Cart::instance('shopping')->content() as $value) {
            $extra_price = collect($value->options->attributes)->sum('attribute_price');
            $item_price = ($value->price + $extra_price) * $value->qty;
            $total_amount += $item_price;
        }
    @endphp

    <!-- checkout -->
    <section class="pt-100">
      <div class="container quicktec-container">
        <div class="row mt-5">

          <!-- Billing & Shipping Section -->
          <div class="col-lg-8">
            <h4 class="quicktec-title">BILLING & SHIPPING</h4>
            <div class="row">
              <div class="col-md-6">
                <input type="text" class="form-control quicktec-form-control" name="name" id="name"  value="{{ old('name') }}" placeholder="Name" required>
              </div>
              <div class="col-md-6">
                <input type="text" class="form-control quicktec-form-control" name="phone" id="phone" value="{{ old('phone') }}" placeholder="8801720299987" required>
              </div>
            </div>
            <input type="text" class="form-control quicktec-form-control" name="address" id="address" value="{{ old('address') }}" placeholder="Address" required>
                  
             <div class="row">
                <div class="col-md-6">
                <input type="text" class="form-control quicktec-form-control" name="zilla" id="zilla" value="{{ old('zilla') }}"  placeholder="Zila" required>
              </div>
               <div class="col-md-6">
                <input type="text" class="form-control quicktec-form-control" name="thana" id="thana"   value="{{ old('thana') }}"  placeholder="Thana" required>
              </div>
            </div>
            <input type="text" class="form-control quicktec-form-control" name="email" id="email"  value="{{ old('email') }}" placeholder="demo@accountkit.com">
            <textarea class="form-control quicktec-form-control" name="order_note" id="order_note"  value="{{ old('order_note') }}" rows="2" placeholder="Order Note"></textarea>
      
        </div>
        
        <!-- Name and Phone Inputs -->
       
         {{--   <div class="col-md-6">
                <label for="name" class="form-label">Name</label>
                <input type="text" class="form-control @error('name') is-invalid @enderror" name="name" id="name" value="{{ old('name') }}" placeholder="Name" required>
                @error('name')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>

            <div class="col-md-6">
                <label for="phone" class="form-label">Phone</label>
                <input type="text" class="form-control @error('phone') is-invalid @enderror" name="phone" id="phone" value="{{ old('phone') }}" placeholder="8801720299987" required>
                @error('phone')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>
        </div>

        <!-- Address Input -->
        <label for="address" class="form-label">Address</label>
        <input type="text" class="form-control @error('address') is-invalid @enderror" name="address" id="address" value="{{ old('address') }}" placeholder="Address" required>
        @error('address')
            <div class="invalid-feedback">{{ $message }}</div>
        @enderror

        <!-- Zilla and Thana Inputs -->
        <div class="row">
            <div class="col-md-6">
                <label for="zilla" class="form-label">Zila</label>
                <input type="text" class="form-control @error('zilla') is-invalid @enderror" name="zilla" id="zilla" value="{{ old('zilla') }}" placeholder="Zila" required>
                @error('zilla')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>

            <div class="col-md-6">
                <label for="thana" class="form-label">Thana</label>
                <input type="text" class="form-control @error('thana') is-invalid @enderror" name="thana" id="thana" value="{{ old('thana') }}" placeholder="Thana" required>
                @error('thana')
                    <div class="invalid-feedback">{{ $message }}</div>
                @enderror
            </div>
        </div>

        <!-- Order Note (Optional) -->
        <label for="order_note" class="form-label">Order Note</label>
        <textarea class="form-control @error('order_note') is-invalid @enderror" name="order_note" id="order_note" rows="2" placeholder="Order Note">{{ old('order_note') }}</textarea>
        @error('order_note')
            <div class="invalid-feedback">{{ $message }}</div>
        @enderror
          </div>  --}}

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
                <input type="hidden" name="zilla" id="hidden_zilla">
                <input type="hidden" name="thana" id="hidden_thana">
                <input type="hidden" name="order_note" id="hidden_order_note">

                <h6>Choose Shipping Method</h6>
                @foreach($shippingcharge as $key => $value)
                <div class="form-check">
                  <input class="form-check-input shippingcharge_id" type="radio" name="shippingcharge_id" id="{{ $value->id }}" value="{{ $value->id }}" {{ $key == 0 ? 'checked' : '' }} >
                  <label class="form-check-label" for="quicktec-outsideDhaka"> {{$value->name}} </label>
                </div>
                @endforeach
                <br>
                <p>Total Tk: ৳{{ $total_amount }}</p>
           
                <hr>
                <h6>Total Amount</h6>
                <p class="quicktec-total" id="total-amount">৳{{ ($total_amount + $shipping) - $discount }}</p>
                     <!--<p>If you pay the delivery charge in advance, you will get 100 taka off!</p>-->
                    <!--<p class="fw-bold">ডেলিভারি চার্জ অগ্রিম পরিশোধ করলে 100 টাকা ছাড়!</p>-->
                  {{--  <p class="fw-bold">প্রিয় গ্রাহক দয়া করে ফেক অর্ডার করবেন না।আপনার ক্যান্সেল রেট বেশি হলে অগ্রিম ডেলিবারি চার্জ নিয়ে অর্ডার কনফার্ম করা হবে। ধন্যবাদ।</p>
               --}}
               
               
                <h6>Choose Payment Method</h6>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="quicktec-paymentMethod" id="quicktec-cod" checked>
                  <label class="form-check-label" for="quicktec-cod"> Cash on delivery </label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="quicktec-paymentMethod" id="quicktec-bkash" disabled="">
                  <label class="form-check-label" for="quicktec-bkash"> Bkash </label>
                </div>
                <div class="form-check">
                  <input class="form-check-input" type="radio" name="quicktec-paymentMethod" id="quicktec-card" disabled="">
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
<script>
    document.addEventListener('DOMContentLoaded', function () {
        window.dataLayer = window.dataLayer || [];
        
        window.dataLayer.push({
            event: 'begin_checkout',
            ecommerce: {
                checkout: {
                    products: {!! json_encode(Cart::content()->map(function($item) {
                        return [
                            'id' => $item->id,
                            'name' => $item->name,
                            'price' => $item->price,
                            'quantity' => $item->qty,
                            'size' => $item->options->size ?? '',
                            'color' => $item->options->color ?? ''
                        ];
                    })->values()) !!}
                }
            }
        });
    });
</script>


@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/select2.min.js"></script>
@endpush
