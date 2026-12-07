@php
    $subtotal = Cart::instance('shopping')->subtotal();
    $subtotal=str_replace(',','',$subtotal);
    $subtotal=str_replace('.00', '',$subtotal);
    $shipping = Session::get('shipping')?Session::get('shipping'):0;
    $discount = Session::get('discount')?Session::get('discount'):0;
@endphp

<button class="item-sidebar" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight" aria-controls="offcanvasRight">
  <div class="quikctech-side-itemm">
    <i class="fa-solid fa-bag-shopping"></i>
    <p>{{ Cart::instance('shopping')->count() }} ITEMS</p>
  </div>
  <p class="quicktech-side-price">৳ {{ Cart::instance('shopping')->subtotal() }}</p>
</button>

<div class="offcanvas offcanvas-end" tabindex="-1" id="offcanvasRight" aria-labelledby="offcanvasRightLabel">
  <div class="offcanvas-header">
    <button type="button" class="btn-close quicktech-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    <h5 id="offcanvasRightLabel">CART</h5>
    <h1></h1>
  </div>
  <div class="offcanvas-body" id="cart-qty">
    <div class="container">
      <div style="padding-bottom: 100px" class="row gap" >
        @forelse(Cart::instance('shopping')->content() as $key => $value)
        <div class="col-lg-12">
          <div class="quicktech-sidebar-cart-content d-flex gap-3">
            <div class="quikctech-sidecart-img">
              <img src="{{ asset($value->options->image) }}" alt="" />
            </div>
            <div class="quikctech-sidebar-cart-details d-flex justify-content-between">
              <div class="pp">
                <p> {{$value->name}} <br />
                  <span> ৳ {{$value->price}} </span>
                </p>
                @if(count($value->options->attributes) > 0)
                <p>
                    @forelse($value->options->attributes as $data)
                    <span class="text-bold">Variant: {{ $data['variant_name'] }}, Attribute: {{ $data['attribute_name'] }}, Price: ৳ {{ $data['attribute_price'] }} </span>
                    <br>
                    @empty
                    @endforelse
                </p>
                @endif
                <div class="quicktech-quantiti-work d-flex align-items-center gap-2">
                  <div id="decrease" class="quicktech-quantity-buttonn cart_decrement"  data-id="{{$value->rowId}}" onclick="alert();"> - </div>
                  {{-- <div id="value" class="value">{{$value->qty}}</div> --}}
                  <input id="value-{{$value->rowId}}" class="value" style="width:15%;" value="{{$value->qty}}" readonly />
                  <div id="increase" class="quicktech-quantity-buttonn cart_increment" data-id="{{$value->rowId}}"> + </div>
                </div>

                {{-- <div class="quicktech-quantiti-work d-flex align-items-center gap-2">
                    <div class="quicktech-quantity-buttonn decrease cart_decrement" data-id="{{$value->rowId}}"> - </div>
                    <input class="value" style="width:15%;" value="{{$value->qty}}" readonly />
                    <div class="quicktech-quantity-buttonn increase cart_increment" data-id="{{$value->rowId}}"> + </div>
                </div> --}}

                {{-- <div class="quicktech-quantity-work d-flex align-items-center gap-3">
                    <div class="quicktech-quantity-button decrease" onclick="decrease(this);">-</div>
                    <div class="value">1</div>
                    <div class="quicktech-quantity-button increase" onclick="increase(this);">+</div>
                </div> --}}

              </div>
              <div class="s-b">
                <button class="cart_remove" data-id="{{$value->rowId}}">
                  <i class="fa-solid fa-trash"></i>
                </button>
              </div>

            </div>
          </div>
          <div class="quicktech-side-cart-price text-end mt-1">
            <p>৳ {{$value->qty * $value->price}}</p>
          </div>
        </div>
        @empty
        @endforelse
      </div>
    </div>
    <div class="side-cart-footer d-flex">
      <p> cart total <br />
        <span> ৳ 499 </span>
      </p>
      <a href="checkout.html">Proceed <i class="fa-solid fa-chevron-right"></i>
      </a>
    </div>
  </div>
</div>

{{-- <script src="{{asset('public/frontEnd/js/jquery-3.6.3.min.js')}}"></script>
<!-- cart js start -->
<script>
    $('.cart_store').on('click',function(){
    var id = $(this).data('id');
    var qty = $(this).parent().find('input').val();
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id,'qty':qty?qty:1},
           url:"{{route('cart.store')}}",
           success:function(data){
            if(data){
                console.log('success');
                $("#custom-modal").html(data);
                $("#custom-modal").show();
                $("#page-overlay").show();
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }
   });

    $('.cart_remove').on('click',function(){
    var id = $(this).data('id');
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id},
           url:"{{route('cart.remove')}}",
           success:function(data){
            if(data){
                $(".cartlist").html(data);
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }
   });

    $('.cart_increment').on('click',function(){
    var id = $(this).data('id');
    var qty = $(this).parent().find("input").val();
    if(qty>=10){
        return false;
    }
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id},
           url:"{{route('cart.increment')}}",
           success:function(data){
            if(data){
                $(".cartlist").html(data);
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }
   });

    $('.cart_decrement').on('click',function(){
    var id = $(this).data('id');
    var qty = $(this).parent().find("input").val();
    if(qty<=1){
        return false;
    }
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id},
           url:"{{route('cart.decrement')}}",
           success:function(data){
            if(data){
                $(".cartlist").html(data);
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }
   });

    function cart_count(){
        $.ajax({
           type:"GET",
           url:"{{route('cart.count')}}",
           success:function(data){
            if(data){
                $("#cart-qty").html(data);
            }else{
               $("#cart-qty").empty();
            }
           }
        });
   };
</script>
<!-- cart js end --> --}}
