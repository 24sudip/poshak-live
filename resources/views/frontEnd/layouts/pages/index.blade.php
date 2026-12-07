@extends('frontEnd.layouts.master')
@section('title','Home')
@push('seo')
@endpush

@push('css')
@endpush

@section('content')
    <!-- banner -->
    <section id="quicktech-banner">
      <div class="swiper">
        <div class="swiper-wrapper">
          @forelse($sliders as $row)
          <div class="swiper-slide">
            <a href="{{ $row->link }}">
              <img src="{{ asset($row->image) }}" class="w-100" alt="Slider Image-{{ $loop->iteration }}" />
            </a>
          </div>
          @empty
          @endforelse
        </div>
        <!-- If we need pagination -->
        <div class="swiper-pagination"></div>
      </div>
    </section>
    <!-- banner -->
    <!-- ad-1 -->
    <!-- <section id="quicketch-ad"><div class="container"><div class="row"><div class="col-lg-12"><div class="quicktech-ad-gif"><a href="categories.html"><img src="{{ asset('public/frontEnd') }}/images/ad1.gif" class="w-100" alt=""
              /></a></div></div></div></div></section> -->
    <!-- ad-1 -->
    <!-- shop categories -->
    
    @foreach($sections as $section)
    @if($section->id==1)
    <section id="quicktech-shopcategories" >
      <div class="container">
        <div class="row mt-5">
          <div class="col-lg-12">
            <div class="quicktech-main-head text-center">
              <p>Shop By Categories</p>
            </div>
          </div>
        </div>
        <div class="row mb-3 gapp">
          @forelse($frontcategory as $row)
          <div class="col-lg-3 col-6">
            <div class="quicktech-shopbycategories text-end">
              <a href="{{ route('category', $row->slug) }}">
                <img class="catt-main" src="{{ asset($row->image) }}" class="w-100" alt="Category Image" /> 
               
                </a>
                 <p class="quicktech-category-name">{{ $row->name }}</p>
            </div>
          </div>
          @empty
          
            <div class="col-lg-3 col-6 col-sm-6">
                <h3>No Categories Available</h3>
            </div>
          @endforelse
        </div>
      </div>
    </section>
    @endif
    <!-- shop categories -->
    
    <!-- shop categories -->
    @if($section->id==2)
    <section id="quicktech-shopcategories">
      <div class="container">
        <div class="row mt-5">
          <div class="col-lg-12">
            <div class="quicktech-main-head text-center">
              <p>Shop By Subcategories</p>
            </div>
          </div>
        </div>
        <div class="row mb-3 gapp">
          @forelse($frontcategory as $row)
          <div class="col-lg-3 col-6">
            <div class="quicktech-shopbycategories text-end">
              <a href="{{ route('category', $row->slug) }}">
                <img class="catt-main" src="{{ asset($row->image) }}" class="w-100" alt="Category Image" /> 
               
                </a>
                 <p class="quicktech-category-name">{{ $row->name }}</p>
            </div>
          </div>
          @empty
            <div class="col-lg-3 col-6 col-sm-6">
                <h3>No Subcategories Available</h3>
            </div>
          @endforelse
        </div>
      </div>
    </section>
    @endif
    <!-- shop categories -->
    
    
    <!-- concerns -->
    <!--<section id="quicktech-concerns">-->
    <!--  <div class="container">-->
    <!--    <div class="row">-->
    <!--      <div class="col-lg-12">-->
    <!--        <div class="quicktech-main-head text-center">-->
    <!--          <p>SHOP BY CONCERN</p>-->
    <!--        </div>-->
    <!--      </div>-->
    <!--    </div>-->
    <!--    <div class="quicktech-concern-img">-->
    <!--      @forelse($concerns as $row)-->
    <!--      <div class="quicktech-c-main">-->
    <!--        <a href="{{ $row->link }}">-->
    <!--          <img src="{{ asset($row->image) }}" alt="" />-->
    <!--        </a>-->
    <!--      </div>-->
    <!--      @empty-->
    <!--      @endforelse-->
    <!--    </div>-->
    <!--  </div>-->
    <!--</section>-->
    <!-- concerns -->
    <!-- winter sale button -->
    <section id="winter-sale">
      <div class="container">
        <!--<div class="row">-->
        <!--  <div class="col-lg-12">-->
        <!--    <div class="quicktech-winsale-btn text-center">-->
        <!--      <a href="{{ route('offercategory',  $offerCatFirst->slug) }}">-->
        <!--        <img src="{{ asset('public/frontEnd') }}/images/jacket.png" alt="" /> {{ $offerCatFirst->name }} <img src="{{ asset('public/frontEnd') }}/images/winter.png" alt="" />-->
        <!--      </a>-->
        <!--    </div>-->
        <!--  </div>-->
        <!--</div>-->
      </div>
    </section>
    <!-- winter sale button -->
     <!-- new arrival -->
     @if($section->id==3)
    <section id="quicktech-bestselling">
      <div class="container">
        <div class="row">
          <div class="col-lg-8 ms-auto">
            <div class="quicktech-main-head d-flex justify-content-between align-items-center">
              <p>NEW ARRIVAL PRODUCTS</p>
              <a href="{{route('newarival')}}">View All</a>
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
      </div>
    </section>
    @endif
    <!-- New Arrival -->
    
    
    
    <!-- BEST SELLING -->
    @if($section->id==4)
    <section id="quicktech-bestselling">
      <div class="container">
        <div class="row">
          <div class="col-lg-8 ms-auto">
             <div class="quicktech-main-head d-flex justify-content-between align-items-center">
                  <p>BEST SELLING PRODUCTS</p>
              <a href="{{route('bestsale')}}">View All</a>
            </div>
          </div>
        </div>
        <div class="row gapp mt-4 mb-5">

          @forelse($bestsells as $row)
          <div class="col-lg-3 col-6 col-sm-6">
            <a href="{{ route('product', $row->slug) }}">
              <div class="quictech-product-img text-center">
                <img src="{{ asset($row->image->image) }}" class="w-100" alt="Image" />
                <div class="quickech-wishlist">
                  <!--<a class="quicktech-wish" href="#">-->
                  <!--  <i class="fa-regular fa-heart"></i>-->
                  <!--</a>-->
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
                <p>৳ {{ $row->new_price }} <s>৳ {{ $row->old_price }}</s>
                </p>
                @if($row->variants->count() > 0)
                        <a href="{{ route('product', $row->slug) }}" class="cart-btnn">ADD TO CART</a>
                @else
                <form action="{{ route('cart.store') }}" method="POST" class="add-to-cart-form">
                    @csrf
                    <input type="hidden" name="id" value="{{ $row->id }}" />
                    <input type="hidden" name="qty" class="qty" value="1">
                    {{-- <a href="cart.html" class="cart-btnn">ADD TO CART</a> --}}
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
      </div>
    </section>
    @endif
    <!-- BEST SELLING -->
    
      <!-- TRENDING -->
    @if($section->id==5)
    <section id="quicktech-bestselling">
      <div class="container">
        <div class="row">
          <div class="col-lg-8 ms-auto">
             <div class="quicktech-main-head d-flex justify-content-between align-items-center">
              <p>TRENDING PRODUCTS</p>
              <a href="{{route('trending')}}">View All</a>
            </div>
          </div>
        </div>
        <div class="row gapp mt-4 mb-5">

        @forelse($trendings as $row)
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
      </div>
    </section>
    @endif
    <!-- TRENDING -->
    
      <!-- FEATURED -->
    @if($section->id==6)
    <section id="quicktech-bestselling">
      <div class="container">
        <div class="row">
          <div class="col-lg-8 ms-auto">
            <div class="quicktech-main-head d-flex justify-content-between align-items-center">
              <p>FEATURED PRODUCTS</p>
              <a href="{{route('featured')}}">View All</a>
            </div>
          </div>
        </div>
        <div class="row gapp mt-4 mb-5">
          @forelse($feature_products as $row)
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
                <p>৳{{ $row->new_price }} <s>৳{{ $row->old_price }}</s></p>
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
      </div>
    </section>
    @endif
    <!-- FEATURED -->
    @endforeach
@endsection

@push('script')
@endpush
