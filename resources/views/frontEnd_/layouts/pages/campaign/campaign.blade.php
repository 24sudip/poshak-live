<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>{{ $generalsetting->name }}</title>
        <link rel="shortcut icon" href="{{asset($generalsetting->favicon)}}" type="image/x-icon" />
        <!-- fot awesome -->
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/all.css" />
        <!-- core css -->
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/bootstrap.min.css" />
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/animate.css" />
        <!-- owl carousel -->
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/owl.theme.default.css" />
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/owl.carousel.min.css" />
        <!-- owl carousel -->
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/select2.min.css" />
        <!-- common css -->
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/style.css" />
        <link rel="stylesheet" href="{{ asset('public/frontEnd/campaign/css') }}/responsive.css" />
        
        <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/4.5.0/css/font-awesome.min.css">
        @foreach($pixels as $pixel)
        <!-- Facebook Pixel Code -->
        <script>
          !function(f,b,e,v,n,t,s)
          {if(f.fbq)return;n=f.fbq=function(){n.callMethod?
          n.callMethod.apply(n,arguments):n.queue.push(arguments)};
          if(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version='2.0';
          n.queue=[];t=b.createElement(e);t.async=!0;
          t.src=v;s=b.getElementsByTagName(e)[0];
          s.parentNode.insertBefore(t,s)}(window, document,'script',
          'https://connect.facebook.net/en_US/fbevents.js');
          fbq('init', '{{{$pixel->code}}}');
          fbq('track', 'PageView');
        </script>
        <noscript>
          <img height="1" width="1" style="display:none" 
               src="https://www.facebook.com/tr?id={{{$pixel->code}}}&ev=PageView&noscript=1"/>
        </noscript>
        <!-- End Facebook Pixel Code -->
        @endforeach
    </head>

    <body>
         @php
            $subtotal = Cart::instance('shopping')->subtotal();
            $subtotal=str_replace(',','',$subtotal);
            $subtotal=str_replace('.00', '',$subtotal);
            $shipping = Session::get('shipping')?Session::get('shipping'):0;
        @endphp
        
        <style>
            iframe {
                width: 100%;
                height: 400px;
            }
            @media (max-width: 500px) {
                iframe {
                    max-width: 100%;
                    height: 250px;
                }
            }
            
            .float{
            	position:fixed;
            	width:60px;
            	height:60px;
            	bottom:40px;
            	right:40px;
            	background-color:#25d366;
            	color:#FFF;
            	border-radius:50px;
            	text-align:center;
              font-size:30px;
            	box-shadow: 2px 2px 3px #999;
              z-index:100;
            }
            
            .my-float{
            	margin-top:16px;
            }
        </style>
        
        <div class="d-flex justify-content-center">
            <div class="col-sm-1">
                <a href="#"><img src="{{asset($generalsetting->white_logo)}}" style="width: 150px;" alt="" /></a>
            </div>
        </div>
        
        <h2 class="campaign_title text-center mb-3" style="color: #ffffff; background-color: rgba(175,34,105,255);">{{$campaign_data->name}}</h2>
        
        
        <div class="container">
            
            <div class="d-flex justify-content-center">
                <div class="col-sm-8">
                    <div class="cam_short_description p-2 rounded" style="background-color: #ffffff;">{!! $campaign_data->short_description !!}</div>
                </div>
            </div>
            
            
            
            
            
            @if($campaign_data->video)
            <div class="row mt-4 justify-content-center rounded">
                <div class="col-sm-10 rounded">
                    {!! $campaign_data->video !!}
                    
                    <div class="text-center">
                        <h3 class="p-2" style="background-color: #BF2EDB; color: #fff;">বিস্তারিত জানতে ভিডিওটি দেখুন </h3>
                    </div>
                </div>
            </div>
            @endif
            
            <div class="row justify-content-center">
                <div class="col-sm-4 my-2">
                    <a href="#order_form" class="cam_order_now col-12 rounded" id="cam_order_now">অর্ডার করতে ক্লিক করুন</a>
                </div>
            </div>
            
            <div class="rounded p-5" style="background-color: #6B168E;">
                <div class="col-sm-12">
                    <div class="bg-danger rounded text-center text-white p-5">
                        <h3>{{$product->name}}</h3>
                    </div>
                    <div class="bg-white rounded text-center p-5 mt-3">
                        <del style="color: #666;"><h3 class="border-bottom border-stripe pb-4">আগের দাম {{$product->old_price}}/=</h3></del>
                        <h3 class="pt-4">বর্তমান দাম {{$product->new_price}}/=</h3>
                    </div>
                </div>
            </div>
            
            <div class="row description mt-4" style="border-radius: 10px 10px 10px 10px;box-shadow: 0px 0px 10px 0px rgba(0,0,0,0.5);">
                <div class="col-md-6 col-12">
                    <div class="mt-2">{!! $campaign_data->description !!}</div>
                </div>
                
                <div class="col-md-6 col-12">
                    <div class="mt-2">{!! $campaign_data->second_description !!}</div>
                </div>
                <div class="row justify-content-center">
                    <div class="col-sm-4 my-4">
                        <a href="#order_form" class="cam_order_now col-12 rounded" id="cam_order_now">অর্ডার করতে ক্লিক করুন</a>
                    </div>
                </div>
            </div>
            
            
            
            <div class=" mt-3">
                <div class="campain_review_section mx-auto rounded" style="border: #6B168E solid 6px;">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="p-2 text-white rounded col-sm-12 text-center mb-3" style="background-color: #6B168E;">
                                <h3>{{$product->name}}</h3>
                            </div>
                            <div class="review_slider owl-carousel">
                                @foreach($product->images as $key=>$value)
                                <div class="review_item">
                                    <img src="{{asset($value->image)}}" alt="">
                                </div>
                                @endforeach
                            </div>
                        </div>
                       
                 
                       
                        <div class="row justify-content-center">
                            <div class="col-sm-4 mt-3">
                                <a href="#order_form" class="cam_order_now col-12 rounded" id="cam_order_now">অর্ডার করতে ক্লিক করুন</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            
            
            <div class="row description my-2" style="border-radius: 10px 10px 10px 10px;border: #6B168E solid 6px;">
                <div class="col-md-6 col-12">
                    <div class="my-2">{!! $campaign_data->desc !!}</div>
                </div>
                <div class="col-md-6 col-12">
                    <img src="{{ asset($campaign_data->image_one) }}" class="img-fluid" alt="" />
                </div>
            </div>
            
            
            
            <div class="campain_review_section mx-auto shadow-sm rounded">
                <div class="row">
                    <div class="col-sm-12">
                        <h2 class="review_title"> আমাদের সম্মানিত কাস্টমার দের কিছু গুরুত্ত্বপূর্ণ মতামত !</h2>
                        <div class="review_slider owl-carousel">
                            @foreach($campaign_data->images as $key=>$value)
                            <div class="review_item">
                                <img src="{{asset($value->image)}}" alt="">
                            </div>
                            @endforeach
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="row justify-content-center">
                <div class="col-sm-4 my-4">
                    <a href="#order_form" class="cam_order_now col-12 rounded" id="cam_order_now">অর্ডার করতে ক্লিক করুন</a>
                </div>
            </div>
            
            
            <div class="row order_by">
            <div class="col-sm-5 cus-order-2">
                <div class="checkout-shipping" id="order_form">
                    <form action="{{route('customer.ordersave')}}" method="POST" data-parsley-validate="">
                    @csrf
                    <div class="card">
                        <div class="card-header text-center">
                            <h6 class="potro_font">
                                অর্ডারটি কনফার্ম করতে আপনার নাম, ঠিকানা, মোবাইল নাম্বার লিখে  <span style="color: red">অর্ডার কনফার্ম করুন</span>  বাটনে ক্লিক করুন  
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
                                        <input type="note" id="note" class="form-control @error('note') is-invalid @enderror" placeholder="কালার, সাইজ,, অর্ডার অথবা ডেলিভারি সম্পর্কে " name="note" value="{{old('note')}}" >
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
                                        <!--<select type="area" id="area" class="form-control @error('area') is-invalid @enderror" name="area"   required>-->
                                        <!--    @foreach($shippingcharge as $key=>$value)-->
                                        <!--    <option value="{{$value->id}}">{{$value->name}}</option>-->
                                        <!--    @endforeach-->
                                        <!--</select>-->
                                          @foreach($shippingcharge as $key=>$value)
                                           <div class="form-check">
                                              <input class="form-check-input area" type="radio" name="area" value="{{$value->id}}" id="id{{$value->id}}">
                                              <label class="form-check-label" for="id{{$value->id}}" style="color: #000000 !important; font-family: AdorshoLipi !important">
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
                                
                                      <div class="col-sm-12" style="margin-bottom: 20px;>
                            <h4 class="font-weight-bold">
                                <button class="btn btn-danger w-100 call_now_btn" disabled>
                                    বিকাশ পার্সোনাল নাম্বার <br>
                                    <i class="fa fa-phone-square"></i>
                                    01716737436
                                </button>
                            </h4>
                        </div> <br>
                                <!-- col-end -->
                                <div class="col-sm-12">
                                    <div class="form-group">
                                        <button class="order_place" type="submit">অর্ডার কনফার্ম করুন </button>
                                        <div class="text-center text-sm mt-3">
                                            <h6 style="font-size: 13px;"><b>
                                                বিঃদ্রঃ ১০০ % শিউর না হয়ে অহেতুক অর্ডার করবেন না, দয়া করে!!
                                            </b></h6>
                                        </div>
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
                <div class="cart_details">
                    <div class="card">
                        <div class="card-header">
                            <h5 class="potro_font">অর্ডার ইনফরমেশন</h5>
                        </div>
                        <div class="card-body cartlist  table-responsive">
                            <table class="cart_table table table-bordered table-striped text-center mb-0">
                                <thead>
                                    <tr>
                                        <th style="width: 10%;"></th>
                                        <th style="width: 20%;">Product</th>
                                        <th style="width: 20%;">Price</th>
                                        <th style="width: 20%;">Qty</th>
                                        <th style="width: 20%;">Total</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    @foreach(Cart::instance('shopping')->content() as $value)
                                    <tr>
                                        <td>
                                            <a href="{{route('product',$value->options->slug)}}"><i class="fas fa-trash text-danger"></i></a>
                                        </td>
                                        <td class="text-left">
                                             <a style="font-size: 14px;" href="{{route('product',$value->options->slug)}}"><img src="{{asset($value->options->image)}}" height="30" width="30"> {{Str::limit($value->name,20)}}</a>
                                        </td>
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
        
        <a href="https://wa.me/88001716737436?text=" class="float" target="_blank">
            <i class="fab fa-whatsapp my-float"></i>
        </a>
        </div>
        <script src="{{ asset('public/frontEnd/campaign/js') }}/jquery-2.1.4.min.js"></script>
        <script src="{{ asset('public/frontEnd/campaign/js') }}/all.js"></script>
        <script src="{{ asset('public/frontEnd/campaign/js') }}/bootstrap.min.js"></script>
        <script src="{{ asset('public/frontEnd/campaign/js') }}/owl.carousel.min.js"></script>
        <script src="{{ asset('public/frontEnd/campaign/js') }}/select2.min.js"></script>
        <script src="{{ asset('public/frontEnd/campaign/js') }}/script.js"></script>
        <!-- bootstrap js -->
        <script>
            $(document).ready(function () {
                $(".owl-carousel").owlCarousel({
                    margin: 15,
                    loop: true,
                    dots: false,
                    autoplay: true,
                    autoplayTimeout: 6000,
                    autoplayHoverPause: true,
                    items: 1,
                    });
                $('.owl-nav').remove();
            });
        </script>
        <script>
            $(document).ready(function() {
                $('.select2').select2();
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
           <script>
            $(".cart_remove").on("click", function () {
                var id = $(this).data("id");
                $("#loading").show();
                if (id) {
                    $.ajax({
                        type: "GET",
                        data: { id: id },
                        url: "{{route('cart.remove')}}",
                        success: function (data) {
                            if (data) {
                                $(".cartlist").html(data);
                                $("#loading").hide();
                                return cart_count() + mobile_cart() + cart_summary();
                            }
                        },
                    });
                }
            });
            $(".cart_increment").on("click", function () {
                var id = $(this).data("id");
                $("#loading").show();
                if (id) {
                    $.ajax({
                        type: "GET",
                        data: { id: id },
                        url: "{{route('cart.increment')}}",
                        success: function (data) {
                            if (data) {
                                $(".cartlist").html(data);
                                $("#loading").hide();
                                return cart_count() + mobile_cart();
                            }
                        },
                    });
                }
            });

            $(".cart_decrement").on("click", function () {
                var id = $(this).data("id");
                $("#loading").show();
                if (id) {
                    $.ajax({
                        type: "GET",
                        data: { id: id },
                        url: "{{route('cart.decrement')}}",
                        success: function (data) {
                            if (data) {
                                $(".cartlist").html(data);
                                $("#loading").hide();
                                return cart_count() + mobile_cart();
                            }
                        },
                    });
                }
            });

        </script>
        <script>
            $('.review_slider').owlCarousel({   
                dots: true,
                arrow: true,
                autoplay: true,
                loop: true,
                margin: 10,
                smartSpeed: 1000,
                mouseDrag: true,
                touchDrag: true,
                items: 1,
                responsiveClass: true,
                responsive: {
                    300: {
                        items: 1,
                    },
                    480: {
                        items: 2,
                    },
                    768: {
                        items: 3,
                    },
                    1170: {
                        items: 3,
                    },
                }
            });
        </script>
    </body>
</html>
