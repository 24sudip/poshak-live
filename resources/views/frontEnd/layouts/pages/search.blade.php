@extends('frontEnd.layouts.master')
@section('title',$keyword)
@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/jquery-ui.css')}}">
@endpush
@section('content')
<section id="quicktech-bestselling" class="pt-100">
    <div class="container">
        <div class="row mt-4 mb-5">
          <div class="col-lg-12">
            <div class="quicktech-main-head text-center">
              <p>Search By : {{$keyword}}</p>
            </div>
          </div>
        </div>
        <div class="row gapp mt-4 mb-5">

          @forelse($products as $row)
          <div class="col-lg-3 col-sm-6">
            <a href="{{ route('product', $row->slug) }}">
              <div class="quictech-product-img text-center">
                <img src="{{ asset($row->image->image) }}" class="w-100" alt="" />
                <div class="quickech-wishlist">
                  <a class="quicktech-wish" href="#">
                    <i class="fa-regular fa-heart"></i>
                  </a>
                </div>
                <h4 class="hov">{{Str::limit($row->name,25)}}</h4>
                @if($row->old_price)
                <span>SALE</span>
                @endif
                <p>৳ {{ $row->new_price }} <s>৳ {{ $row->old_price }}</s>
                </p>
                <form action="{{ route('cart.store') }}" method="POST" class="add-to-cart-form">
                    @csrf
                    <input type="hidden" name="id" value="{{ $row->id }}" />
                    <input type="hidden" name="qty" class="qty" value="1">
                    {{-- <a href="cart.html" class="cart-btnn">ADD TO CART</a> --}}
                    <button type="submit" class="cart-btnn">ADD TO CART</button>
                </form>
              </div>
            </a>
          </div>
          @empty
          @endforelse

        </div>
        <div class="row mb-3">
            <div class="col-sm-12">
                <div class="custom_paginate">
                    {{$products->links('pagination::bootstrap-4')}}
                </div>
            </div>
        </div>
    </div>
</section>
@endsection
