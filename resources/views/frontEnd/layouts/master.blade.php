<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="csrf-token" content="{{ csrf_token() }}" />
    <title>@yield('title') - {{$generalsetting->name}}</title>

    <!-- App favicon -->
    <link rel="shortcut icon" href="{{asset($generalsetting->favicon)}}" />
    <!--<link href="https://fonts.googleapis.com/css2?family=Noto+Sans:ital,wght@0,100..900;1,100..900&display=swap" rel="stylesheet" />-->
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400..900;1,400..900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap-icons/1.10.5/font/bootstrap-icons.min.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/nouislider@15.5.1/dist/nouislider.min.css" />
    <link rel="stylesheet" href="{{ asset('public/frontEnd') }}/css/bootstrap.min.css" />
    <link rel="stylesheet" href="{{ asset('public/frontEnd') }}/css/slick.css" />

    <!-- toastr css -->
    <link rel="stylesheet" href="{{asset('public/backEnd/')}}/assets/css/toastr.min.css" />

    <link rel="stylesheet" href="{{ asset('public/frontEnd') }}/css/style.css" />
    <link rel="stylesheet" href="{{ asset('public/frontEnd') }}/css/responsive.css" />
       
    <!-- Script -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    
    <!-- Meta Pixel Code -->
<script>
!function(f,b,e,v,n,t,s)
{if(f.fbq)return;n=f.fbq=function(){n.callMethod?
n.callMethod.apply(n,arguments):n.queue.push(arguments)};
if(!f._fbq)f._fbq=n;n.push=n;n.loaded=!0;n.version='2.0';
n.queue=[];t=b.createElement(e);t.async=!0;
t.src=v;s=b.getElementsByTagName(e)[0];
s.parentNode.insertBefore(t,s)}(window, document,'script',
'https://connect.facebook.net/en_US/fbevents.js');
fbq('init', '807622851431819');
fbq('track', 'PageView');
</script>
<noscript><img height="1" width="1" style="display:none"
src="https://www.facebook.com/tr?id=807622851431819&ev=PageView&noscript=1"
/></noscript>
<!-- End Meta Pixel Code -->
    
    

  </head>
  <body>
      <!-- Google Tag Manager (noscript) -->
<noscript><iframe src="https://www.googletagmanager.com/ns.html?id=GTM-M7DV5NR8"
height="0" width="0" style="display:none;visibility:hidden"></iframe></noscript>
<!-- End Google Tag Manager (noscript) -->
       <style>
                /* Initially hide the chatbox using CSS */
.quicktech-chatbox {
  display: none;
  position: fixed; /* Ensure it's fixed like the icon */
 bottom: 113px;
  right: 73px;
  z-index: 998; /* Slightly lower than the message icon */
}

.quicktech-msg {
	background-color: black;
	color: white;
	cursor: pointer;
	width: 53px !important;
	height: 46px !important;
	text-align: center;
	align-content: center;
	border-radius: 8px;
	position: fixed;
	bottom: 77px !important;
	right: 18px;
	z-index: 999;
}

.quicktech-msg i {
  font-size: 25px !important;
}

.quicktech-side-msg {
  position: fixed;
  bottom: 77px !important;
  right: 34px;
  z-index: 9;
}
.messenger{
    background-color:#d6456c;
    border:1px solid #d6456c;
    color:white;
}
.whatsapp{
  border:1px solid #d6456c;
     color:black;
}
.whatsapp:hover{
    background-color:#d6456c;
     border:1px solid #d6456c;
     color:white;
}

</style>

    <!-- side item -->
    <section id="hangingCart">
    @include('frontEnd.layouts.inc.hanging_cart')
    </section>
    <!-- side item -->

    @include('frontEnd.layouts.inc.header')

       <!--fixed side message-->
        <div class="quicktech-side-msg">
          <div class="quicktech-msg" id="messageIcon">
            <i class="fa-solid fa-message"></i>
          </div>
          <div class="quicktech-chatbox" id="chatBox">
            <div class="card">
              <div class="card-body">
                <h5 class="card-title">Hi there!</h5>
                <p class="card-text">Any Questions?? <br>
                Please feel free to knock us!</p>
                <div class="d-flex align-items-center gap-2 mb-2">
                  <!--<img src="" class="rounded-circle mr-2" alt="User">-->
              
                <a href="https://m.me/112318225304317" class="btn  messenger btn-block"><i class="fa-brands fa-facebook-messenger" target="_blank" ></i> Messenger</a>
                <a href="https://wa.me/8801861854330" class="btn whatsapp btn-block mt-2"><i class="fa-brands fa-whatsapp" target="_blank" ></i> Whatsapp</a>
              
            </div>
          </div>
        </div>
        </div>
        </div>
        <!--fixed side message-->

    @yield('content')

    <!-- footer -->
    @include('frontEnd.layouts.inc.footer')
    <!-- jQuery UI CSS for styling the slider -->
    <link rel="stylesheet" href="https://code.jquery.com/ui/1.12.1/themes/base/jquery-ui.css">
    <!-- jQuery UI -->
    <script src="https://code.jquery.com/ui/1.12.1/jquery-ui.min.js"></script>
    <!-- jQuery UI Touch Punch -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jqueryui-touch-punch/0.2.3/jquery.ui.touch-punch.min.js"></script>

    
    <!--<script src="{{ asset('public/frontEnd') }}/js/jquery-1.12.4.min.js"></script> -->

    <script src="{{ asset('public/frontEnd') }}/js/bootstrap.bundle.min.js"></script>
    <script src="{{ asset('public/frontEnd') }}/js/slick.min.js"></script>
    <script src="{{ asset('public/frontEnd') }}/js/jquery.counterup.js"></script>
    <!--<script src="https://cdn.jsdelivr.net/npm/nouislider@15.5.1/dist/nouislider.min.js"></script>-->
    <script src="{{ asset('public/frontEnd') }}/js/jquery.youtube-background.min.js"></script>
    <script src="{{ asset('public/frontEnd') }}/js/waypoints.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/particles.js/2.0.0/particles.min.js"></script>

    {{-- Toastr JS --}}
    <script src="{{asset('public/backEnd/')}}/assets/js/toastr.min.js"></script>
    {!! Toastr::message() !!}

    {{--  --}}
    <script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
    <script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
    <script src="{{asset('public/frontEnd/')}}/js/select2.min.js"></script>
    {{--  --}}

<!-- Include jQuery -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Include ElevateZoom -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/elevatezoom/3.0.8/jquery.elevatezoom.min.js"></script>
<script src="{{ asset('public/frontEnd') }}/js/custom.js"></script>

@yield('script')




<script>
    document.addEventListener("DOMContentLoaded", function () {
  // Function to initialize zoom
  function initializeZoom() {
    $("#mainImage").elevateZoom({
      zoomType: "window",
      zoomWindowPosition: 2,
      zoomWindowWidth: 400,
      zoomWindowHeight: 400,
      scrollZoom: true,
      borderSize: 1,
      zoomWindowFadeIn: 500,
      zoomWindowFadeOut: 500
    });
  }

  // Initialize zoom on page load
  initializeZoom();

  // Display the first color option as active on load
  let firstButton = document.querySelector('.quicktech-product-unique-color');
  if (firstButton) {
    firstButton.classList.add('active'); // Mark the first color as active
    let id = firstButton.getAttribute('data-attid');
     let variantId = firstButton.getAttribute('data-variant-id');
       

        // Set variant_id and attributecolor hidden fields
        if (variantId) {
            document.getElementById('variant_id').value = variantId;
        }
    if (id) {
      $.ajax({
        type: "GET",
        url: "{{ route('product.getvarient') }}",
        data: { 'id': id },
        dataType: "json",
        success: function (data) {
          console.log("AJAX Response:", data);

          if (data) {
            // Update size and stock information
            $("#size_name").html(data.attribute_size || "N/A");
            $("#stock").html('Stock: ' + (data.attribute_qty || "0"));
            $("#size_value").val(data.attribute_size);
            $("#selected_size").val(data.attribute_size);
            //  $("#attributesize").val(data.attribute_size);
              $("#attributecolor").val(data.attribute_name);

            // Change image if available
            if (data.attribute_image) {
              let imagePath = data.attribute_image.startsWith("http") 
                ? data.attribute_image 
                : window.location.origin + "/" + data.attribute_image;

              console.log("Final Image Path:", imagePath);
              changeImage(imagePath);
            } else {
              console.warn("No image source found in response.");
            }

            // Display the size options
            document.querySelector('.quicktech-product-unique-options').style.display = 'block';
          }
        },
        error: function (xhr, status, error) {
          console.error("AJAX Error:", status, error);
        }
      });
    }
  }

  // Event listener for color selection
  document.querySelectorAll('.quicktech-product-unique-color').forEach(image => {
    image.addEventListener('click', function () {
      let id = this.getAttribute('data-attid');

      // Remove 'active' class from all buttons
      document.querySelectorAll('.quicktech-product-unique-color').forEach(btn => {
        btn.classList.remove("active");
      });

      // Add 'active' class to the clicked button
      this.classList.add("active");

      if (id) {
        $.ajax({
          type: "GET",
          url: "{{ route('product.getvarient') }}",
          data: { 'id': id },
          dataType: "json",
          success: function (data) {
            console.log("AJAX Response:", data);

            if (data) {
              $("#size_name").html(data.attribute_size || "N/A");
              $("#stock").html('Stock: ' + (data.attribute_qty || "0"));
              $("#size_value").val(data.attribute_size);

              if (data.attribute_image) {
                let imagePath = data.attribute_image.startsWith("http") 
                  ? data.attribute_image 
                  : window.location.origin + "/" + data.attribute_image;

                console.log("Final Image Path:", imagePath);
                changeImage(imagePath);
              } else {
                console.warn("No image source found in response.");
              }

              document.querySelector('.quicktech-product-unique-options').style.display = 'block';
            }
          },
          error: function (xhr, status, error) {
            console.error("AJAX Error:", status, error);
          }
        });
      } else {
        console.warn("No valid data-attid found.");
      }
    });
  });

  // Function to change the main image and update zoom
  function changeImage(imageSrc) {
    let mainImage = document.getElementById('mainImage');

    if (mainImage && imageSrc) {
      // Update the image source
      mainImage.src = imageSrc;
      mainImage.setAttribute('data-zoom-image', imageSrc);

      console.log("Image updated:", imageSrc);

      // Remove the old zoom instance
      $(".zoomContainer").remove();
      $("#mainImage").removeData("elevateZoom").unbind();

      // Reinitialize zoom after image loads
      mainImage.onload = function () {
        initializeZoom(); // Apply zoom to new image
      };
    } else {
      console.error("mainImage not found or invalid image source.");
    }
  }

  // Function to filter sizes based on color
  function filterSizesByColor(selectedColor) {
    document.querySelectorAll('.quicktech-product-unique-size').forEach(sizeButton => {
      let sizeColor = sizeButton.getAttribute('data-color');

      if (sizeColor === selectedColor) {
        sizeButton.style.display = "inline-block";
      } else {
        sizeButton.style.display = "none";
      }
    });
  }
});

</script>



<script>
    function toggleSpan(button) {
        // Hide all spans first
        document.querySelectorAll('.attribute-name').forEach(span => {
            span.style.display = "none";
        });

        // Show only the clicked button's span
        var span = button.nextElementSibling;
        if (span && span.classList.contains('attribute-name')) {
            span.style.display = "inline";
        }
    }
</script>


<script>
  $(document).ready(function(){
    // Function to initialize ElevateZoom
    function initZoom() {
      $('#quicktechmainImage').elevateZoom({
        zoomType: "lens",  // Choose zoom type (lens or inner zoom)
        lensShape: "round", // Lens shape (can also be "square")
        lensSize: 200,      // Lens size (adjust as per your requirements)
        scrollZoom: true,   // Enable zoom on scroll
        zoomWindowFadeIn: 500, // Fade in the zoom window
        zoomWindowFadeOut: 500 // Fade out the zoom window
      });
    }

    // Initialize zoom on the initial image
    initZoom();

    // Function to change the main image and reinitialize zoom
    function changeMainImage(newImageSrc) {
      // Change the source of the main image
      $('#quicktechmainImage').attr('src', newImageSrc);

      // Destroy the previous zoom instance
      $('#quicktechmainImage').elevateZoom('destroy');

      // Reinitialize zoom for the new main image
      initZoom();
    }

    // Event listener for thumbnails (click to change main image)
    $('.attribute-img').click(function() {
      // Get the source of the clicked thumbnail
      var newImageSrc = $(this).attr('src');
      
      // Call the function to change the main image and reinitialize zoom
      changeMainImage(newImageSrc);
    });

    // Event listener for buttons (click to change main image)
    $('.quicktech-product-unique-color').click(function() {
      // Get the source of the image inside the button
      var newImageSrc = $(this).find('img').attr('src');
      
      // Call the function to change the main image and reinitialize zoom
      changeMainImage(newImageSrc);
    });
  });
</script>




<script>
//   document.addEventListener('DOMContentLoaded', () => {
//     const sizeButtons = document.querySelectorAll('.quicktech-product-unique-size');

//     sizeButtons.forEach(button => {
//       button.addEventListener('click', () => {
//         // Remove active class from all buttons
//         sizeButtons.forEach(btn => btn.classList.remove('active'));

//         // Add active class to the clicked button
//         button.classList.add('active');

//         // Log or handle the selected size
//         console.log(`Selected size: ${button.dataset.size}`);
//       });
//     });
//   });
// </script>

<script>
//   document.addEventListener('DOMContentLoaded', () => {
//     const colorButtons = document.querySelectorAll('.quicktech-product-unique-color');

//     colorButtons.forEach(button => {
//       button.addEventListener('click', () => {
//         // Remove active class from all buttons
//         colorButtons.forEach(btn => btn.classList.remove('active'));

//         // Add active class to the clicked button
//         button.classList.add('active');

//         // Log or handle the selected color
//         console.log(`Selected color: ${button.dataset.color}`);
//       });
//     });
//   });
// </script>


    {{-- <script>

        $.ajaxSetup({
            headers: {
                'X-CSRF-TOKEN': $('meta[name="csrf-token"]').attr('content')
            }
        });

        // $('.cart_store').on('click',function(){
        // var id = $(this).data('id');
        // var qty = $(this).parent().find('input').val();
        // $("#loading").show();
        // if(id){
        //     $.ajax({
        //        type:"GET",
        //        data:{'id':id,'qty':qty?qty:1},
        //        url:"{{route('cart.store')}}",
        //        success:function(data){
        //         if(data){
        //             console.log('success');
        //             $("#custom-modal").html(data);
        //             $("#custom-modal").show();
        //             $("#page-overlay").show();
        //             $("#loading").hide();
        //             return cart_count();
        //         }
        //        }
        //     });
        //  }
        // });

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
            // alert(qty);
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
            alert();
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
                console.log(data);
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
    </script> --}}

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
    </script>

    <script>
         $(".shippingcharge_id").on("change", function () {
            var id = $(this).val();
            // alert(id);

            $.ajax({
                type: "GET",
                data: { id: id },
                url: "{{route('shipping.charge')}}",
                dataType: "html",
                success: function(response){
                    console.log(response);

                    @php
                        $subtotal = Cart::instance('shopping')->subtotal();
                        $subtotal=str_replace(',','',$subtotal);
                        $subtotal=str_replace('.00', '',$subtotal);
                        $shipping = Session::get('shipping') ?? 0;
                        $coupon = Session::get('discountCoupon');
                        $discount = Session::get('discountAmount') ?? 0;

                        $total_amount = 0;

                        foreach (Cart::instance('shopping')->content() as $value) {
                            $extra_price = collect($value->options->attributes)->sum('attribute_price');
                            $item_price = ($value->price + $extra_price) * $value->qty;
                            $total_amount += $item_price;
                        }
                    @endphp

                    let total_amount = parseFloat({{ $total_amount }});
                    let discount = parseFloat({{ $discount }});
                    let shippingCharge = parseFloat(response);

                    let total = (total_amount + shippingCharge) - discount;

                    // alert(total);

                    $('#total-amount').text('৳'+total);
                }
            });

        });
    </script>

    <script>
        $(document).ready(function() {
            $('#name, #phone, #email, #address,#thana,#zilla, #order_note').on('input', function() {
                $('#hidden_name').val($('#name').val());
                $('#hidden_phone').val($('#phone').val());
                $('#hidden_email').val($('#email').val());
                $('#hidden_address').val($('#address').val());
                 $('#hidden_thana').val($('#thana').val());
                  $('#hidden_zilla').val($('#zilla').val());
                $('#hidden_order_note').val($('#order_note').val());
            });
        });
    </script>

    <script>
      // Use JavaScript to set the active tab
      var activeTab = "{{ session('activeTab', 'dashboard') }}";
      $('#v-pills-tab button[data-bs-target="#v-pills-' + activeTab + '"]').addClass('active');
    </script>



    {{-- Search --}}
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
    
    <!-- Header (Brands) -->
    <script>
        $(document).ready(function() {
            $('#show-more').on('click', function() {
                $('.brand-item.d-none').removeClass('d-none'); // Show hidden brands
                $(this).hide(); // Hide the "See More" button after clicking
            });
        });
    </script>
    <script>
        $(document).ready(function () {
          $("#brandSearch").on("keyup", function () {
            var value = $(this).val().toLowerCase();
            $(".brand-list ul li").filter(function () {
              $(this).toggle($(this).text().toLowerCase().indexOf(value) > -1);
            });
          });
        });
    </script>
    <script>
        $(document).ready(function() {
            $('.brand-item').on('click', function(event) {
                event.preventDefault();  // Prevent the dropdown from closing
        
                var brandId = $(this).data('id');
        
                $.ajax({
                    url: '/filter-brands/' + brandId,
                    method: 'GET',
                    success: function(response) {
                        $('#brands').html(response);  // Replace the brand logos with the filtered data
                    },
                    error: function() {
                        alert('Failed to load brands!');
                    }
                });
            });
        });
    </script>
    
    <!-- wishlist -->
    <script>
        $(document).on('click', '.wishlist-item', function () {
            var productId = $(this).data('product-id');
            var element = $(this);
            var action = element.find('i').hasClass('wishlist-added') ? 'remove' : 'add';

            // alert(productId);

            $.ajax({
                url: '/wishlist',
                method: 'POST',
                data: {
                    product_id: productId,
                    _token: "{{ csrf_token() }}"
                },
                success: function (response) {
                    console.log(response);
                    if (response.success == 'add') {
                        element.find('i').toggleClass('wishlist-added');
                        element.find('i').toggleClass('wishlist-icon');
                        toastr.success(response.message);
                        // alert(response.message);
                    }
                    else if(response.success == 'remove'){
                        element.find('i').toggleClass('wishlist-added');
                        element.find('i').toggleClass('wishlist-icon');
                        toastr.error(response.message);
                        // alert(response.message);
                    }
                    else{
                        toastr.error(response.message);
                        // alert(response.message);
                    }
                }
            });
        });
    </script>

    <!-- Add To Cart (ajax) -->
    <script>
        $(document).ready(function () {
            $('.add-to-cart-form').on('submit', function (e) {
                e.preventDefault(); // Prevent the default form submission
        
                // Get the form data
                var formData = $(this).serialize();
        
                $.ajax({
                    type: 'POST',
                    url: "{{ route('cart.store') }}",
                    data: formData,
                    success: function (response) {
                        // Assuming your backend returns a success message and the updated hanging cart HTML
                        if (response.success) {
                            // Show a success message (using Toastr)
                            toastr.success(response.message);
        
                            // Update the hanging cart HTML
                            $('#hangingCart').html(response.hanging_cart);
        
                            // Optionally, update the cart count in the header or wherever needed
                            $('#cart-count').text(response.cart_count); // Update this as per your cart count display
                        } else {
                            toastr.error(response.message);
                        }
                    },
                    error: function (xhr) {
                        // Handle error case
                        toastr.error('An error occurred while adding to cart. Please try again.');
                    }
                });
            });
        });
    </script>
    
    <script>
      // Toggle the chatbox when clicking the message icon
      document.getElementById("messageIcon").addEventListener("click", function() {
        var chatBox = document.getElementById("chatBox");
        if (chatBox.style.display === "none" || chatBox.style.display === "") {
          chatBox.style.display = "block"; // Show chatbox on click
        } else {
          chatBox.style.display = "none";  // Hide chatbox if it's already visible
        }
      });
    </script>
</body>
</html>
