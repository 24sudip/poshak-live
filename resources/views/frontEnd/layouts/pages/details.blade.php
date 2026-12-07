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

<style>
    .zoomWindow{
	width: 300px !important;
	height: 300px !important;
	right: 0px !important;
    }
    .searh-btn {
	position: absolute;
	left: 14px;
	top: 11px !important;
	border: none;
	background-color: transparent;
	color: black;
}
</style>

<style>
    .select_btn.active {
        background-color: #007bff;
        color: white;
    }
    
    @media (max-width: 575.98px) {
        .zoomWindowContainer{
            width:max-content !important;
            display:none;
        }
       .zoomLens{
           width:100px !important;
           height:100px !important;
           display:none;
       }
       .zoomWindow{
	display:none;
    }
    }
</style>


<style>
/* Style for out-of-stock button with red background and cross */
.out-of-stock {
    background-color: #f8d7da;
    color: #721c24;
    border: 1px solid #f5c6cb;
    cursor: not-allowed;
    opacity: 0.6;
    font-size: 20px; /* Increase the size of the cross */
    padding: 5px 10px; /* Adjust padding for better appearance */
    margin-left: 10px; /* Add space between out-of-stock buttons */
    text-align: center;
    border-radius: 5px;
}

/* Optional: Hover effect for other sizes */
.quicktech-unique-size:hover {
    background-color: #f1f1f1;
    border-color: #ccc;
}
</style>


@section('content')

 

<!-- product details -->
<section id="quicktech-productdetails" class="pt-100">
  <div class="container">
    <div class="row gapp mt-5">
        <div class="col-lg-1 order-2 order-lg-1 quicketch-mob-none">
<!--@if (!empty($attributeImages))-->
<!--    @foreach ($attributeImages as $attributeId => $images)-->
<!--        <div class="attribute-images" id="attribute-images-{{ $attributeId }}" style="display: none;">-->
<!--            @foreach ($images as $image)-->
<!--                <img src="{{ asset($image) }}" -->
<!--                     alt="Attribute Image" -->
<!--                     class="attribute-img"-->
<!--                     style="width: 100px; height: 100px; margin: 5px; cursor: pointer;">-->
<!--            @endforeach-->
<!--        </div>-->
<!--    @endforeach-->
<!--@else-->
<!--    <p>No variations available.</p>-->
<!--@endif-->

<div id="attribute-images-container">
    @foreach ($attributeImages as $attributeId => $images)
        <div id="attribute-images-{{ $attributeId }}" class="attribute-images" style="display: none;">
            @foreach ($images as $image)
                <img src="{{ asset($image) }}" 
                     alt="Attribute Image" 
                     class="attribute-img"
                     style="width: 80px; height: 100px; margin: 5px; cursor: pointer;"
                     onclick="changeMainImage(this)">
            @endforeach
        </div>
    @endforeach
</div>
    
    
    
<!--@if($details->images->isNotEmpty()) -->
<!--    <div class="product-images">-->
<!--        @foreach($details->images as $row)-->
<!--            <div class="text-center">-->
<!--                <img src="{{ asset($row->image) }}" alt="Product Image" -->
<!--                     style="width: 150px; height: 150px; margin: 5px;">-->
<!--            </div>-->
<!--        @endforeach-->
<!--    </div>-->
<!--@else-->
<!--    <p>No images available</p>-->
<!--@endif-->


</div>
      <div class="col-lg-5 order-1 order-lg-2">
        <div class="row">
<!--<div class="col-12 text-center">-->
  <!-- Main Image -->
<!--  <img id="quicktechmainImage"-->
<!--    src="{{ asset($images[0] ?? '') }}"  -->
<!--    alt="Main Image"-->
<!--    class="main-img w-100"-->
<!--  />-->
  
<!--</div>-->
<div class="col-12 text-center">
  <!-- Main Image -->
  <img id="quicktechmainImage"
    src=""  
    alt="Main Image"
    class="main-img w-100"
  />
  
</div>
    <!--id="mainImage"-->


        </div>
        
      </div>
      <div class="col-lg-6 order-3 order-lg-3">
          
        <div class="quikctech-product-details-content">
         {{-- <h4>{{ $details->name }}</h4> --}}
          <!-- Display the selected variant name -->
<div id="variant-name" style="margin-top: 10px; font-size: 16px; font-weight: bold; color: #333;">
    <!-- Variant name will be shown here -->
</div>
          
          @if($details->product_weight)
          <p>({{ $details->product_weight }})</p>
          @endif
          
          <div class="quicktech-price-productdetails d-flex justify-content-between">
            <div class="quicktech-p">
              <p>
                ৳ {{ $details->new_price }} <s> ৳ {{ $details->old_price }}</s>
              </p>
            </div>
            
            <div class="quicktech-stars d-flex gap-1 justify-items-center">
                @for ($i = 1; $i <= 5; $i++)
                    @if ($i <= floor($averageRating))
                        <i class="fa-solid fa-star"></i> <!-- Filled star -->
                    @elseif ($i == ceil($averageRating) && $averageRating - floor($averageRating) >= 0.5)
                        <i class="fa-solid fa-star-half-alt"></i> <!-- Half-filled star -->
                    @else
                        <i class="fa-regular fa-star"></i> <!-- Empty star -->
                    @endif
                @endfor
            </div>

          </div>
          
          <!--<span>Downdoad app for <a href="#">IOS</a> or <a href="#">Android</a>-->
          <!--</span>-->
          <!--<h6>No#1 Best seller in <a href="#">Cristen</a></h6>-->
        <!-- Display attribute images -->
   
        
   
          <form action="{{ route('cart.store') }}" method="POST" class="add-to-cart-form">
              @csrf

                <input type="hidden" name="id" value="{{$details->id}}" />
                <input type="hidden" name="price" value="{{ $details->new_price }}" />
                <input name="attributes[]" type="hidden" id="attribute" value="">
                
                <input type="hidden" id="attributesize" name="attributesize" value="" />
                <input type="hidden" id="attributecolor" name="attributecolor" value="" />
                <input type="hidden" name="variant_id" id="variant_id" value="">
                @php
                    $groupedVariants = [];
                @endphp
                
                @foreach($details->variants as $variant)
                    @php
                        $groupedVariants[$variant->variant_name][] = $variant->attributes;
                    @endphp
                @endforeach
                
                
  <!--    attribute images-->

 
    
    <!--@if (!empty($firstAttributeImages))-->
    <!--    @foreach ($firstAttributeImages as $image)-->
    <!--        <img src="{{ asset($image) }}" alt="Attribute Image" style="width: 100px; height: 100px; margin: 5px;">-->
            
    <!--    @endforeach-->
    <!--@else-->
    <!--    <p>No variations available.</p>-->
    <!--@endif-->
   
    
 


                <!-- my old working code -->
                <!-- Color Selection (Image Based) -->
   {{--         <div class="quikctech-variant-flex">
    @foreach ($details->variants as $variant)
        @foreach ($variant->attributes as $attribute)
            @php
                $images = json_decode($attribute->attribute_image, true);
                $firstImage = (!empty($images) && is_array($images) && isset($images[0])) ? $images[0] : null;
            @endphp

            @if ($firstImage) <!-- Only show if an image exists -->
                <div class="product-variants">
                    <!-- Button to change image -->
                    <button type="button" class="quicktech-product-unique-color" 
                        data-attid="{{ $attribute->id }}" 
                        data-variant-id="{{ $variant->id }}"
                        data-attribute-name="{{ $attribute->attribute_name }}" 
                        onclick="updateAttributeImages(this); toggleSpan(this); setActiveColor(this); setVariantId(this);">
                        <img src="{{ asset($firstImage) }}" 
                             class="select_image"
                             style="cursor:pointer; border: 1px solid #ddd; padding: 5px; margin: 5px; width:50px; height:50px;">
                    </button>

                    <span class="attribute-name" style="font-weight: bold; font-size: 14px; color: #333; text-align:center; display: none;">
                        {{ $attribute->attribute_name }}
                    </span>
                </div>
            @endif
        @endforeach
    @endforeach
</div>

<!-- Container to display attribute images -->

<div class="quicktech-product-unique-options" style="display: block; margin-top:30px">
    <strong>Size: </strong> 
    @foreach ($details->variants as $variant)
        @foreach ($variant->attributes as $attribute)
            <button type="button" class="quicktech-unique-size" 
                    data-attribute-size="{{ $attribute->attribute_size }}" 
                    data-variant-id="{{ $variant->id }}"
    onclick="setActiveSize(this); setVariantIdFromSize(this);">
                {{ $attribute->attribute_size }}
            </button>
        @endforeach
    @endforeach
</div>
<!--my old working code ends -->
  --}}
  

<div class="quikctech-variant-flex">
    @foreach ($details->variants as $variant)
        @foreach ($variant->attributes as $attribute)
            @php
                $images = json_decode($attribute->attribute_image, true);
                $firstImage = (!empty($images) && is_array($images) && isset($images[0])) ? $images[0] : null;
            @endphp

            @if ($firstImage) <!-- Only show if an image exists -->
                <div class="product-variants">
                    <!-- Button to change image -->
                    <button type="button" class="quicktech-product-unique-color" 
                        data-attid="{{ $attribute->id }}" 
                        data-variant-id="{{ $variant->id }}"
                        data-attribute-name="{{ $attribute->attribute_name }}" 
                        onclick="updateAttributeImages(this); toggleSpan(this); setActiveColor(this); showSizesForVariant({{ $variant->id }});displayVariantName('{{ $variant->variant_name }}');">
                        <img src="{{ asset($firstImage) }}" 
                             class="select_image"
                             style="cursor:pointer; border: 1px solid #ddd; padding: 5px; margin: 5px; width:50px; height:50px;">
                    </button>

                    <span class="attribute-name" style="font-weight: bold; font-size: 14px; color: #333; text-align:center; display: none;">
                        {{ $attribute->attribute_name }}
                    </span>
                </div>
            @endif
        @endforeach
    @endforeach
</div>

<!-- Container to display attribute images -->
<div class="quicktech-product-unique-options" style="display: block; margin-top:30px">
    <strong>Size: </strong> 
    <div id="size-optionst">
        <!-- Dynamically updated size buttons will go here -->
    </div>
</div>


                <!--<div class="quicktech-product-unique-options" style="display: none; margin-top:30px">-->
                <!--    <strong>Size: </strong> -->
                <!--    <button type="button" class="quicktech-unique-size active" id="size_name">-->
                <!--         Size content will be injected here -->
                <!--    </button>-->
                <!--</div>-->
                
                

               
            
            <br>
              <div class="quikctech-quantity d-flex gap-4">
                  

                {{-- <div class="wuicktech-wish-list">
                  <span>
                    <i class="fa-solid fa-heart"></i>
                  </span>
                </div> --}}
                
                <div class="wuicktech-wish-list wishlist-item" data-product-id="{{ $details->id }}">
                    @if(isset(Auth::guard('customer')->user()->id) == @$row->wishlist->customer_id && $row->id == isset($row->wishlist->product_id))
                    <span>
                        <i id="wishlistIcon" class="fa fa-heart wishlist-icon"></i>
                    </span>
                    @else
                    <span>
                        <i class="fa fa-heart"></i>
                    </span>
                    @endif
                </div>

                <div class="quicktech-quantity-work d-flex align-items-center gap-3">
                    <div class="quicktech-quantity-button decrease" onclick="decrease(this);">-</div>
                    <div class="value">1</div>
                    <div class="quicktech-quantity-button increase" onclick="increase(this);">+</div>
                </div>

                <!-- Hidden input to send the quantity value with the form -->
                <input type="hidden" name="qty" class="qty" value="1">
                <!-- Hidden input for attribute name -->
                <input type="hidden" name="attribute_name" id="attribute_name" value="{{ $attribute->attribute_name }}">
                
                <!-- Hidden input for selected size -->
                <input type="hidden" name="size" id="selected_size"  value="">

                <div class="quicktech-product-details-addcart">
                  <button >ADD TO CART</button>
                </div>
                
               
              </div>
          </form>
          <!--color size required-->
{{--<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Get the ADD TO CART button
        var addToCartBtn = document.querySelector('.quicktech-product-details-addcart button');
        
        // Add click event listener
        addToCartBtn.addEventListener('click', function(event) {
            var attributeSize = document.querySelector('input[name="attributesize"]').value;
            var attributeColor = document.querySelector('input[name="attributecolor"]').value;
            var variantId = document.querySelector('input[name="variant_id"]').value;
            
            // Check if color and size are selected
            if (attributeSize === "" || attributeColor === "" || variantId === "") {
                // Prevent form submission
                event.preventDefault();
                
                // Show alert message
                alert("Please select both color and size before adding to carts.");
            }
        });
    });
</script> --}}
<script>
document.addEventListener('DOMContentLoaded', function() {

    var addToCartBtn = document.querySelector('.quicktech-product-details-addcart button');
    
    addToCartBtn.addEventListener('click', function(event) {

        var attributeSize = document.querySelector('input[name="attributesize"]').value;
        var attributeColor = document.querySelector('input[name="attributecolor"]').value;
        var variantId = document.querySelector('input[name="variant_id"]').value;

        // Check if product has size or color options
        var sizeExists = document.querySelectorAll('.size-options button').length > 0;
        var colorExists = document.querySelectorAll('.color-options button').length > 0;

        /*
            Show alert only when:
            - Size exists but not selected
            OR
            - Color exists but not selected
        */
        if ((sizeExists && attributeSize === "") || (colorExists && attributeColor === "")) {
            event.preventDefault();
            alert("Please select required options before adding to cart.");
            return;
        }

        // If variant exists but not selected
        if ((sizeExists || colorExists) && variantId === "") {
            event.preventDefault();
            alert("Please select a valid variant.");
        }

    });
});
</script>

          <div class="quicktech-p-detailss mt-4">
            {{-- <p> Exfoliating Gloves Easily remove dry, damaged skin with our Bath And Body Exfoliating Body Gloves. These exfoliating shower gloves are gentle yet effective at removing dead skin cells to restore your skin's natural glow. Safe for daily use on all skin types. </p>
            <p>Country of Origin: PRC.</p> --}}

            {!! $details->short_description !!}
          </div>
          <div class="quicktech-product-details-delivery-return pt-3">
            <h4>Delivery & Return</h4>
            <p>SKU: {{ $details->product_code }}</p>
            <p> Categories: {{ $details->category->name }} </p>
            {{-- <p>Tags: FMCG</p> --}}
            <p>Brands: {{ @$details->brand->name }}</p>
          </div>
          <!--<div class="quicktech-product-social-icons">-->
          <!--  <ul class="quicktech-ps-icon">-->
          <!--    <li>-->
          <!--      <a href="#">-->
          <!--        <i class="fa-brands fa-facebook"></i>-->
          <!--      </a>-->
          <!--    </li>-->
          <!--    <li>-->
          <!--      <a href="#">-->
          <!--        <i class="fa-brands fa-twitter"></i>-->
          <!--      </a>-->
          <!--    </li>-->
          <!--    <li>-->
          <!--      <a href="#">-->
          <!--        <i class="fa-brands fa-youtube"></i>-->
          <!--      </a>-->
          <!--    </li>-->
          <!--    <li>-->
          <!--      <a href="#">-->
          <!--        <i class="fa-brands fa-instagram"></i>-->
          <!--      </a>-->
          <!--    </li>-->
          <!--  </ul>-->
          <!--</div>-->
        </div>
      </div>
      <!--<div class="col-lg-3 mb-4">-->
      <!--  <div class="quikctech-recommend">-->
      <!--    <h4>Recommend for you</h4>-->
      <!--  </div>-->
      <!--  <div class="row">-->
      <!--    @forelse($products as $row)-->
      <!--      @if($loop->iteration < 3)-->
      <!--      <div class="col-lg-12 col-sm-6">-->
      <!--        <a href="{{ route('product', $row->slug) }}">-->
      <!--          <div class="card mb-4" style="border-radius: 10px">-->
      <!--            <div class="qucitech-p-mainn d-flex p-3">-->
      <!--              <div class="quicktech-p-main-img">-->
      <!--                <img class="img-fluid" src="{{ asset($row->image->image) }}" alt="Product Image" />-->
      <!--              </div>-->
      <!--              <div class="">-->
      <!--                <h5 class="card-title font-weight-bold" style="font-size: 13px; color: black;"> {{ Str::limit($row->name, 40) }} </h5>-->
      <!--                <p class="card-text" style="color: #666; font-size: 13px"> {{ $row->product_weight }} </p>-->
      <!--                @if($row->old_price)-->
      <!--                <span class="badge badge-danger" style="font-size: 13px; color: #d91b5d">SALE</span>-->
      <!--                @endif-->
      <!--                <p>-->
      <!--                  <span class="text-muted" style="font-size: 13px">৳ {{ $row->new_price }}</span>-->
      <!--                  <span class="text-danger font-weight-bold" style="font-size: 13px">৳ {{ $row->old_price }}</span>-->
      <!--                </p>-->
      <!--              </div>-->
      <!--            </div>-->
      <!--            <div class="card-footer border-0 bg-white text-center">-->
                    <!--<button class="btn btn-pink btn-block">ADD TO CART</button>-->
      <!--              @if($row->variants->count() > 0)-->
      <!--                  <a href="{{ route('product', $row->slug) }}" class="btn btn-pink btn-block">ADD TO CART</a>-->
      <!--              @else-->
      <!--              <form action="{{ route('cart.store') }}" method="POST" class="add-to-cart-form">-->
      <!--                  @csrf-->
      <!--                  <input type="hidden" name="id" value="{{ $row->id }}" />-->
      <!--                  <input type="hidden" name="qty" class="qty" value="1">-->
      <!--                  {{-- <a href="cart.html" class="cart-btnn">ADD TO CART</a> --}}-->
      <!--                  <button type="submit" class="btn btn-pink btn-block">ADD TO CART</button>-->
      <!--              </form>-->
      <!--              @endif-->
      <!--            </div>-->
      <!--          </div>-->
      <!--        </a>-->
      <!--      </div>-->
      <!--      @endif-->
      <!--    @empty-->
      <!--    @endforelse-->
      <!--  </div>-->
      <!--</div>-->
    </div>

    <!-- frequently brought together -->
    {{-- <div class="row mt-5">
      <div class="col-lg-7">
        <div class="quicktech-frequently-brought">
          <h4>Frequently Bought Together</h4>
          <div class="quicktech-ff d-flex align-items-center gap-4">
            <div class="d-flex gap-3 align-items-center mt-4">
              <div class="product-card quicktech-frequently-img">
                <img src="{{ asset('public/frontEnd') }}/images/prcat.webp" alt="Product Image 1" />
              </div>
              <span class="font-weight-bold">+</span>
              <div class="product-card quicktech-frequently-img">
                <img src="{{ asset('public/frontEnd') }}/images/prcat.webp " alt="Product Image 2" />
              </div>
            </div>
            <div>
              <div>
                <p class="total-price">Total Price: <span>৳348.00</span>
                </p>
              </div>
              <button class="add-to-cart-btn">ADD BOTH TO CART</button>
            </div>
          </div>
          <div class="mt-4">
            <div>
              <input type="checkbox" id="item1" checked />
              <label for="item1" class="checkbox-text">This Item: <span>Skinlogic Bath And Body Exfoliating Body Gloves 1 Pair Blue</span>
              </label>
              <span class="ml-3">
                <span class="old-price">৳250.00</span>
                <span class="new-price">৳199.00</span>
              </span>
            </div>
            <div class="mt-2">
              <input type="checkbox" id="item2" checked />
              <label for="item2" class="checkbox-text1">Lux Body Wash Black Orchid Scent & Juniper Oil 245ml</label>
              <span class="ml-3">
                <span class="old-price">৳200.00</span>
                <span class="new-price">৳149.00</span>
              </span>
            </div>
          </div>
        </div>
      </div>
    </div> --}}

  </div>
</section>
<!-- product detils -->
<!-- tabs -->
<div class="container">
  <div class="row mt-5">
    <div class="col-lg-12">
      <div class="quciktech-tabs">
        <ul class="nav nav-pills mb-3" id="pills-tab" role="tablist">
          <li class="nav-item" role="presentation">
            <button class="nav-link active" id="pills-description-tab" data-bs-toggle="pill" data-bs-target="#pills-description" type="button" role="tab" aria-controls="pills-description" aria-selected="true"> Description </button>
          </li>
          <!--<li class="nav-item" role="presentation">-->
          <!--  <button class="nav-link" id="pills-ingredients-tab" data-bs-toggle="pill" data-bs-target="#pills-ingredients" type="button" role="tab" aria-controls="pills-ingredients" aria-selected="false"> Ingredients </button>-->
          <!--</li>-->
          <!--<li class="nav-item" role="presentation">-->
          <!--  <button class="nav-link" id="pills-use-tab" data-bs-toggle="pill" data-bs-target="#pills-use" type="button" role="tab" aria-controls="pills-use" aria-selected="false"> How To Use </button>-->
          <!--</li>-->
          <li class="nav-item" role="presentation">
            <button class="nav-link" id="pills-reviews-tab" data-bs-toggle="pill" data-bs-target="#pills-reviews" type="button" role="tab" aria-controls="pills-reviews" aria-selected="false"> Reviews <span>({{ $details->reviews->count() }})</span>
            </button>
          </li>
          <!--<li class="nav-item" role="presentation">-->
          <!--  <button class="nav-link" id="pills-question-tab" data-bs-toggle="pill" data-bs-target="#pills-question" type="button" role="tab" aria-controls="pills-question" aria-selected="false"> Q&A <span> ({{ $details->questions->count() }})</span>-->
          <!--  </button>-->
          <!--</li>-->
        </ul>
        <div class="tab-content" id="pills-tabContent">
          <div class="tab-pane fade show active" id="pills-description" role="tabpanel" aria-labelledby="pills-description-tab">
            <div class="row mt-5">
              <div class="col-lg-12">
                <div class="quicktech-tab-description">
                  <!--<p> Exfoliating Gloves Easily remove dry, damaged skin with our Bath And Body Exfoliating Body Gloves. These exfoliating shower gloves are gentle yet effective at removing dead skin cells to restore your skin's natural glow. Safe for daily use on all skin types. <br />-->
                  <!--  <br> Country of Origin: PRC.-->
                  <!--</p>-->
                  {!! $details->description !!}
                </div>
              </div>
            </div>
          </div>
          <!--<div class="tab-pane fade" id="pills-ingredients" role="tabpanel" aria-labelledby="pills-ingredients-tab">-->
          <!--  <div class="row mt-5">-->
          <!--    <div class="col-lg-12">-->
          <!--      <div class="quicktech-tab-description">-->
          <!--        {{-- <p> Recycled Polyester Yarn, Nylon Yarn, Organic Cotton Yarn, Elastic Rubber. </p> --}}-->
          <!--        {!! $details->ingredients !!}-->
          <!--      </div>-->
          <!--    </div>-->
          <!--  </div>-->
          <!--</div>-->
          <!--<div class="tab-pane fade" id="pills-use" role="tabpanel" aria-labelledby="pills-use-tab">-->

          <!--  <div class="row mt-5">-->
          <!--    <div class="col-lg-12">-->
          <!--      <div class="quicktech-tab-description">-->
          <!--        {{-- <p> Massage your body in circular motions with this body glove to remove the dry skin and dead skin cells blocking your pores. Do not be rough or press too hard as it would irritate the skin. </p> --}}-->
          <!--        {!! $details->how_to_use !!}-->
          <!--      </div>-->
          <!--    </div>-->
          <!--  </div>-->
          <!--</div>-->
          <div class="tab-pane fade" id="pills-reviews" role="tabpanel" aria-labelledby="pills-reviews-tab">
            @if(auth()->guard('customer')->check())
            {{-- review item --}}
            @forelse($details->reviews as $review)
            <div style="background-color:#e0e0e0c8; padding: 20px; margin-top:10px; border-radius: 5px;" class="row quicktech-r-row">
                <div class="col-lg-1">
                   <h3 class="quikctech-pro-letter" style="width: 40px; height: 40px; background-color: #d91b5d; text-align: center;border-radius: 50%; line-height: 40px; color: white; margin-left: 25px;">{{ strtoupper(substr($review->name, 0, 1)) }}</h3>
                </div>
                <div class="col-lg-8">
                    <div class="quikctech-reviews-content">
                        <h6>{{ $review->name }} <span style="font-size: 14px; font-weight:400 ; color: #00000094;"> - {{ \Carbon\Carbon::parse($review->created_at)->format('d M Y') }}</span></h6>
                        <p>{{ $review->review }}</p>
                        @if($review->image)
                        <div class="quicktech-review-img d-flex gap-2">
                            <img style="width: 50px; height: 50px;" src="{{ asset($review->image) }}" alt="">
                            {{-- <img style="width: 50px; height: 50px;" src="{{asset('public/frontEnd/images/moms and baby.jpg')}}" alt=""> --}}
                        </div>
                        @endif
                    </div>
                </div>
                {{-- <div class="col-lg-3">
                    <div class="stars">
                        <span>★</span>
                        <span>★</span>
                        <span>★</span>
                        <span>★</span>
                        <span>★</span>
                      </div>
                </div> --}}
                <div class="col-lg-3">
                    <div class="stars">
                        @for ($i = 5; $i >= 1; $i--)
                            <span style="color: {{ $i <= $review->rating ? 'gold' : 'lightgray' }}">★</span>
                        @endfor
                    </div>
                </div>
            </div>
            @empty
            @endforelse
            {{-- review 1 --}}
            {{-- review form --}}
            <div class="row mt-5">
              <div class="col-lg-12 d-flex justify-content-center">
                <div class="review-form">
                  <h2>Add Review</h2>

                  <!--<form action="#">-->
                  <!--  <div class="rating">-->
                  <!--    <label>Your Rating</label>-->
                  <!--    <div class="stars">-->
                  <!--      <span>★</span>-->
                  <!--      <span>★</span>-->
                  <!--      <span>★</span>-->
                  <!--      <span>★</span>-->
                  <!--      <span>★</span>-->
                  <!--    </div>-->
                  <!--  </div>-->
                  <!--  <input class="quikctech-inputtt" type="text" name="name" placeholder="Name">-->
                  <!--  <input class="quikctech-inputtt" type="email" name="email" placeholder="Email Address">-->
                  <!--  <textarea class="quicktech-textarea" name="review" placeholder="Review"></textarea>-->
                  <!--  <input class="quikctech-inputtt" type="file" id="file-upload" style="display:none;">-->
                  <!--  <label for="file-upload" class="file-upload">Browse... No files selected.</label>-->
                  <!--  <button class="quicktech-review-btn" type="submit">Submit</button>-->
                  <!--</form>-->
                  <style>
                        /* Hide the radio buttons */
                        .stars input {
                            display: none;
                        }

                        /* Make the stars appear horizontally */
                        .stars {
                            display: flex;               /* Flexbox for horizontal layout */
                            flex-direction: row-reverse; /* Ensure stars are aligned right to left */
                            justify-content: flex-start; /* Align stars to the left */
                        }

                        /* Style the stars */
                        .stars label {
                            font-size: 30px;             /* Adjust star size */
                            color: #ddd;                 /* Default color for unselected stars */
                            cursor: pointer;
                            padding: 0 5px;              /* Add space between stars */
                        }

                        /* Change star color on hover */
                        .stars label:hover,
                        .stars label:hover ~ label {
                            color: #f5b301;              /* Yellow color on hover */
                        }

                        /* Change star color for checked stars and all previous stars */
                        .stars input:checked ~ label {
                            color: #f5b301;
                        }

                        .stars label:hover ~ label {
                            color: #ddd;
                        }

                  </style>
                  <form action="{{ route('review.store') }}" method="POST" enctype="multipart/form-data">
                      @csrf
                      <div class="rating">
                          <label>Your Rating</label>
                          <div class="stars">
                            <input type="radio" id="star5" name="rating" value="5" {{ old('rating') == 5 ? 'checked' : '' }} />
                            <label for="star5" title="5 stars">★</label>
                            <input type="radio" id="star4" name="rating" value="4" {{ old('rating') == 4 ? 'checked' : '' }} />
                            <label for="star4" title="4 stars">★</label>
                            <input type="radio" id="star3" name="rating" value="3" {{ old('rating') == 3 ? 'checked' : '' }} />
                            <label for="star3" title="3 stars">★</label>
                            <input type="radio" id="star2" name="rating" value="2" {{ old('rating') == 2 ? 'checked' : '' }} />
                            <label for="star2" title="2 stars">★</label>
                            <input type="radio" id="star1" name="rating" value="1" {{ old('rating') == 1 ? 'checked' : '' }} />
                            <label for="star1" title="1 star">★</label>
                        </div>
                      </div>

                      <input type="hidden" name="product_id" value="{{ $details->id }}">

                      <input class="quikctech-inputtt" type="text" name="name" placeholder="Name" value="{{ old('name') }}" {{-- required --}}>
                      <input class="quikctech-inputtt" type="email" name="email" placeholder="Email Address" value="{{ old('email') }}" {{-- required --}}>
                      <textarea class="quicktech-textarea" name="review" placeholder="Review" {{-- required --}}>{{ old('review') }}</textarea>

                      <input class="quikctech-inputtt" type="file" id="file-upload" name="image" {{-- style="display:none;" --}} {{-- required --}}>
                      {{-- <label for="file-upload" class="file-upload">Browse... No files selected.</label> --}}

                      <button class="quicktech-review-btn" type="submit">Submit</button>
                  </form>

                </div>
              </div>
            </div>
            @else
            <div class="quicktech-question-answer">
              <p>
                <a href="{{ route('customer.login') }}">Login</a> to throw a review about this product.
              </p>
            </div>
            @endif
          </div>
          <div class="tab-pane fade" id="pills-question" role="tabpanel" aria-labelledby="pills-question-tab">
            <div class="row mt-5">
              <div class="col-lg-12">
                @if(!auth()->guard('customer')->check())
                <div class="quicktech-question-answer">
                  <p>
                    <a href="{{ route('customer.login') }}">Login</a> to ask question about this product.
                  </p>
                </div>
                @else
                    @forelse($details->questions as $row)
                    <div class="quicktech-q-a">
                      @if($row->question)
                      <!-- question -->
                      <div class="quicktech-questions">
                        <p>
                          <i class="fa-solid fa-circle-question"></i> {{ $row->question }} <br>
                          <span>{{ $row->customer->name }} - {{ \Carbon\Carbon::parse($row->created_at)->format('F d, Y') }}</span>
                        </p>
                      </div>
                      @endif
                      @if($row->answer)
                      <!-- answer -->
                      <div class="quikctech-answers">
                        <p>
                          <i class="fa-solid fa-message"></i> {{ $row->answer }} <br>
                          <span>{{ @$row->user->name }} - {{ \Carbon\Carbon::parse($row->updated_at)->format('F d, Y') }}</span>
                        </p>
                      </div>
                      @endif
                    </div>
                    @empty
                    @endforelse
                @endif
              </div>
            </div>
            @if(auth()->guard('customer')->check())
            <div class="row">
                <div class="col-lg-12">
                   <form action="{{ route('customer.question.add') }}" method="POST">
                    @csrf
                    <input type="hidden" name="product_id" value="{{ $details->id }}">
                    <div class="quicktech-add-question">
                        <label style="font-size:20px; font-weight:700; padding: 9px 0;" for="add-question">Add Question</label>
                        <input style="padding: 10px; " type="text" name="question" id="add-question" class="w-100" placeholder="Question">
                    </div>
                    <div class="quikctech-addquestuin-btn">
                        <button type="submit" style="padding: 5px 15px; background-color: #d91b5d; border: none; color: white;
                         margin-top: 10px;">Submit</button>
                    </div>
                   </form>
                </div>
            </div>
            @endif
          </div>
        </div>
      </div>
    </div>
  </div>
</div>
<!-- tabs -->
<!-- customer also viewed -->
<section id="quikctech-customer-viewed">
  <div class="container">
    <div class="row mt-5">
      <div class="col-lg-12">
        <h4>Customer Also Viewed</h4>
      </div>
    </div>
    <div class="row mt-3 gapp">
      @forelse($products as $row)
 
      <div class="col-lg-3 col-sm-6 col-6">
        <a href="{{ route('product', $row->slug) }}">
          <div class="quictech-product-img text-center">
            <img src="{{ asset($row->image->image ??'') }}" class="w-100" alt="" />
            <div class="quickech-wishlist wishlist-item" data-product-id="{{ $row->id }}">
              <a class="quicktech-wish" href="javascript:void(0)">
                @if(isset(Auth::guard('customer')->user()->id) == @$row->wishlist->customer_id && $row->id == isset($row->wishlist->product_id))
                <i class="fa-regular fa-heart wishlist-icon"></i>
                @else
                <i class="fa-regular fa-heart"></i>
                @endif
              </a>
            </div>
            <h4 style="white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 100%;" class="hov">{{ Str::limit($row->name, 40) }}</h4>
            @if($row->old_price)
            <span>SALE</span>
            @endif
            <p>৳ {{ $row->new_price }} <s>৳ {{ $row->old_price }}</s>
            </p>
            <!--<a href="cart.html" class="cart-btnn">ADD TO CART</a>-->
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
      @endforelse
    </div>
  </div>
  
</section>
<!-- customer also viewed -->
@endsection

<script>
    (function() {
        window.dataLayer = window.dataLayer || [];
    
        document.addEventListener('DOMContentLoaded', function() {
            document.querySelectorAll('.add-to-cart-form').forEach(function(form) {
                form.addEventListener('submit', function(event) {
                    event.preventDefault(); // Prevent form submission for testing purposes
    
                    const quantity = document.querySelector('input[name="qty"]').value;
    
                    window.dataLayer.push({
                        event: 'add_to_cart',
                        ecommerce: {
                            detail: {
                                products: [{
                                    id: '{{ $row->id }}',
                                    name: '{{ $details->name }}',
                                    price: '{{ $details->new_price }}',
                                    category: '{{ $details->category->name }}',
                                    quantity: quantity
                                }]
                            }
                        }
                    });
    
                });
            });
    
            window.dataLayer.push({
                event: 'view_product',
                ecommerce: {
                    detail: {
                        products: [{
                            id: '{{ $row->id }}',
                            name: '{{ $details->name }}',
                            price: '{{ $details->new_price }}',
                            category: '{{ $details->category->name }}',
                            quantity: 1
                        }]
                    }
                }
            });
        });
    })();

</script>

<!-- Sizes based on variant_id -->
<script>
// Function to update the displayed image based on the selected color/variant
function updateAttributeImages(button) {
    const attId = $(button).data('attid');
    const variantId = $(button).data('variant-id');
    
    // Get the image associated with the selected attribute (color)
    const imageUrl = $(button).find('img').attr('src');
    
    // Update the main product image or do any other required updates with the selected image
    $('.main-product-image').attr('src', imageUrl);
}

// Function to toggle the display of the attribute name on hover
function toggleSpan(button) {
    const span = $(button).next('.attribute-name');
    span.toggle();
}

// Function to set the active color selection
function setActiveColor(button) {
    // Remove the active class from all buttons
    $('.quicktech-product-unique-color').removeClass('active');
    
    // Add the active class to the clicked button
    $(button).addClass('active');
}

// Function to show the available sizes for the selected variant
function showSizesForVariant(variantId) {
    const sizeContainer = $('#size-optionst');
    
    // Clear the current size options
    sizeContainer.empty();
    
    // Loop through the variants and attributes to find sizes related to the selected variant
    @foreach ($details->variants as $variant)
        if ({{ $variant->id }} === variantId) {
            @foreach ($variant->attributes as $attribute)
                if ({{ $attribute->attribute_qty }} > 0) {
                    sizeContainer.append(`
                        <button type="button" class="quicktech-unique-size" 
                            data-attribute-size="{{ $attribute->attribute_size }}" 
                            data-variant-id="{{ $variant->id }}"
                            onclick="setActiveSize(this); setVariantIdFromSize(this);">
                            {{ $attribute->attribute_size }}
                        </button>
                    `);
                } else {
                    sizeContainer.append(`
                         <button type="button" class="quicktech-unique-size out-of-stock" 
                            data-attribute-size="{{ $attribute->attribute_size }}" 
                            data-variant-id="{{ $variant->id }}" 
                            disabled>
                            {{ $attribute->attribute_size }} ✖
                        </button>
                    `);
                }
            @endforeach
        }
    @endforeach
}

// Function to set the active size when a size is clicked
function setActiveSize(button) {
    // Remove active class from all size buttons
    $('.quicktech-unique-size').removeClass('active');
    
    // Add active class to the clicked size button
    $(button).addClass('active');
}

// Function to set the variant ID based on the selected size
function setVariantIdFromSize(button) {
    const variantId = $(button).data('variant-id');
    // Here, you can do anything with the selected variant ID, such as update hidden fields or perform actions
    console.log('Selected Variant ID:', variantId);
}
function displayVariantName(variantName) {
    const variantNameElement = document.getElementById('variant-name');
    variantNameElement.textContent =  variantName;
}

// Optional: Trigger the first color image and its corresponding sizes by default on page load
document.addEventListener('DOMContentLoaded', function() {
    const firstColorButton = document.querySelector('.quicktech-product-unique-color');
    if (firstColorButton) {
        firstColorButton.click(); // Trigger click to set the default color and sizes
    }
});
</script>
<script>
    
    document.addEventListener('DOMContentLoaded', function() {
        // Check if any button has the 'active' class on page load
        var activeButton = document.querySelector('.quicktech-product-unique-color.active');
        
        // If an active button is found, set the corresponding values
        if (activeButton) {
            var attributeColor = activeButton.getAttribute('data-attribute-name');
            var variantId = activeButton.getAttribute('data-variant-id');
            
            // Set values to the hidden input fields
            document.querySelector('input[name="attributecolor"]').value = attributeColor;
            document.querySelector('input[name="variant_id"]').value = variantId;
        }
        
        // Add click event to each color button to update hidden fields when active
        var colorButtons = document.querySelectorAll('.quicktech-product-unique-color');
        
        colorButtons.forEach(function(button) {
            button.addEventListener('click', function() {
                // Remove 'active' class from all buttons
                colorButtons.forEach(function(btn) {
                    btn.classList.remove('active');
                });
                
                // Add 'active' class to the clicked button
                this.classList.add('active');
                
                // Get the data values of the clicked button
                var attributeColor = this.getAttribute('data-attribute-name');
                var variantId = this.getAttribute('data-variant-id');
                
                // Set the values to the hidden input fields
                document.querySelector('input[name="attributecolor"]').value = attributeColor;
                document.querySelector('input[name="variant_id"]').value = variantId;
            });
        });
    });

</script>

<!--on active class add value -->
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // Get all color buttons
        var colorButtons = document.querySelectorAll('.quicktech-product-unique-color');
        
        // Add click event to each color button
        colorButtons.forEach(function(button) {
            button.addEventListener('click', function() {
                // Remove active class from all buttons
                colorButtons.forEach(function(btn) {
                    btn.classList.remove('active');
                });
                
                // Add active class to the clicked button
                this.classList.add('active');
                
                // Get attribute values from the active button
                var attributeColor = this.getAttribute('data-attribute-name');
                var variantId = this.getAttribute('data-variant-id');
                
                // Set the values to the hidden input fields
                document.querySelector('input[name="attributecolor"]').value = attributeColor;
                document.querySelector('input[name="variant_id"]').value = variantId;
            });
        });
    });
</script>
<script>
   

// function setVariantIdFromSize(element) {
//     var variantId = element.getAttribute('data-variant-id');
//     document.getElementById('variant_id').value = variantId;
// }
function setVariantId(button) {
    var variantId = button.getAttribute('data-variant-id');
    document.getElementById('variant_id').value = variantId;
}
      function setActiveColor(element) {
        // Get the color name from the button's data attribute
        var colorName = element.getAttribute('data-attribute-name');
        
        // Set the value in the hidden input field for color
        document.querySelector('input[name="attributecolor"]').value = colorName;
        
        // Add active class to the selected color button
        var colorButtons = document.querySelectorAll('.quicktech-product-unique-color');
        colorButtons.forEach(function(btn) {
            btn.classList.remove('active');
        });
        element.classList.add('active');
    }
</script>
<script>
    function setActiveSize(element) {
        // Get the size from the button's data attribute
        var sizeName = element.getAttribute('data-attribute-size');
        
        // Set the value in the hidden input field for size
        document.querySelector('input[name="attributesize"]').value = sizeName;
        
        // Add active class to the selected size button
        var sizeButtons = document.querySelectorAll('.quicktech-unique-size');
        sizeButtons.forEach(function(btn) {
            btn.classList.remove('active');
        });
        element.classList.add('active');
        
        // Optionally, change the button text to show the selected size
        element.textContent = sizeName;
    }

</script>
<script>
    document.addEventListener("DOMContentLoaded", function () {
        // Get the attribute name and set it in the hidden input
        document.getElementById("attribute_name").value = document.querySelector(".attribute-name").textContent.trim();

        let sizeInput = document.getElementById("selected_size");
        let sizeOptionsContainer = document.getElementById("size-options");

        // Example of dynamic size options (Replace this with backend data)
        let sizes = ["Small", "Medium", "Large", "Extra Large"]; // Dynamic sizes

        // Generate size buttons dynamically
        sizes.forEach((size, index) => {
            let button = document.createElement("button");
            button.type = "button";
            button.classList.add("quicktech-unique-size");
            button.textContent = size;

            // Set default selected size (first option)
            if (index === 0) {
                sizeInput.value = size;
                button.classList.add("active");
            }

            // Click event to update selected size
            button.addEventListener("click", function () {
                document.querySelectorAll(".quicktech-unique-size").forEach(btn => btn.classList.remove("active"));
                this.classList.add("active");
                sizeInput.value = this.textContent.trim();
            });

            sizeOptionsContainer.appendChild(button);
        });
    });
</script>


<script>
    document.addEventListener("DOMContentLoaded", function() {
    let firstButton = document.querySelector('.quicktech-product-unique-color');

    if (firstButton) {
        firstButton.classList.add('active'); // Mark the first button as active
        
        // Get the image inside the first button
        let firstImage = firstButton.querySelector('img');
        if (firstImage) {
            document.getElementById('quicktechmainImage').src = firstImage.src; // Set it as the main image
        }

        // Trigger the update function to handle attributes display
        updateAttributeImages(firstButton);
    }
});

function updateAttributeImages(button) {
    var attributeId = button.getAttribute('data-attid');

    // Remove active class from all buttons
    document.querySelectorAll('.quicktech-product-unique-color').forEach(btn => btn.classList.remove('active'));

    // Add active class to the clicked button
    button.classList.add('active');

    // Hide all attribute images
    document.querySelectorAll('.attribute-images').forEach(div => {
        div.style.display = 'none';
    });

    // Show selected attribute images
    var selectedImagesDiv = document.getElementById('attribute-images-' + attributeId);
    if (selectedImagesDiv) {
        selectedImagesDiv.style.display = 'block';
    } else {
        document.getElementById('attribute-images-container').innerHTML = '<p>No variations available.</p>';
    }

    // Update the main image to the clicked button’s image
    let selectedImage = button.querySelector('img');
    if (selectedImage) {
        changeMainImage(selectedImage);
    }
}

function changeMainImage(img) {
    document.getElementById('quicktechmainImage').src = img.src;
}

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

    // Function to select the first button on page load
    document.addEventListener("DOMContentLoaded", function () {
        var firstButton = document.querySelector('.quicktech-product-unique-color');
        if (firstButton) {
            updateAttributeImages(firstButton); // Call the existing function
            toggleSpan(firstButton); // Call function to show the attribute name
        }
    });
</script>



@push('script')


<script>
    
    document.addEventListener("DOMContentLoaded", function () {
    
        document.querySelectorAll('.quicktech-product-unique-color').forEach(image => {
            image.addEventListener('click', function () {

                let imageId = this.getAttribute('data-imageid');
                let colorName = this.getAttribute('data-colorname');
                let quantity = this.getAttribute('data-qty');

                // Log values to console (for debugging)
                console.log("Image ID:", imageId);
                console.log("Color Name:", colorName);
                console.log("Quantity:", quantity);

                // Example: Set selected image to a preview div
                changeImage(this.src);

                // Example: Store selected color for filtering sizes
                filterSizesByColor(colorName);
            });
        });
    });

  
    function changeImage(imageSrc) {
        document.getElementById('mainImage').src = imageSrc;
    }

    function filterSizesByColor(selectedColor) {
        document.querySelectorAll('.quicktech-product-unique-size').forEach(sizeButton => {
            // Get the color associated with each size
            let sizeColor = sizeButton.getAttribute('data-color');

            // Show sizes that match the selected color, hide others
            if (sizeColor === selectedColor) {
                sizeButton.style.display = "inline-block";
            } else {
                sizeButton.style.display = "none";
            }
        });
    }
</script>



<script>

    document.querySelectorAll('.stars input').forEach((star) => {
        star.addEventListener('change', function() {
            let selectedValue = this.value;

            // Reset all stars to default color
            document.querySelectorAll('.stars label').forEach((label) => {
                label.style.color = '#ddd'; // Reset all stars
            });

            // Highlight stars up to the selected star
            this.closest('.stars').querySelectorAll('label').forEach((label) => {
                if (parseInt(label.getAttribute('for').replace('star', '')) <= selectedValue) {
                    label.style.color = '#f5b301'; // Highlight selected and previous stars
                }
            });
        });
    });
</script>

<script>

        // $(document).ready(function() {
        //     $(".select_btn").click(function() {
        //         let selectedSize = $(this).data("size");  // Get selected size ID
        //         $("#attribute").val(selectedSize);        // Set the hidden input value
                
        //         // Optional: Add active class to show selection
        //         $(".select_btn").removeClass("active");
        //         $(this).addClass("active");
        //     });
        // });
    

    $(document).ready(function() {
        // Form submission handler
        $('form').submit(function() {
            
        });
    });
</script>



@endpush
