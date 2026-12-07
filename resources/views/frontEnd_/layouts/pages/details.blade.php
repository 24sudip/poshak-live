@extends('frontEnd.layouts.master') 
@section('title',$details->name) 

@push('seo')
<meta name="app-url" content="{{route('product',$details->slug)}}" />
<meta name="robots" content="index, follow" />
<meta name="description" content="{{ $details->meta_description}}" />
<meta name="keywords" content="{{ $details->slug }}" />

<!-- Twitter Card data -->
<meta name="twitter:card" content="product" />
<meta name="twitter:site" content="{{$details->name}}" />
<meta name="twitter:title" content="{{$details->name}}" />
<meta name="twitter:description" content="{{ $details->meta_description}}" />
<meta name="twitter:creator" content="Rizik.com.bd" />
<meta property="og:url" content="{{route('product',$details->slug)}}" />
<meta name="twitter:image" content="{{asset($details->image->image)}}" />

<!-- Open Graph data -->
<meta property="og:title" content="{{$details->name}}" />
<meta property="og:type" content="product" />
<meta property="og:url" content="{{route('product',$details->slug)}}" />
<meta property="og:image" content="{{asset($details->image->image)}}" />
<meta property="og:description" content="{{ $details->meta_description}}" />
<meta property="og:site_name" content="{{$details->name}}" />
@endpush 



@section('content')
<section class="product-section">
    <div class="container">
        <div class="row">
            <div class="col-sm-4">
                <div class="details_slider owl-carousel details-imgg">
                    @foreach($details->images as $value)
                    <div class="dimage_item">
                        <img src="{{asset($value->image)}}" />
                    </div>
                    @endforeach
                </div>
                <div class="indicator_thumb @if($details->images->count() > 4) thumb_slider owl-carousel @endif">
                    @foreach($details->images as $key=>$image)
                    <div class="indicator-item" data-id="{{$key}}">
                        <img src="{{asset($image->image)}}"/>
                    </div>
                    @endforeach
                </div>
            </div>
            <div class="col-sm-5">
                <div class="product">
                    <div class="product-cart">
                        <p class="name">{{$details->name}}</p>
                        <div class="sidee">
                           <div class="side-p">
                                 <p class="details-price">
                            @if($details->old_price)
                            <del>৳{{$details->old_price}}</del>
                            @endif
                            ৳{{$details->new_price}}
                        </p>
                           </div>
                        <div class="product-code">
                            <p><span>প্রোডাক্ট কোড : </span>{{$details->product_code}}</p>
                        </div>
                        </div>
                       
                        <form action="{{route('cart.store')}}" method="POST">
                            @csrf
                            <input type="hidden" name="id" value="{{$details->id}}" />
                            
                            <div class="my-3" >
                            
                              @if( ! $details->colors->isEmpty() )
                              <!--<div class="pro-color">-->
                              <!--  <div class="color_inner">-->
                              <!--    <ul>-->
                              <!--        <li style="color:black !important; margin-right:10px; padding-top:5px;">Color : </li>-->
                              <!--          @foreach($details->colors as $color)-->
                              <!--          <li>-->
                              <!--            <input type="radio" id="fc-option{{$color->id}}" class="emptyalert" value="{{$color->colorName}}" name="color" required />-->
                              <!--            <label for="fc-option{{$color->id}}" class=" selecSize">-->
                                              
                              <!--            </label>-->
                              <!--            <div class="check" style="background-color: {{$color->color}};"></div>-->
                              <!--          </li>-->
                              <!--          @endforeach-->
                              <!--    </ul>-->
                              <!--  </div>-->
                              <!--</div>-->
                              
                                <div class="pro-color">
                                    <div class="color_inner">
                                        <label for="colorSelector" style="color: black !important;">Color:</label>
                                        <select id="colorSelector" name="color" required>
                                            <option value="" disabled selected>Select a color</option>
                                            @foreach($details->colors as $color)
                                                <option value="{{$color->colorName}}">{{$color->colorName}}</option>
                                            @endforeach
                                        </select>
                                    </div>
                                </div>
                              
                              @endif
                            
                            </div>
                            
                            <div class="qty-cart mt-3">
                                <div class="quantity">
                                    <span class="minus">-</span>
                                    <input type="text" name="qty" value="1" />
                                    <span class="plus">+</span>
                                </div>
                            </div>
                            <div class="mt-md-4 mt-2 d-md-flex single_product">
                                 <input type="submit" class="btn px-4 order_now_btn order_now_btn_m animate-up-down" name="order_now" onclick="animateCart()" value="অর্ডার করুন">
                                <input type="submit" class="btn px-4 add_cart_btn mt-2 mt-md-0" name="add_cart" value="কার্টে রাখুন">
                            </div>
                        </form>
                        <div class="mt-md-2 mt-2">
                            <h4 class="font-weight-bold">
                                <a class="btn btn-success w-100 call_now_btn" href="tel:{{$contact->phone}}">
                                    কল করতে ক্লিক করুন <br>
                                    <i class="fa fa-phone-square"></i>
                                    {{$contact->phone}}
                                </a>
                            </h4>
                        </div>
                        
                        <div class="mt-md-2 mt-2">
                            <h4 class="font-weight-bold">
                                <!--<button class="btn btn-danger w-100 call_now_btn">-->
                                <!--    বিকাশ পার্সোনাল নাম্বার <br>-->
                                <!--    <i class="fa fa-phone-square"></i>-->
                                <!--    01711703666-->
                                <!--</button>-->
                            </h4>
                        </div>
                        <div class="col-12 mt-3 delivery_details">
                            <table class="table">
                                <tbody>
                                    @foreach($shippingcharge as $key=>$value)
                                    <tr>
                                        <td class="potro_font">
                                           {{$value->name}}
                                        </td>
                                        <!--<td class="potro_font ms-md-5">-->
                                        <!--    <b>৳ {{$value->amount}}</b>-->
                                        <!--</td>-->
                                    </tr>
                                    @endforeach
                                </tbody>
                            </table>
                            <div>
                                <p><b>
                                   বিঃদ্রঃ ছবি এবং বর্ণনার সাথে পণ্যর সম্পূর্ণ মিল থাকা সত্ত্বেও আপনি পণ্য গ্রহণ করতে না চাইলে কুরিয়ার চার্জ ঢাকার মধ্যে ৭০ টাকা এবং ঢাকার বাহিরে হলে ১৫০ টাকা ডেলিভারি ম্যানকে প্রদান করে পণ্য স কোন কমপ্লে রিটার্ন করবেন। পরে কোন কমপ্লেইন বা রিটার্ন গ্রহণযোগ্য নয়! 
                                </b></p>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
            <div class="col-sm-3">
                <div class="features">
                    <table>
                        <tbody>
                            <tr>
                                <td class="icon"><i class="fas fa-tags"></i></td>
                                <td class="text">অর্ডার করতে অগ্রিম ১ টাকা দিতে হবে না!</td>
                            </tr>

                            <tr>
                                <td class="icon"><i class="fas fa-clock" ></i></td>
                                <td class="text"> স্টক শেষ হওয়ার আগেই অর্ডার করুন! </td>
                            </tr>

                            <tr>
                                <td class="icon"><i class="fas fa-money-bills"></i></td>
                                <td class="text">প্রোডাক্ট হাতে পেয়ে মূল্য পরিশোধ করুন!</td>
                            </tr>
                            <tr>
                                <td class="icon"><i class="fas fa-truck"></i></td>
                                <td class="text">
                                    ৩-৪ দিনের  মধ্যে সারা বাংলাদেশ এ হোম ডেলিভারি.
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!--<div class="feature-products">-->
                <!--    <p>প্রয়োজনীয় প্রোডাক্ট</p>-->
                <!--    <div class="feature-products-wrapper">-->
                <!--        <table>-->
                <!--            <tbody>-->
                <!--                @foreach($impproducts as $key=>$value)-->
                <!--                <tr>-->
                <!--                    <td class="img">-->
                <!--                        <a href="{{route('product',$value->slug)}}">-->
                <!--                            <img width="50" height="50" src="{{asset($value->image?$value->image->image:'')}}" alt="" />-->
                <!--                        </a>-->
                <!--                    </td>-->
                <!--                    <td class="title">-->
                <!--                        <a href="{{route('product',$value->slug)}}" class="text-dark">-->
                <!--                            {{$value->name}}-->
                <!--                        </a>-->
                <!--                    </td>-->
                <!--                </tr>-->
                <!--                @endforeach-->
                <!--            </tbody>-->
                <!--        </table>-->
                <!--    </div>-->
                <!--</div>-->
            </div>
        </div>
    </div>
</section>
<div class="description">
    <div class="container">
        <div class="row">
            <div class="col-sm-12">
                <ul class="nav nav-tabs" id="myTab" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active potro_font" id="home-tab" data-bs-toggle="tab" data-bs-target="#home" type="button" role="tab">পন্যের বিবরণ</button>
                    </li>                </ul>
                <div class="tab-content">
                    <div class="tab-pane fade show active" id="home" role="tabpanel">
                        <div class="tab-description w-100">
                            {!! $details->description !!}
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<section class="related-product-section">
    <div class="container">
        <div class="row">
            <div class="related-title">
                <h5 class="potro_font">রিলেটেড প্রোডাক্ট</h5>
            </div>
        </div>
        <div class="row">
            <div class="col-sm-12">
                <div class="product-inner row">
                    @foreach($products as $key=>$value)
                    <div class="product_item col-md-2 col-6">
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
                                <a href="{{ route('product',$value->slug) }}">{{Str::limit($value->name,55)}}</a>
                            </div>
                        </div>
                        </div>
                        <div class="pro_btn">
                            <form action="{{route('cart.store')}}" method="POST">
                                @csrf
                                <input type="hidden" name="id" value="{{$value->id}}" />
                                <input type="hidden" name="qty" value="1" />
                                <button type="submit">অর্ডার করুন</button>
                            </form>
                        </div>
                    </div>                             
                    @endforeach
                </div>
            </div>
        </div>
    </div>
</section>
@endsection 

@push('script')
<script src="{{asset('public/frontEnd/js/owl.carousel.min.js')}}"></script>
<script>    
    $(document).ready(function () {
        $(".details_slider").owlCarousel({
            margin: 15,
            items: 1,
            loop: true,
            dots: false,
            nav: true,
            autoplay: false,
        });
        $(".indicator-item").on("click",function () {
             var slideIndex = $(this).data('id');
            $('.details_slider').trigger('to.owl.carousel', slideIndex);
        });
    });
</script>
<script>
    $(document).ready(function () {
        $(".thumb_slider").owlCarousel({
            margin: 15,
            items: 4,
            loop: true,
            dots: false,
            nav: true,
            autoplayTimeout: 6000,
            autoplayHoverPause: true,
        });
    });
</script>
 
<script>
    $(document).ready(function () {
        $(".related_slider").owlCarousel({
            margin: 10,
            items: 1,
            loop: true,
            dots: true,
            autoplay: true,
            autoplayTimeout: 6000,
            autoplayHoverPause: true,responsiveClass: true,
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
                    loop: false
                }
            }
        });
    });
    dataLayer.push({
        event :'Single Product', 
        ecommerce : {
          currency: 'BDT',
          value: {{$details->new_price}},
          items: {
              item_name: "{{$details->name}}",
              product_code : "{{$details->product_code}}",
            },

        }
    });
    
    $(document).on('submit','#cart-form',function(){
        dataLayer.push({
            event :'Add To Cart', 
            ecommerce : {
              currency: 'BDT',
              value: {{$details->new_price}},
              items: {
                  item_name: "{{$details->name}}",
                  product_code : "{{$details->product_code}}",
                }

            }
        });
        
    });
</script>
<script>
    $(document).ready(function () {
        $(".minus").click(function () {
            var $input = $(this).parent().find("input");
            var count = parseInt($input.val()) - 1;
            count = count < 1 ? 1 : count;
            $input.val(count);
            $input.change();
            return false;
        });
        $(".plus").click(function () {
            var $input = $(this).parent().find("input");
            if($input.val()>=10) return false;
            $input.val(parseInt($input.val()) + 1);
            $input.change();
            return false;
        });
    });
</script>
@endpush