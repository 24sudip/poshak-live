@php
    $subtotal = Cart::instance('shopping')->subtotal();
    $subtotal=str_replace(',','',$subtotal);
    $subtotal=str_replace('.00', '',$subtotal);
    $shipping = Session::get('shipping')?Session::get('shipping'):0;
    $discount = Session::get('discount')?Session::get('discount'):0;

    $total_amount = 0;
    foreach(Cart::instance('shopping')->content() as $key => $value){
        if(count($value->options->attributes) > 0){
            $extra_price = 0;
            foreach($value->options->attributes as $data){
                $extra_price = $extra_price + $data['attribute_price'];
            }
            // dump($extra_price);
            $price = $value->price;
            $item_price = ($price + $extra_price) * $value->qty;
            $total_amount = $total_amount + $item_price;

        }
        else{
            $price = $value->price;
            $item_price = $price * $value->qty;
            $total_amount = $total_amount + $item_price;
        }
    }

@endphp

<button class="item-sidebar" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight" aria-controls="offcanvasRight">
  <div class="quikctech-side-itemm">
    <i class="fa-solid fa-bag-shopping"></i>
    <p>{{ Cart::instance('shopping')->count() }} ITEMS</p>
  </div>
  {{-- <p class="quicktech-side-price">৳ {{ Cart::instance('shopping')->subtotal() }}</p> --}}
  <p class="quicktech-side-price">৳ {{ $total_amount }}</p>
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
        @php
            $total_amount = 0;
        @endphp
        @forelse(Cart::instance('shopping')->content() as $key => $value)
        <div class="col-lg-12">
          <div class="quicktech-sidebar-cart-content d-flex gap-3">
            <div class="quikctech-sidecart-img">
              <img src="{{ asset($value->options->image) }}" alt="" />
            </div>
            <div class="quikctech-sidebar-cart-details d-flex justify-content-between">
              <div class="pp">
                @php
                    if(count($value->options->attributes) > 0){
                        $extra_price = 0;
                        foreach($value->options->attributes as $data){
                            $extra_price = $extra_price + $data['attribute_price'];
                        }
                        // dump($extra_price);
                        $price = $value->price;
                        $item_price = ($price + $extra_price) * $value->qty;
                        $total_amount = $total_amount + $item_price;

                    }
                    else{
                        $price = $value->price;
                        $item_price = $price * $value->qty;
                        $total_amount = $total_amount + $item_price;
                    }
                @endphp
                <p> {{$value->name}} <br />
                  <span> ৳ {{ $price }} </span>
                </p>
                @if(count($value->options->attributes) > 0)
                <p>
                    @forelse($value->options->attributes as $data)
                    <span class="text-bold">{{ $data['variant_name'] }}: {{ $data['attribute_name'] }} (৳ {{ $data['attribute_price'] }}) </span>
                    <br>
                    @empty
                    @endforelse
                </p>
                @endif
                <div class="quicktech-quantiti-work d-flex align-items-center gap-2">
                  <div {{-- id="decrease" --}} class="quicktech-quantity-buttonn cart_decrement"  data-id="{{$value->rowId}}" {{-- onclick="alert();" --}}> - </div>

                  {{-- <div id="value" class="value">{{$value->qty}}</div> --}}
                  <input id="value-{{$value->rowId}}" class="value" style="width:15%;" value="{{$value->qty}}" readonly />

                  <div {{-- id="increase" --}} class="quicktech-quantity-buttonn cart_increment" data-id="{{$value->rowId}}"> + </div>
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
                <button class="cart_remove" data-id="{{$value->rowId}}" >
                  <i class="fa-solid fa-trash"></i>
                </button>
              </div>

            </div>
          </div>
          <div class="quicktech-side-cart-price text-end mt-1">
            <p>৳ {{ $item_price }}</p>
          </div>
        </div>
        @empty
        @endforelse
      </div>
    </div>
    <div class="side-cart-footer d-flex">
      @php
          // dump($total_amount);
      @endphp
      <p> cart total <br />
        <span> ৳ {{ $total_amount ?? 0 }} </span>
      </p>
      @if(auth()->guard('customer')->check())
      <a href="{{ route('customer.checkout') }}">Proceed <i class="fa-solid fa-chevron-right"></i>
      </a>
      @else
      <a href="{{ route('customer.login') }}">Proceed <i class="fa-solid fa-chevron-right"></i>
      @endif

    </div>
  </div>
</div>

<script>
    $(document).ready(function () {
        // Increment quantity
        $('.cart_increment').on('click', function () {
            let rowId = $(this).data('id');

            // alert('Increment clicked for rowId: '+rowId);

            $.ajax({
                url: "{{ route('cart.increment') }}",
                type: "POST",
                data: {
                    _token: "{{ csrf_token() }}",
                    rowId: rowId
                },
                success: function (response) {
                    console.log(response); // Debugging line
                    $('#hangingCart').html(response);
                    $('#offcanvasRight').show();
                },
                error: function (xhr, status, error) {
                    console.error('Error:', error); // Debugging line
                }
            });
        });

        // Decrement quantity
        $('.cart_decrement').on('click', function () {
            let rowId = $(this).data('id');

            // alert('Decrement clicked for rowId: '+rowId);

            $.ajax({
                url: "{{ route('cart.decrement') }}",
                type: "POST",
                data: {
                    _token: "{{ csrf_token() }}",
                    rowId: rowId
                },
                success: function (response) {
                    console.log(response); // Debugging line
                    $('#hangingCart').html(response);



                    // if (response.status === 'success') {
                    //     $('#value-' + rowId).val(response.new_qty);
                    //     $('#cart-total').text('৳ ' + response.cart_total);
                    //     if (response.new_qty === 0) {
                    //         $('#cart-item-' + rowId).remove(); // Remove item if qty = 0
                    //     }
                    // }
                },
                error: function (xhr, status, error) {
                    console.error('Error:', error); // Debugging line
                }
            });
        });

        // Remove item from cart
        $('.cart_remove').on('click', function () {
            let rowId = $(this).data('id');

            // alert('Remove clicked for rowId: '+rowId);

            $.ajax({
                url: "{{ route('cart.remove') }}",
                type: "POST",
                data: {
                    _token: "{{ csrf_token() }}",
                    rowId: rowId
                },
                success: function (response) {
                    console.log(response); // Debugging line
                    $('#hangingCart').html(response);

                    // if (response.status === 'success') {
                    //     $('#cart-item-' + rowId).remove(); // Remove item from cart DOM
                    //     $('#cart-total').text('৳ ' + response.cart_total);
                    // }
                },
                error: function (xhr, status, error) {
                    console.error('Error:', error); // Debugging line
                }
            });
        });
    });
</script>
