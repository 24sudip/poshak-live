@extends('frontEnd.layouts.master')
@section('title', 'New Arival')
@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/jquery-ui.css')}}">
@endpush
@section('content')
<section id="quicktech-bestselling" class="pt-152">
    <div class="container">
        <div class="row">
            <div class="col-sm-12">
                <div class="page_title">
                    <p>New Arival Product</p>
                </div>
            </div>
        </div>

        <div class="row gapp mt-4 mb-5">
            
            @forelse($newarivals as $row)
              <div class="col-lg-3 col-6 col-sm-6">
                <a href="{{ route('product', $row->slug) }}">
                  <div class="quictech-product-img text-center">
                    <img src="{{ asset($row->image->image) }}" class="w-100" alt="Image" />
                    <div class="quickech-wishlist">
                        
                      <div class="quickech-wishlist wishlist-item" data-product-id="{{ $row->id }}">
                          <a class="quicktech-wish" href="javascript:void(0)">
                            @if(isset(Auth::guard('customer')->user()->id) == @$row->wishlist->customer_id && $row->id == isset($row->wishlist->product_id))
                            <i class="fa-regular fa-heart wishlist-icon"></i>
                            @else
                            <i class="fa-regular fa-heart"></i>
                            @endif
                          </a>
                      </div>
                      
                    </div>
                    
                    <h4 style="white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 100%;" class="hov">{{ Str::limit($row->name, 40) }}</h4>
                    @if($row->old_price)
                    <span>SALE</span>
                    @endif
                    <p>৳ {{ $row->new_price }} <s>৳ {{ $row->old_price }}</s></p>
                    @if($row->variants->count() > 0)
                        <a href="{{ route('product', $row->slug) }}" class="cart-btnn">ADD TO CART</a>
                    @else
                    <form action="{{ route('cart.store') }}" method="POST" class="add-to-cart-form">
                        @csrf
                        <input type="hidden" name="id" value="{{ $row->id }}" />
                        <input type="hidden" name="qty" class="qty" value="1">
                        <button type="submit" class="cart-btnn">ADD TO CART</button>
                    </form>
                    @endif
                   
                  </div>
                </a>
              </div>
            @empty
                <div class="col-lg-3 col-6 col-sm-6">
                    <h3>No Product Available</h3>
                </div>
            @endforelse
          

        </div>
        <div class="row">
            <div class="col-sm-12"> 
                <div class="custom_paginate">   
                    {{$newarivals->links('pagination::bootstrap-4')}}
                </div>  
            </div>  
        </div> 
    </div>
</section>
@endsection