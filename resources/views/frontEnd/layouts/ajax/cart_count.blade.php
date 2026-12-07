@php
    $subtotal = Cart::instance('shopping')->subtotal();
    $subtotal=str_replace(',','',$subtotal);
    $subtotal=str_replace('.00', '',$subtotal);
    view()->share('subtotal',$subtotal);
@endphp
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
                @forelse($value->options->attributes as $result)
                <span class="text-bold">Variant: {{ $result['variant_name'] }}, Attribute: {{ $result['attribute_name'] }}, Price: ৳ {{ $result['attribute_price'] }} </span>
                <br>
                @empty
                @endforelse
            </p>
            @endif
            {{-- <div class="quicktech-quantiti-work d-flex align-items-center gap-2">
              <div id="decrease" class="quicktech-quantity-buttonn decrease cart_decrement" data-id="{{$value->rowId}}"> - </div>
              <div id="value" class="value">{{$value->qty}}</div>
              <input id="value" class="value" style="width:15%;" value="{{$value->qty}}" readonly />
              <div id="increase" class="quicktech-quantity-buttonn increase cart_increment" data-id="{{$value->rowId}}"> + </div>
            </div> --}}

            <div class="quicktech-quantiti-work d-flex align-items-center gap-2">
                <div class="quicktech-quantity-buttonn decrease cart_decrement" data-id="{{$value->rowId}}" onclick="alert(1);"> - </div>
                <input class="value" style="width:15%;" value="{{$value->qty}}" readonly />
                <div class="quicktech-quantity-buttonn increase cart_increment" data-id="{{$value->rowId}}"> + </div>
            </div>

            {{-- <div class="quicktech-quantity-work d-flex align-items-center gap-3">
                <div class="quicktech-quantity-button decrease" onclick="decrease(this);">-</div>
                <div class="value">1</div>
                <div class="quicktech-quantity-button increase" onclick="increase(this);">+</div>
            </div> --}}

          </div>
          <div class="s-b">
            <button>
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
    <span> ৳ 777 </span>
  </p>
  <a href="checkout.html">Proceed <i class="fa-solid fa-chevron-right"></i>
  </a>
</div>

{{-- <script src="https://cdnjs.cloudflare.com/ajax/libs/feather-icons/4.29.0/feather.min.js"></script> --}}
{{-- <script>
  feather.replace()
</script> --}}
<!-- cart js start -->
    {{-- <script>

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
                $("#cartlist").html(data);
                $("#loading").hide();
                return cart_count()+cart_summary();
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
      function cart_summary(){
          $.ajax({
             type:"GET",
             url:"{{route('shipping.charge')}}",
             dataType: "html",
              success: function(response){
                  $('.cart-summary').html(response);
              }
          });
       };
    </script> --}}
<!-- cart js end -->
