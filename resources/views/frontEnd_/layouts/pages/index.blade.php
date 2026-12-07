@extends('frontEnd.layouts.master')
@section('title','Home')
@push('seo')
<meta name="app-url" content="">
<meta name="robots" content="index, follow">
<meta name="description" content="" />
<meta name="keywords" content="">

<!-- Twitter Card data -->
<meta name="twitter:card" content="product">
<meta name="twitter:site" content="">
<meta name="twitter:title" content="">
<meta name="twitter:description" content="">
<meta name="twitter:creator" content="">
<meta name="twitter:image" content="">

<!-- Open Graph data -->
<meta property="og:title" content="" />
<meta property="og:type" content="website" />
<meta property="og:url" content="" />
<meta property="og:image" content="" />
<meta property="og:description" content="" />
<meta property="og:site_name" content="" />
<meta property="fb:app_id" content="">

@endpush

@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/owl.carousel.min.css')}}">
<link rel="stylesheet" href="{{asset('public/frontEnd/css/owl.theme.default.min.css')}}">
<link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/3.5.2/animate.css" rel="stylesheet" />
@endpush
@section('content')



<section class="slider-section container">

   <div class="category-fluid my-2 mx-4">
       <div class="row">
           <div class="col-sm-12 col-12">
                <div class="main-slider mt-2 owl-carousel">
                    @foreach($sliders as $key=>$value)
                    <div class="slider-item">
                        <img src="{{asset($value->image)}}" alt="">
                    </div>
                    <!-- slider item -->
                    @endforeach
                </div>
           </div>
       </div>
   </div>
</section>
<!-- slider end -->
<div class="home-category container">
    <div class="category-fluid my-2 mx-4">
        <div class="row">
            <div class="col-sm-12">
                <div class="category-slider owl-carousel">
                    @foreach($frontcategory as $key=>$value)
                    <div class="category-item">
                        <a href="{{route('category',$value->slug)}}">
                            <img src="{{asset($value->image)}}" alt="">
                            <p class="text-truncate">{{$value->name}}</p>
                        </a>
                    </div>
                    @endforeach
                </div>
            </div>
        </div>
    </div>
</div>
<section class="hot-deals-section container">
    <div class="category-fluid my-2 mx-4">
        <div class="row">
            <div class="col-12">
                <div class="hot-deals-inner">
                    <div class="row mb-3">
                        <div class="col-md-6 col-6">
                            <div class="hot-deals-img">
                                <!--<img src="{{asset('public/frontEnd/images/hot-deal-logo.gif')}}" alt="" />-->
                                <h5 class="potro_font mt-4"> <b> Recommended For You </b> </h5>
                            </div>
                        </div>
                        <div class="col-md-6 col-6">
                            <div class="hot-deals-btn viewbtn">
                                <a href="{{route('hotdeals')}}" class="potro_font"> View All <i class="fa fa-angle-right"></i></a>
                            </div>
                        </div>
                    </div>

                    <div class="owl-carousel  hotdeals-slider hotdeals-slider-one">
                        @foreach($hotdeal_top as $key=>$value)
                        <div class="hot-deals-product">
                            <a href="{{route('product',$value->slug)}}">
                                <div class="deals-discount">
                                    <div class="discount-wrapper">
                                        <img class="img" src="{{asset('public/frontEnd/images/hot-deals.png')}}" alt="" />
                                        @if($value->old_price)
                                        <span>@php $discount=(((($value->old_price)-($value->new_price))*100) / ($value->old_price)) @endphp -{{number_format($discount,0)}}%</span> <br />
                                        <span>ছাড়</span>
                                        @endif
                                    </div>
                                </div>
                                <p class="hotdeal_price">৳ {{$value->new_price}}</p>
                                <img src="{{asset($value->image?$value->image->image:'')}}" alt="{{$value->name}}" />
                            </a>
                        </div>
                        @endforeach
                    </div>
                    <div class="owl-carousel hotdeals-slider">
                        @foreach($hotdeal_bottom as $key=>$value)
                        <div class="hot-deals-product">
                            <a href="{{route('product',$value->slug)}}">
                                <div class="deals-discount">
                                    <div class="discount-wrapper">
                                        <img src="{{asset('public/frontEnd/images/hot-deals.png')}}" alt="" />
                                        @if($value->old_price)
                                        <span>@php $discount=(((($value->old_price)-($value->new_price))*100) / ($value->old_price)) @endphp -{{number_format($discount,0)}}%</span> <br />
                                        <span>ছাড়</span>
                                        @endif
                                    </div>
                                </div>
                                <p class="hotdeal_price">৳ {{$value->new_price}}</p>
                                <img src="{{asset($value->image?$value->image->image:'')}}" alt="{{$value->name}}" />
                            </a>
                        </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


<section class="home-product container">
    <div class="category-fluid my-2 mx-4">
        <div class="row">
            <div class="bg-light col-12">
                @foreach($frontcategory as $category)
                @php $homeproducts = App\Models\Product::where(['status' => 1, 'category_id'=>$category->id])->with('procolors')
                                            ->select('id', 'name', 'slug','new_price','old_price')
                                            ->limit(24)
                                            ->get();
                        @endphp

                @if($homeproducts && $homeproducts->count()>0)
                <div class="">
                    <div class="row mb-3">
                        <div class="col-md-6 col-6">
                            <div class="hot-deals-img">
                                <!--<img src="{{asset('public/frontEnd/images/hot-deal-logo.gif')}}" alt="" />-->
                                <a href="/category/{{$category->slug}}">
                                <h5 class="potro_font mt-4"> <b> {{ $category->name }} </b></h5>
                                </a>
                            </div>
                        </div>
                        <div class="col-md-6 col-6">
                            <div class="hot-deals-btn viewbtn">
                                <a href="/category/{{$category->slug}}" class="potro_font viewbtn"> View All <i class="fa fa-angle-right"></i></a>
                            </div>
                        </div>
                    </div>

                    <div class="owl-carousel  hotdeals-slider-cat hotdeals-slider-one">
                        
                        
                        
                        
                            @foreach($homeproducts as $key=>$value)
                            <div class="product_item">
                                <div class="product_item_inner">
                                <div class="pro_img">
                                    <a href="{{ route('product',$value->slug) }}">
                                        <img src="{{ asset($value->image ? $value->image->image : '') }}" alt="{{$value->name}}">
                                    </a>
                                    @if($value->old_price)
                                    <div class="discount">
                                        <p>Discount @php $discount=(((($value->old_price)-($value->new_price))*100) / ($value->old_price)) @endphp -{{number_format($discount,0)}}%</p>
                                    </div>
                                    @endif
                                </div>
                                <div class="pro_des">
                                    <div class="pro_price">
                                        <p>৳ {{ $value->new_price}} 
                                            @if($value->old_price)
                                            <del>৳ {{ $value->old_price}}</del>
                                            @endif
                                        </p>
                                    </div>
                                    <div class="pro_name">
                                        <a href="{{ route('product',$value->slug) }}" style="font-family: sans-serif;">{{Str::limit($value->name,55)}}</a>
                                    </div>
                                </div>
                                </div>
                                <div class="pro_btn">
                                    <form action="{{route('cart.store')}}" method="POST">
                                        @csrf
                                        <input type="hidden" name="id" value="{{$value->id}}" />
                                        <input type="hidden" name="qty" value="1" />
                                        @if($value->procolors->count()>0)
                                            <button><a href="{{ route('product',$value->slug) }}" class="text-light">অর্ডার করুন </a></button>
                                        @else
                                            <button type="submit">অর্ডার করুন</button>
                                        @endif
                                    </form>
                                </div>
                            </div>
                            @endforeach
                    </div>
                    
                </div>
                        @endif
                @endforeach
            </div>
        </div>
    </div>
</section>




<!--<section class="homeproduct">-->
<!--    <div class="category-fluid my-2 mx-4">-->
<!--        <div class="row">-->
<!--            <div class="col-sm-12">-->
<!--                <div class="sec_title">-->
<!--                    <h2 class="potro_font">প্রয়োজনীয় প্রোডাক্ট</h2>-->
<!--                </div>-->
<!--            </div>-->
<!--            <div class="col-sm-12">-->
<!--                <div class="main_product_inner">-->
<!--                    @foreach($products as $key=>$value)-->
<!--                    <div class="product_item">-->
<!--                        <div class="product_item_inner">-->
<!--                        <div class="pro_img">-->
<!--                            <a href="{{ route('product',$value->slug) }}">-->
<!--                                <img src="{{ asset($value->image ? $value->image->image : '') }}" alt="{{$value->name}}">-->
<!--                            </a>-->
<!--                            @if($value->old_price)-->
<!--                            <div class="discount">-->
<!--                                <p>Discount @php $discount=(((($value->old_price)-($value->new_price))*100) / ($value->old_price)) @endphp -{{number_format($discount,0)}}%</p>-->
<!--                            </div>-->
<!--                            @endif-->
<!--                        </div>-->
<!--                        <div class="pro_des">-->
<!--                            <div class="pro_price">-->
<!--                                <p>৳ {{ $value->new_price}} -->
<!--                                    @if($value->old_price)-->
<!--                                    <del>৳ {{ $value->old_price}}</del>-->
<!--                                    @endif-->
<!--                                </p>-->
<!--                            </div>-->
<!--                            <div class="pro_name">-->
<!--                                <a href="{{ route('product',$value->slug) }}">{{Str::limit($value->name,55)}}</a>-->
<!--                            </div>-->
<!--                        </div>-->
<!--                        </div>-->
<!--                        <div class="pro_btn">-->
<!--                            <form action="{{route('cart.store')}}" method="POST">-->
<!--                                @csrf-->
<!--                                <input type="hidden" name="id" value="{{$value->id}}" />-->
<!--                                <input type="hidden" name="qty" value="1" />-->
<!--                                <button type="submit">অর্ডার করুন</button>-->
<!--                            </form>-->
<!--                        </div>-->
<!--                    </div>-->
<!--                    @endforeach-->
<!--                </div>-->
<!--            </div>-->
<!--        </div>-->
<!--        <div class="row">-->
<!--            <div class="col-sm-12"> -->
<!--                <div class="custom_paginate">   -->
<!--                    {{$products->links('pagination::bootstrap-4')}}-->
<!--                </div>  -->
<!--            </div>  -->
<!--        </div> -->
<!--    </div>-->
<!--</section>-->



@endsection


@push('script')

 <script>
//     // Initially hide the preloader
//     $(document).ready(function () {
//         $("#loading").show();
//     });
    
//     // Show the preloader when the page starts loading
//     $(window).on("load", function () {
//         $("#loading").hide();
//     });
 </script>

<script src="{{asset('public/frontEnd/js/owl.carousel.min.js')}}"></script>
<script>
    $(document).ready(function(){
        $(".main-slider").owlCarousel({
            items: 1,
            loop: true,
            dots: false,
            autoplay: true,
            nav: true,
            autoplayHoverPause: false,
            margin: 0,
            mouseDrag: true,
            smartSpeed: 5000,
            autoplayTimeout: 8000,
            navText : ["<i class='fa-solid fa-angle-left'></i>","<i class='fa-solid fa-angle-right'></i>"],
            animateOut: 'fadeOut',
            animateIn: 'fadeInRight',
        });

    });
</script>
<script>
    $(document).ready(function () {
        $(".hotdeals-slider").owlCarousel({
            margin: 15,
            loop: true,
            dots: false,
            autoplay: true,
            autoplayTimeout: 4000,
            autoplayHoverPause: true,
            responsiveClass: true,
            responsive: {
                0: {
                    items: 2,
                    nav: true
                },
                600: {
                    items: 3,
                    nav: false
                },
                1000: {
                    items: 6,
                    nav: true,
                }
            }
        });

        $('.owl-nav').remove();
    });
</script>
<script>
    $(document).ready(function () {
        $(".hotdeals-slider-cat").owlCarousel({
            margin: 15,
            loop: true,
            dots: false,
            autoplay: true,
            autoplayTimeout: 4000,
            autoplayHoverPause: true,
            responsiveClass: true,
            responsive: {
                0: {
                    items: 2,
                    nav: true
                },
                600: {
                    items: 3,
                    nav: false
                },
                1000: {
                    items: 6,
                    nav: true,
                }
            }
        });

        $('.owl-nav').remove();
    });
</script>
<script>
    $(document).ready(function () {
        $(".category-slider").owlCarousel({
            margin: 15,
            loop: true,
            dots: false,
            autoplay: true,
            autoplayTimeout: 3000,
            autoplayHoverPause: true,
            responsiveClass: true,
            
            nav: true,
            mouseDrag: true,
            navText : ["<i class='fa-solid fa-angle-left'></i>","<i class='fa-solid fa-angle-right'></i>"],
            animateOut: 'fadeOut',
            animateIn: 'fadeInRight',
            
            responsive: {
                0: {
                    items: 5,
                    nav: true
                },
                600: {
                    items: 3,
                    nav: false
                },
                1000: {
                    items: 8,
                    nav: true
                }
            }
        });

        // $('.owl-nav').remove();
    });
</script>
@endpush