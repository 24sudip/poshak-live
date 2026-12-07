@php
    // Calculate subtotal
    $subtotal = str_replace([',', '.00'], '', Cart::instance('shopping')->subtotal());

    // Get shipping and discount from session or set default to 0
    $shipping = Session::get('shipping') ?? 0;
    $discount = Session::get('discount') ?? 0;

    // Initialize total amount
    $total_amount = 0;

    // Calculate total amount with extra price from attributes
    foreach (Cart::instance('shopping')->content() as $value) {
        $extra_price = collect($value->options->attributes)->sum('attribute_price');
        $item_price = ($value->price + $extra_price) * $value->qty;
        $total_amount += $item_price;
    }
@endphp

<!-- Cart Button -->
<button class="item-sidebar" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight" aria-controls="offcanvasRight">
    <div class="quikctech-side-itemm">
        <i class="fa-solid fa-bag-shopping"></i>
        <p>{{ Cart::instance('shopping')->count() }} ITEMS</p>
    </div>
    <p class="quicktech-side-price">৳ {{ $total_amount }}</p>
</button>

<!-- Offcanvas for Cart -->
<div class="offcanvas offcanvas-end {{ @$offcanvas_show ?? '' }}" tabindex="-1" id="offcanvasRight" aria-labelledby="offcanvasRightLabel">
    <div class="offcanvas-header">
        <button type="button" id="offcanvasCloseBtn" class="btn-close quicktech-close text-reset" data-bs-dismiss="offcanvas" aria-label="Close"></button>
        <h5 id="offcanvasRightLabel">CART</h5>
    </div>
    <div class="offcanvas-body" id="cart-qty">
        <div class="container">
            <div class="row gap" style="padding-bottom: 100px">
                @php $total_amount = 0; @endphp
                @forelse(Cart::instance('shopping')->content() as $value)
                <div class="col-lg-12">
                    <div class="quicktech-sidebar-cart-content d-flex gap-3">
                        <div class="quikctech-sidecart-img">
                            <img src="{{ asset($value->options->image) }}" alt="Cart Image" />
                        </div>
                        <div class="quikctech-sidebar-cart-details d-flex justify-content-between">
                            <div class="pp">
                                @php
                                    $extra_price = collect($value->options->attributes)->sum('attribute_price');
                                    $item_price = ($value->price + $extra_price) * $value->qty;
                                    $total_amount += $item_price;
                                    
                                
                                @endphp
                                <p> {{$value->name}} <br />
                                    <span> ৳ {{ $value->price }} </span>
                                </p>
                                 <p>
                                    Color: <span>
                                        {{$value->options->color}}
                                    </span>
                                    
                                </p>
                                <p>
                                     Size: <span>  {{$value->options->size}}</span>
                                    
                                   
                                </p>
                               
                                
                                 {{--@if($value->options->attributes)
                                  @foreach($value->options->attributes as $data)
                                         <span class="text-bold">Color:  {{ $data->attribute_name }}</span><br>
                                        <span class="text-bold">Size: {{ $data->attribute_size }}</span><br>
                                            @endforeach
                                             @endif --}}
                            {{-- @if($value->options->attributes)
                                <p>
                                    @foreach($value->options->attributes as $data)
                                        <span class="text-bold">Color: {{ $data->attribute_color }}</span><br>
                                        <span class="text-bold">Size: {{ $data->attribute_size }}</span><br>
                                    @endforeach
                                </p>
                                @endif --}}
                                
                                
                                

                                <!-- Quantity Controls -->
                                <div class="quicktech-quantiti-work d-flex align-items-center gap-2">
                                    <div class="quicktech-quantity-buttonn cart_decrement" data-id="{{ $value->rowId }}"> - </div>
                                    <input id="value-{{ $value->rowId }}" class="value" style="width:15%;" value="{{ $value->qty }}" readonly />
                                    <div class="quicktech-quantity-buttonn cart_increment" data-id="{{ $value->rowId }}"> + </div>
                                </div>
                            </div>
                            <!-- Remove Item Button -->
                            <div class="s-b">
                                <button class="cart_remove" data-id="{{ $value->rowId }}">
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
                    <p>No items in the cart</p>
                @endforelse
            </div>
        </div>
        <!-- Cart Footer -->
        <div class="side-cart-footer d-flex">
            <p> Cart Total <br />
                <span>৳ {{ $total_amount }}</span>
            </p>
             <a href="{{ route('customer.checkout') }}">Proceed <i class="fa-solid fa-chevron-right"></i></a>
             
        {{-- @if(auth()->guard('customer')->check())
            <a href="{{ route('customer.checkout') }}">Proceed <i class="fa-solid fa-chevron-right"></i></a>
            @else
            <a href="{{ route('customer.login') }}">Proceed <i class="fa-solid fa-chevron-right"></i></a>
            @endif  --}}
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
    
    // Close offcanvas manually when the close button is clicked
    $('#offcanvasCloseBtn').on('click', function () {
        $('#offcanvasRight').removeClass('show'); // Manually hide offcanvas
        $('#offcanvasBackdrop').attr('class', ''); // Remove all classes from the backdrop
        $('body').css('overflow', ''); // Reset body overflow to allow scrolling
        $('body').css('padding-right', ''); // Reset body overflow to allow scrolling
    });
</script>

@if(isset($offcanvas_show))
<div class="offcanvas-backdrop fade show" id="offcanvasBackdrop"></div>
@endif
