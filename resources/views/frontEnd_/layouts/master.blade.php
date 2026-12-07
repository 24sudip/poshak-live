<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <meta name="csrf-token" content="{{ csrf_token() }}" />
        <title>@yield('title') - {{$generalsetting->name}}</title>
        <!-- App favicon -->

        <link rel="shortcut icon" href="{{asset($generalsetting->favicon)}}" />
        @stack('seo')
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/bootstrap.min.css')}}" />
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/all.min.css')}}" />
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/owl.carousel.min.css')}}" />
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/owl.theme.default.min.css')}}" />
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/mobile-menu.css')}}" />
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/select2.min.css')}}">
        <!-- toastr css -->
        <link rel="stylesheet" href="{{asset('public/backEnd/')}}/assets/css/toastr.min.css" />


        <style>
            img{
                transition: transform .5s;
            }
            img:hover{
                transform: scale(1.1);
                transition: transform .5s;
                max-width: 100%;
                max-height: 100%;
            }
        </style>

        <link rel="stylesheet" href="{{asset('public/frontEnd/css/style.css')}}" />
        <link rel="stylesheet" href="{{asset('public/frontEnd/css/responsive.css')}}" />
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

        <!-- Messenger Chat Plugin Code -->
    <!--<div id="fb-root"></div>-->

    <!-- Your Chat Plugin code -->
    <!--<div id="fb-customer-chat" class="fb-customerchat">-->
    <!--</div>-->

    <!--<script>-->
    <!--  var chatbox = document.getElementById('fb-customer-chat');-->
    <!--  chatbox.setAttribute("page_id", "109015898917463");-->
    <!--  chatbox.setAttribute("attribution", "biz_inbox");-->
    <!--</script>-->

    <!-- Your SDK code -->
    <!--<script>-->
    <!--  window.fbAsyncInit = function() {-->
    <!--    FB.init({-->
    <!--      xfbml            : true,-->
    <!--      version          : 'v18.0'-->
    <!--    });-->
    <!--  };-->

    <!--  (function(d, s, id) {-->
    <!--    var js, fjs = d.getElementsByTagName(s)[0];-->
    <!--    if (d.getElementById(id)) return;-->
    <!--    js = d.createElement(s); js.id = id;-->
    <!--    js.src = 'https://connect.facebook.net/en_US/sdk/xfbml.customerchat.js';-->
    <!--    fjs.parentNode.insertBefore(js, fjs);-->
    <!--  }(document, 'script', 'facebook-jssdk'));-->
    <!--</script>-->


  <!-- Google Tag Manager -->
<script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
})(window,document,'script','dataLayer','GTM-WG6FN73X');</script>
<!-- End Google Tag Manager -->


       <!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-0RXMQZMP3Z"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-0RXMQZMP3Z');
</script>


<!-- Google Tag Manager -->
<script>(function(w,d,s,l,i){w[l]=w[l]||[];w[l].push({'gtm.start':
new Date().getTime(),event:'gtm.js'});var f=d.getElementsByTagName(s)[0],
j=d.createElement(s),dl=l!='dataLayer'?'&l='+l:'';j.async=true;j.src=
'https://www.googletagmanager.com/gtm.js?id='+i+dl;f.parentNode.insertBefore(j,f);
})(window,document,'script','dataLayer','GTM-TBNG73XD');</script>
<!-- End Google Tag Manager -->

    </head>


    <body style="background-color: #f3f6f4;" class=>

<!-- Google Tag Manager (noscript) -->
<noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-WG6FN73X"
height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
<!-- End Google Tag Manager (noscript) -->>



<!-- Google Tag Manager (noscript) -->
<noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-TBNG73XD"
height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
<!-- End Google Tag Manager (noscript) -->


        @php $subtotal = Cart::instance('shopping')->subtotal(); @endphp
        <header>
            <div class="mobile-header mb-0 fixed-top" style="background : #43ddd3 !important;">
                <div class="mobile-logo-top mx-2">
                    <div class="mx-auto text-center">
                            <ul class="d-flex mt-3">
                                <li class="text-center  shadow-sm mx-1"><a href="https://www.facebook.com/Priyo Martbd" target="_blank"  style="color: #0866FF;" class=""><i class="fa-brands fa-facebook"></i></a></li>
                                <li class="text-center  shadow-sm mx-1"><a href="https://www.instagram.com/Priyo Martbd/" target="_blank"  style="color: #4f5bd5;" class=""><i class="fa-brands fa-instagram"></i></a></li>
                                <li class="text-center  shadow-sm mx-1"><a href="https://www.youtube.com/channel/UCyVgL2IPAi0zh-g2AdTweaA" target="_blank"  style="color: #CD201F;" class=""><i class="fa-brands fa-youtube"></i></a></li>
                            </ul>
                    </div>
                    <div class="menu-bag ms-5">
                        <p class="text-light text-center mx-auto" style="text-decoration: underline;">
                        Welcome To {{$generalsetting->name}}
                        </p>
                    </div>
                    <div class="mx-auto text-center">
                            <ul class="d-flex mt-3">
                                <li class="text-center  shadow-sm mx-1"><a href="tel:{{$contact->phone}}"><i class="fa-solid fa-phone text-light" style="font-size: 13px;"></i></a></li>
                                <li class="text-center  shadow-sm mx-1"><a href="https://m.me/" target="_blank" class=""><i class="fa-brands fa-facebook-messenger" style="color: #00B2FF"></i></a></li>
                                <li class="text-center  shadow-sm mx-1"><a href="https://wa.me/message/"><i class="fa-brands fa-whatsapp" style="color: #128C7E;"></i></a></li>
                            </ul>
                    </div>

                </div>
                <div class="mobile-logo">
                    <div class="menu-bar">
                        <a class="menu-btn">
                            <i class="fa-solid text-light fa-bars"></i>
                        </a>
                        <a class="ms-2" href="/">
                            <i class="fa-solid text-light fa-home" style="font-size: 25px;"></i>
                        </a>
                    </div>
                    <div class="menu-logo col-10 mx-auto">
                        <a href="{{route('home')}}"><img src="{{asset($generalsetting->white_logo)}}" alt="" /></a>
                    </div>
                    <!--<div class="menu-bag text-truncate">-->
                    <!--    <ul>-->
                    <!--        <li><a href="#"><i class="fa-brands fa-facebook-messenger"-->
                    <!--            style="color: #00B2FF"></i></a></li>-->
                    <!--        <li><a href="https://wa.me/message/62UCSWLSCYJAM1"><i class="fa-brands fa-whatsapp" style="color: #128C7E;"></i></a></li>-->
                    <!--        <li>-->
                    <!--            <a href="tel:{{$contact->hotline}}"><i class="fa-solid fa-phone text-light"></i></a>-->
                    <!--        </li>-->
                    <!--    </ul>-->
                    <!--</div>-->
                    <div class="menu-bar d-flex">
                        <a href="{{route('customer.checkout')}}" class=" ">
                            <p class="margin-shopping "><img src="/public/uploads/image_2023-09-27_105457643.png" width="35px"><span class="">{{Cart::instance('shopping')->count()}}</span></p>
                        </a>
                        <a class="menu-btn-top float-end">
                            <i class="fa-solid text-light fa-bars"></i>
                        </a>
                    </div>
                </div>
                <div class="main-search mobile-search">
                    <form action="{{route('search')}}">
                        <select name="category_id" class="msearch_cat">
                            <option value="">All Category</option>
                            @foreach($sidecategories as $key=>$value)
                            <option value="{{$value->id}}">{{$value->name}}</option>
                            @endforeach
                        </select>
                        <input type="text" placeholder="Find what you need..." value="" class="msearch_keyword msearch_click" name="keyword" />
                        <button><i data-feather="search"></i></button>
                    </form>
                    <div class="search_result"></div>
                </div>
            </div>
            <div class="mobile-categories" id="mobile-categories-top">
                <!--<li><a href="/"><i class="fa fa-home"></i> Home</a></li>-->
                <!--<li><a href="/page/about-us"><i class="fa fa-info"></i> About us</a></li>-->
                <!--<li><a href="{{route('contact')}}"><i class="fa fa-envelope"></i> Contact</a></li>-->
                <!--<li><a href="{{route('customer.order_track')}}"><i class="fa fa-truck"></i> Track Order </a></li>-->
                <!--<li><a href="{{route('customer.checkout')}}"><i class="fa fa-shopping-cart"></i> Checkout</a></li>-->
                <!--@if(Auth::guard('customer')->user())-->
                <!--    <li class="login-dialog"><a href="{{route('customer.account')}}"><i data-feather="user"></i> {{Auth::guard('customer')->user()->name}}</a>-->
                <!--        <div class="login-box">-->
                <!--            <ul class="login-menu">-->
                <!--                <li><a href="{{route('customer.account')}}"><i data-feather="user"></i> My Account</a></li>-->
                <!--                <li><a href="{{route('customer.orders')}}"><i data-feather="database"></i> My Order</a></li>-->
                <!--                <li><a href="{{ route('customer.logout') }}"-->
                <!--                onclick="event.preventDefault();-->
                <!--                document.getElementById('customer-logout').submit();"><i data-feather="log-out"></i> Logout</a></li>-->
                <!--            <form id="customer-logout" action="{{ route('customer.logout') }}" method="POST" style="display: none;">-->
                <!--                @csrf-->
                <!--            </form>-->
                <!--            </ul>-->
                <!--    </li>-->

                <!--@else-->
                <!--<a class="ms-1" href="{{route('customer.login')}}"><i data-feather="log-in"></i> Login</a>-->
                <!--@endif-->

                <!--<div class="main-search mobile-search">-->
                <!--    <form action="{{route('search')}}">-->
                <!--        <select name="category_id" class="msearch_cat">-->
                <!--            <option value="">All Category</option>-->
                <!--            @foreach($sidecategories as $key=>$value)-->
                <!--            <option value="{{$value->id}}">{{$value->name}}</option>-->
                <!--            @endforeach-->
                <!--        </select>-->
                <!--        <input type="text" placeholder="Find what you need..." value="" class="msearch_keyword msearch_click" name="keyword" />-->
                <!--        <button><i data-feather="search"></i></button>-->
                <!--    </form>-->
                <!--    <div class="search_result"></div>-->
                <!--</div>-->

                <ul class="mobile-nav mt-2 ">
                    <li><a href="/"><i class="fa fa-home text-center col-1"></i> Home</a></li>
                    <li><a href="/page/about-us"><i class="fa fa-info mx-auto text-center col-1 ps-1"></i> About us</a></li>
                    <li><a href="{{route('contact')}}"> <i class="fa fa-address-book text-center col-1"></i> Contact Us</a></li>
                    <li><a href="{{route('customer.order_track')}}"><i class="fa fa-truck text-center col-1"></i> Order Track</a></li>
                    <li><a href="{{route('customer.checkout')}}"><i class="fa fa-shopping-cart text-center col-1"></i> Checkout</a></li>
                    @if(Auth::guard('customer')->user())
                        <li class="login-dialog"><a href="{{route('customer.account')}}"><i data-feather="user" class="col-1 text-start"></i> {{Auth::guard('customer')->user()->name}} </a>
                            <div class="login-box">
                                <ul class="login-menu">
                                    <li><a href="{{route('customer.account')}}"><i data-feather="user" class="col-1"></i> My Account</a></li>
                                    <li><a href="{{route('customer.orders')}}"><i data-feather="database" class="col-1"></i> My Order</a></li>
                                    <li><a href="{{ route('customer.logout') }}"
                                    onclick="event.preventDefault();
                                    document.getElementById('customer-logout').submit();"><i data-feather="log-out" class="col-1"></i> Logout</a></li>
                                <form id="customer-logout" action="{{ route('customer.logout') }}" method="POST" style="display: none;">
                                    @csrf
                                </form>
                                </ul>
                        </li>

                    @else
                    <li>
                        <a href="{{route('customer.login')}}"><i data-feather="log-in" class="col-1"></i> Login</a>
                    </li>
                    @endif
                </ul>

            </div>


            <div class="mobile-categories" id="mobile-categories">
                <div class="main-search mobile-search">
                    <form action="{{route('search')}}">
                        <select name="category_id" class="msearch_cat">
                            <option value="">All Category</option>
                            @foreach($sidecategories as $key=>$value)
                            <option value="{{$value->id}}">{{$value->name}}</option>
                            @endforeach
                        </select>
                        <input type="text" placeholder="Find what you need..." value="" class="msearch_keyword msearch_click" name="keyword" />
                        <button><i data-feather="search"></i></button>
                    </form>
                    <div class="search_result"></div>
                </div>
                <div class="mobile-menu">
                    <ul class="nav nav-tabs" id="myTab" role="tablist" >
                        <li class="nav-item" role="presentation">
                            <button class="nav-link active" id="menu-tab" data-bs-toggle="tab" data-bs-target="#menu" type="button" role="tab" aria-controls="menu" aria-selected="true"><i data-feather="grid"></i> Main Menu</button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link" id="account-tab" data-bs-toggle="tab" data-bs-target="#account" type="button" role="tab" aria-controls="account" aria-selected="false"><i data-feather="user"></i> Account</button>
                        </li>
                    </ul>
                    <div class="tab-content" id="myTabContent">
                        <div class="tab-pane fade show active" id="menu" role="tabpanel" aria-labelledby="menu-tab">
                            <!--<ul class="mobile-nav">-->
                            <!--    @foreach($sidecategories as $category)-->
                            <!--    <li class="parent"><a href="{{route('category',$category->slug)}}">{{$category->name}}</a></li>-->

                            <!--    <ul class="sub-category">-->
                            <!--        @foreach ($category->childrenCategories as $childCategory)-->
                            <!--        <li>-->
                            <!--            <a href="{{route('category',$childCategory->slug)}}">{{$childCategory->name}}</a>-->
                            <!--        </li>-->
                            <!--        @endforeach-->
                            <!--    </ul>-->
                            <!--    @endforeach-->
                            <!--</ul>-->

                            <ul class="mobile-nav">

                                <li class="parent d-flex justify-content-between">
                                    <a href="/">Home</a>
                                </li>

                                @foreach($sidecategories as $category)


                                  <!--<li calss="parent"><a class="" data-bs-toggle="collapse" href="#collapseExample{{$category->id}}" role="button" aria-expanded="false" aria-controls="collapseExample">-->
                                  <!--  {{$category->name}}-->
                                  <!--</a></li>-->

                                  <li class="parent d-flex justify-content-between">
                                      <a href="{{route('category',$category->slug)}}">{{$category->name}}</a>
                                      @if($category->childrenCategories->count()>0)
                                      <a class="my-auto me-2 px-3" data-bs-toggle="collapse" href="#collapseExample{{$category->id}}" role="button" aria-expanded="false" aria-controls="collapseExample"><i class='fas fa-angle-down'></i></a>
                                      @endif
                                  </li>
                                   <div class="collapse border offset-1 border-1 me-5" id="collapseExample{{$category->id}}">
                                          @foreach ($category->childrenCategories as $childCategory)
                                            <li>
                                                <a href="{{route('category',$childCategory->slug)}}">{{$childCategory->name}}</a>
                                            </li>
                                            @endforeach
                                    </div>
                                @endforeach
                            </ul>



                            <div class="mt-4 mx-auto text-center">
                                <span class="my-2"> Follow us on
                                    <ul class="d-flex justify-content-between">
                                    @foreach($socialicons as $value)
                                        @if(strtolower($value->title) != 'messenger')
                                        <li class="text-center shadow-sm p-2 mx-2"><a href="{{$value->link}}" target="_blank" class=""><i class="{{$value->icon}}"></i></a></li>
                                        @endif
                                    @endforeach
                                    </ul>
                                </span>
                            </div>
                        </div>
                        <div class="tab-pane fade" id="account" role="tabpanel" aria-labelledby="account-tab">
                            <ul class="mobile-nav">
                                <li><a href="{{route('contact')}}">Contact Us</a></li>
                                <li>
                                    <a href="{{route('customer.login')}}"><i data-feather="user"></i> Login</a>
                                </li>
                                <li>
                                    <a href="{{route('customer.register')}}"><i data-feather="edit"></i> Register</a>
                                </li>
                                <li><a href="{{route('customer.forgot.password')}}">Forgot Password?</a></li>
                                <li><a href="{{route('customer.order_track')}}"><i class="fa fa-truck"></i> Order Track</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
            <div class="main-header fixed-top">
                <div class="header-top border-bottom border-1 border-secondary" style="background: #43ddd3 ;">
                <div class=" mx-4">
                    <div class="row justify-content-between" style="max-width: 1300px;">
                        <div class="col-sm-4">
                            <div class="header-left">
                                <!--<span><a href="tel:{{$contact->hotline}}"><i class="fa-solid fa-phone"></i> {{$contact->hotline}}</a></span>-->
                                <!--<span>|</span>-->
                                <span> Follow us on
                                    <ul>
                                    @foreach($socialicons as $value)
                                        @if(strtolower($value->title) == 'facebook' || strtolower($value->title) == 'youtube' || strtolower($value->title) == 'instagram')
                                        <li><a href="{{$value->link}}"  target="_blank"><i class="{{$value->icon}}"></i></a></li>
                                        @endif
                                    @endforeach
                                    <!--<li><a href="mailto:Priyo Martbd365@gmail.com"><i class="fa fa-envelope"></i></a></li>-->
                                    </ul>
                                </span>
                            </div>
                        </div>
                        <div class="col-sm-3 text-center">
                            <div class="header-left">
                                <span class="text-uppercase"> Welcome to {{$generalsetting->name}}
                                </span>
                            </div>
                        </div>
                        <div class="col-sm-4">
                            <div class="header-right">
                                <li><a href="/"><i class="fa fa-home"></i> Home</a></li>
                                <li><a href="/page/about-us"><i class="fa fa-info"></i> About us</a></li>
                                <li><a href="{{route('contact')}}"><i class="fa fa-envelope"></i> Contact</a></li>
                                <li><a href="{{route('customer.order_track')}}"><i class="fa fa-truck"></i> Track Order </a></li>
                                <!--<li><a href="{{route('customer.checkout')}}"><i class="fa fa-shopping-cart"></i> Checkout</a></li>-->
                                @if(Auth::guard('customer')->user())
                                    <li class="login-dialog"><a href="{{route('customer.account')}}"><i data-feather="user"></i> {{ Illuminate\Support\Str::limit(Auth::guard('customer')->user()->name, 6) }}</a>
                                        <div class="login-box">
                                            <ul class="login-menu">
                                                <li><a href="{{route('customer.account')}}"><i data-feather="user"></i> My Account</a></li>
                                                <li><a href="{{route('customer.orders')}}"><i data-feather="database"></i> My Order</a></li>
                                                <li><a href="{{ route('customer.logout') }}"
                                                onclick="event.preventDefault();
                                                document.getElementById('customer-logout').submit();"><i data-feather="log-out"></i> Logout</a></li>
                                            <form id="customer-logout" action="{{ route('customer.logout') }}" method="POST" style="display: none;">
                                                @csrf
                                            </form>
                                            </ul>
                                    </li>

                                @else
                                <a class="ms-1" href="{{route('customer.login')}}"><i data-feather="log-in"></i> Login</a>
                                @endif
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- header to end -->
                <div class="logo-area bg-white">
                    <div class=" mx-4">
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="logo-header">
                                    <div class="main-logo">
                                        <a href="{{route('home')}}"><img src="{{asset($generalsetting->white_logo)}}" alt="" /></a>
                                    </div>
                                    <div class="main-search">
                                        <form action="{{route('search')}}">
                                            <select name="category_id" class="search_cat">
                                                <option value="">All Category</option>
                                                @foreach($sidecategories as $key=>$value)
                                                <option value="{{$value->id}}">{{$value->name}}</option>
                                                @endforeach
                                            </select>
                                            <input type="text" placeholder="Find what you need..." value="" class="search_keyword search_click" name="keyword" />
                                            <button><i data-feather="search"></i></button>
                                        </form>
                                        <div class="search_result"></div>
                                    </div>
                                    <div class="header-list-items">

                                        <ul>
                                            <li><a href="https://m.me/" target="_blank"><i class="fa-brands fa-facebook-messenger"
                                                style="color: #00B2FF"></i></a></li>
                                            <li><a href="https://wa.me/message/"><i class="fa-brands fa-whatsapp" style="color: #128C7E;"></i></a></li>
                                            <li class="for_order">
                                                <a href="tel:{{$contact->phone}}" target="_blank">
                                                    <p class=" "><i class="fa-solid fa-phone"></i> {{$contact->phone}}</p>
                                                </a>
                                            </li>
                                            <li class="cart-dialog" id="cart-qty">
                                                <a href="{{route('customer.checkout')}}" target="_blank" class=" ">
                                                    <p class="margin-shopping  "><img src="/public/uploads/379654352_619215957089952_9174952107625600465_n.png" width="40px"><span>{{Cart::instance('shopping')->count()}}</span></p>
                                                    ৳{{$subtotal}}
                                                </a>
                                                <div class="cshort-summary">
                                                    <ul>
                                                        @foreach(Cart::instance('shopping')->content() as $key=>$value)
                                                        <li>
                                                            <a href=""><img src="{{asset($value->options->image)}}" alt="" /></a>
                                                        </li>
                                                        <li><a href="">{{$value->name}}</a></li>
                                                        <li>Qty: {{$value->qty}}</li>
                                                        <li>
                                                            <p>৳{{$value->price}}</p>
                                                            <button class="remove-cart cart_remove" data-id="{{$value->rowId}}"><i data-feather="x"></i></button>
                                                        </li>
                                                        @endforeach
                                                    </ul>
                                                    <p><strong>SubTotal : ৳{{$subtotal}}</strong></p>
                                                    <a href="{{route('customer.checkout')}}" class="go_cart">Checkout</a>
                                                </div>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- logo area end -->
                <div class="menu-area">
                    <div class="mx-4">
                        <div class="row">
                            <div class="col-sm-12">
                                <div class="categories {{request()->is('/')?'active':''}}">
                                    <ul class="side-category">
                                        <li>
                                            <a href="/all-products" class="text-uppercase">
                                                All Products
                                            </a>
                                        </li>
                                        @foreach($menucategories as $scategory)
                                        <li>
                                            <a href="{{route('category',$scategory->slug)}}" class="text-uppercase">
                                                {{$scategory->name}}
                                                @if($scategory->childrenCategories->count() > 0)
                                                <i class="fa-solid fa-caret-down"></i>
                                                @endif
                                            </a>
                                            <ul class="sub-category">
                                                @foreach ($scategory->childrenCategories as $childCategory)
                                                <li>
                                                    <a href="{{route('category',$childCategory->slug)}}">{{$childCategory->name}}</a>
                                                </li>
                                                @endforeach
                                            </ul>
                                        </li>
                                        @endforeach
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- main-header end -->
        </header>
        <!-- header end -->
        @yield('content')
        <!-- content end -->
        <footer>
            <div class="footer-top d-none d-md-block">
                <div class="">
                    <div class="d-flex justify-content-between">
                        <div class="col-sm-4 mb-3 mb-sm-0">
                            <div class="footer-about mx-auto">
                                <a href="{{route('home')}}">
                                    <img src="{{asset($generalsetting->dark_logo)}}" alt="" />
                                </a>
                                <p>{{$contact->address}}</p>
                                <a href="tel:{{$contact->phone}}" class="footer-hotlint">{{$contact->phone}}</a>
                                    <!--<ul class="d-flex gap-4 justify-content-center">-->
                                    <!--@foreach($socialicons as $value)-->
                                    <!--    <a href="{{$value->link}}" class="footer-hotlint"><i class="{{$value->icon}}"></i></a>-->
                                    <!--@endforeach-->
                                    <!--</ul>-->
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-2 mb-3 mb-sm-0">
                            <div class="footer-menu">
                                <ul>
                                    <li class="title"><a>Get to know Us</a></li>
                                    <li><a href="{{route('contact')}}">Contact Us</a></li>
                                    @foreach($pages as $page)
                                    <li><a href="{{route('page',['slug'=>$page->slug])}}">{{$page->name}}</a></li>
                                    @endforeach
                                </ul>
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-2 mb-3 mb-sm-0 d-none d-md-block">
                            <div class="footer-menu">
                                <ul>
                                    <li class="title"><a>my account</a></li>
                                    <li><a href="{{route('customer.account')}}">My Account</a></li>
                                    <li><a href="{{route('customer.orders')}}">My Order</a></li>
                                    <li><a href="{{route('customer.forgot.password')}}">Forgot Password</a></li>
                                </ul>
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-2 mb-3 mb-sm-0 d-none d-md-block">
                            <div class="footer-menu">
                                <ul>
                                    <li class="title"><a>customer services</a></li>
                                    <li><a href="{{route('customer.checkout')}}">My Cart</a></li>
                                    <li><a href="{{route('customer.checkout')}}">Checkout</a></li>
                                    <li><a href="{{route('customer.login')}}">Login</a></li>
                                    <li><a href="{{route('customer.register')}}">Register</a></li>
                                </ul>
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-2 mb-3 mb-sm-0">
                            <div class="footer-menu">
                                <ul>
                                    <li class="title"><a>accepted payment</a></li>
                                    <li><img src="{{asset('public/frontEnd/images/payment.png')}}" /></li>
                                    <li class="mt-3 d-none d-md-block">
                                        <span class="title"> Follow us
                                            <ul class="d-flex gap-4">
                                            @foreach($socialicons as $value)
                                                @if($value->title == 'mail')
                                                <a href="mailto:{{$value->link}}"  target="_blank"><i class="{{$value->icon}}"></i></a>
                                                @else
                                                <a href="{{$value->link}}"  target="_blank"><i class="{{$value->icon}}"></i></a>
                                                @endif
                                            @endforeach
                                            </ul>
                                        </span>
                                    </li>
                                </ul>
                            </div>
                        </div>
                        <!-- col end -->
                    </div>
                </div>
            </div>
            <div class="footer-top d-md-none">
                <div class="d-flex justify-content-between">
                    <div class="col-4 text-center">
                        <a href="{{route('contact')}}" class="text-light">Know Us Better</a>
                    </div>
                    <div class="col-4 text-center">
                        <a href="https://Priyomartbd.com/page/terms-condition" class="text-light">Delivery Policy</a>
                    </div>
                    <div class="col-4 text-center">
                        <a href="https://Priyomartbd.com/page/refund-return-policy" class="text-light">Return Policy</a>
                    </div>
                </div>
                <div class="mt-4 mx-auto text-center">
                    <span class="my-1">
                        <ul class="d-flex justify-content-center">
                        @foreach($socialicons as $value)
                            @if(strtolower($value->title) != 'messenger')
                            <li class="text-center shadow-sm p-2 mx-2 my-1 col-1 rounded" style="background-color: {{$value->color}}"><a href="{{$value->link}}" target="_blank"><i class="{{$value->icon}} fs-6 text-light"></i></a></li>
                            @endif
                        @endforeach
                        </ul>
                    </span>
                </div>
            </div>
            <div class="footer-bottom">
                <div class=" mx-4">
                    <div class="row">
                        <div class="">
                            <div class="copyright">
                                <p>Copyright © {{ date('Y') }} {{$generalsetting->name}}. All rights reserved. <br>
                                <a href="https://www.quicktech-ltd.com/" target="_blank" style="color:red">Developed By Quicktech IT</a></p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </footer>
        <!--<div class="footer_nav">-->
        <!--    <ul>-->
        <!--        <li>-->
        <!--            <a href="{{route('home')}}">-->
        <!--                <span><i class="fa-solid fa-home"></i></span> <span>Home</span>-->
        <!--            </a>-->
        <!--        </li>-->
        <!--        @if(Auth::guard('customer')->user())-->
        <!--        <li>-->
        <!--            <a href="{{route('customer.account')}}">-->
        <!--                <span><i class="fa-regular fa-user"></i></span> <span>Account</span>-->
        <!--            </a>-->
        <!--        </li>-->
        <!--        @else-->
        <!--        <li>-->
        <!--            <a href="{{route('customer.login')}}">-->
        <!--                <span><i class="fa-regular fa-user"></i></span> <span>Account</span>-->
        <!--            </a>-->
        <!--        </li>-->
        <!--        @endif-->
        <!--        <li>-->
        <!--            <a href="{{route('customer.checkout')}}">-->
        <!--                <span><i class="fa-solid fa-bag-shopping"></i></span>-->
        <!--                <span id="mobilecart-qty">Cart ({{Cart::instance('shopping')->count()}})</span>-->
        <!--            </a>-->
        <!--        </li>-->
        <!--    </ul>-->
        <!--</div>-->

        <div id="custom-modal"></div>
        <div id="page-overlay"></div>
        <div id="loading"><div class="custom-loader"></div></div>

        <script src="{{asset('public/frontEnd/js/jquery-3.6.3.min.js')}}"></script>
        <script src="{{asset('public/frontEnd/js/bootstrap.min.js')}}"></script>
        <script src="{{asset('public/frontEnd/js/owl.carousel.min.js')}}"></script>
        <script src="{{asset('public/frontEnd/js/mobile-menu.js')}}"></script>
        <script src="{{asset('public/frontEnd/js/mobile-menu-init.js')}}"></script>
        <!--<script src="{{asset('public/frontEnd/js/sticky.js')}}"></script>-->
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css" />
        <script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

        <!-- feather icon -->
        <script src="https://cdnjs.cloudflare.com/ajax/libs/feather-icons/4.29.0/feather.min.js"></script>
        <script>
            feather.replace();
        </script>
        <script src="{{asset('public/backEnd/')}}/assets/js/toastr.min.js"></script>
        {!! Toastr::message() !!}
        @stack('script')



        <!-- cart js start -->
        <script>
            $(".cart_store").on("click", function () {
                var id = $(this).data("id");
                var qty = $(this).parent().find("input").val();
                $("#loading").show();
                if (id) {
                    $.ajax({
                        type: "GET",
                        data: { id: id, qty: qty ? qty : 1 },
                        url: "{{route('cart.store')}}",
                        success: function (data) {
                            if (data) {
                                console.log("success");
                                $("#custom-modal").html(data);
                                $("#custom-modal").show();
                                $("#page-overlay").show();
                                $("#loading").hide();
                                return cart_count() + mobile_cart();
                            }
                        },
                    });
                }
            });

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
                var qty = $(this).parent().find("input").val();
                if(qty>=10){
                    return false;
                }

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
                var qty = $(this).parent().find("input").val();
                if(qty<=1){
                    return false;
                }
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

            function cart_count() {
                $.ajax({
                    type: "GET",
                    url: "{{route('cart.count')}}",
                    success: function (data) {
                        if (data) {
                            $("#cart-qty").html(data);
                        } else {
                            $("#cart-qty").empty();
                        }
                    },
                });
            }
            function mobile_cart() {
                $.ajax({
                    type: "GET",
                    url: "{{route('mobile.cart.count')}}",
                    success: function (data) {
                        if (data) {
                            $("#mobilecart-qty").html(data);
                        } else {
                            $("#mobilecart-qty").empty();
                        }
                    },
                });
            }
            function cart_summary() {
                $.ajax({
                    type: "GET",
                    url: "{{route('shipping.charge')}}",
                    dataType: "html",
                    success: function (response) {
                        $(".cart-summary").html(response);
                    },
                });
            }
        </script>
        <!-- cart js end -->
        <script>
            $(".search_click").on("keyup change", function () {
                var keyword = $(".search_keyword").val();
                var category = $(".search_cat").val();
                $.ajax({
                    type: "GET",
                    data: {category:category,keyword: keyword },
                    url: "{{route('livesearch')}}",
                    success: function (products) {
                        if (products) {
                            $("#loading").hide();
                            $(".search_result").html(products);
                        } else {
                            $(".search_result").empty();
                        }
                    },
                });
            });
            $(".msearch_click").on("keyup change", function () {
                var keyword = $(".msearch_keyword").val();
                var category = $(".msearch_cat").val();
                $.ajax({
                    type: "GET",
                    data: {category:category,keyword: keyword },
                    url: "{{route('livesearch')}}",
                    success: function (products) {
                        if (products) {
                            $("#loading").hide();
                            $(".search_result").html(products);
                        } else {
                            $(".search_result").empty();
                        }
                    },
                });
            });
        </script>
        <!-- search js start -->
        <script>
            $(".menu-btn").on("click", function () {
                $("#page-overlay").show();
                $("#mobile-categories").addClass("active");
            });
        </script>
        <script>
            $(".menu-btn-top").on("click", function () {
                $("#page-overlay").show();
                $("#mobile-categories-top").addClass("active");
            });
        </script>
        <script>
            $("#page-overlay").on("click", function () {
                $("#page-overlay").hide();
                $(".mobile-categories").removeClass("active");
            });
        </script>
        <script>
             <script>
                $('.district').on('change',function(){
                var id = $(this).val();
                    $.ajax({
                       type:"GET",
                       data:{'id':id},
                       url:"{{route('districts')}}",
                       success:function(res){
                        if(res){
                            $(".area").empty();
                            $(".area").append('<option value="">Select..</option>');
                            $.each(res,function(key,value){
                                $(".area").append('<option value="'+key+'" >'+value+'</option>');
                            });

                        }else{
                           $(".area").empty();
                        }
                       }
                    });
               });
            </script>
        </script>





    </body>
</html>
