@extends('frontEnd.layouts.master')
@section('title',$category->name)
@push('css')
<link rel="stylesheet" href="{{asset('public/frontEnd/css/jquery-ui.css')}}">
@endpush
@push('seo')
<meta name="app-url" content="{{route('category',$category->slug)}}" />
<meta name="robots" content="index, follow" />
<meta name="description" content="{{ $category->meta_description}}" />
<meta name="keywords" content="{{ $category->slug }}" />

<!-- Twitter Card data -->
<meta name="twitter:card" content="product" />
<meta name="twitter:site" content="{{$category->name}}" />
<meta name="twitter:title" content="{{$category->name}}" />
<meta name="twitter:description" content="{{ $category->meta_description}}" />
<meta name="twitter:creator" content="Rizik.com.bd" />
<meta property="og:url" content="{{route('category',$category->slug)}}" />
<meta name="twitter:image" content="{{asset($category->image)}}" />

<!-- Open Graph data -->
<meta property="og:title" content="{{$category->name}}" />
<meta property="og:type" content="product" />
<meta property="og:url" content="{{route('category',$category->slug)}}" />
<meta property="og:image" content="{{asset($category->image)}}" />
<meta property="og:description" content="{{ $category->meta_description}}" />
<meta property="og:site_name" content="{{$category->name}}" />
@endpush
@section('content')
    <!-- mobile filter bottom nav -->
    <div class="quicktech-bottom-nav-filter">
      <button class="btn btn-primary" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasScrolling" aria-controls="offcanvasScrolling">
        <img src="{{ asset('public/frontEnd') }}/images/filter.png" style="width: 18px; margin-right: 8px; height: 18px;" alt=""> Filter by </button>
    </div>
    <div class="offcanvas offcanvas-start" data-bs-scroll="true" data-bs-backdrop="false" tabindex="-1" id="offcanvasScrolling" aria-labelledby="offcanvasScrollingLabel">
      <div class="offcanvas-header">
        <h5 class="offcanvas-title" id="offcanvasScrollingLabel">Filter by</h5>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
      </div>
      <div class="offcanvas-body">
        <div class="container">
          <div class="row">
            <div style="padding-bottom: 100px;" class="col-lg-12">

              <form action="{{ url()->current() }}" method="GET">
                  <div class="quikctech-filter-price">
                    <div class="price-range-2">
                      <h5>Filter by Price</h5>
                      <hr />
                      <div class="price-slider"></div>
                      <div class="price-labels mt-2">
                          <span class="min-price-label">৳<span class="min-price">0</span></span>
                          <span class="max-price-label">৳<span class="max-price">0</span></span>
                      </div>
                      <input type="hidden" class="min-price-input" name="min_price" value="{{ request('min_price', @$minPrice) }}">
                      <input type="hidden" class="max-price-input" name="max_price" value="{{ request('max_price', @$maxPrice) }}">       
                    </div>
                  </div>
                  <div class="mt-5">
                  <div class="quicktech-containers">
    <h5>SIZE</h5>
    <hr/>
    <div class="quicktech-unique-sizes">
      <button class="quicktech-unique-size">30</button>
      <button class="quicktech-unique-size">32</button>
      <button class="quicktech-unique-size">34</button>
      <button class="quicktech-unique-size">36</button>
      <button class="quicktech-unique-size">38</button>
    </div>
  </div>
                  </div>
                  <div class="product-categories mt-5">
                    <h5>Product Categories</h5>
                    <hr />
                    <ul class="category-list">
                      <li>
                        <a href="{{url()->full()}}&filter=topsale">
                          <span>Top Selling ⚡</span>
                          <span class="badge badge-pill badge-light"> 18 </span>
                        </a>
                      </li>
                      @forelse($allCategories as $row)
                      <li>
                        <a href="{{ route('category',  $row->slug) }}">
                          <span>{{ $row->name }}</span>
                          <span class="badge badge-pill">{{ $row->products_count }}</span>
                        </a>
                      </li>
                      @empty
                      @endforelse
                    </ul>
                  </div>
                  <!-- Checkboxes with Count -->
                  <div class="search-box mt-5 mb-3">
                    <h5>Filter by Brand</h5>
                    <hr />
                    <input type="text" class="form-control dd" id="brand-search-mobile" placeholder="Search here..." />
                    <div class="quicktech-seacrch-iconn">
                      <i class="fa-solid fa-magnifying-glass"></i>
                    </div>
                  </div>
                  <div class="checkbox-list" id="brand-list-mobile">
                    @php $visibleBrands = 10; @endphp
                    @forelse($allBrands as $index => $row)
                        <div class="form-check brand-item-mobile {{ $index < $visibleBrands ? '' : 'd-none' }}">
                          <input class="form-check-input" type="checkbox" id="brand-mobile-{{ $row->id }}" name="brand[]" value="{{ $row->id }}" />
                          <label class="form-check-label" for="brand-mobile-{{ $row->id }}"> {{ $row->name }} <span class="count-badge">{{ $row->products_count }}</span></label>
                        </div>
                    @empty
                          <p>No brands available.</p>
                    @endforelse

                    @if($allBrands->count() > $visibleBrands)
                      <p id="show-more-mobile" class="btn btn-link">See More</p>
                      <br>
                    @endif

                  </div>

                  <button type="submit" class="btn btn-secondary">Apply Filter</button>
              </form>

            </div>
          </div>
        </div>
      </div>
    </div>
    <!-- mobile filter bottom nav -->
    <!-- catgories -->
    <section id="quicktech-categories" class="pt-100">
      <div class="quicktech-categories-banner">
        <!--<img src="{{ asset('public/frontEnd') }}/images/categories.banner.png" class="w-100" alt="" />-->
        <img src="{{ asset(@$topbanner->image) }}" class="w-100" alt="" />
      </div>
      <div class="container">
        <div class="row mt-5">
          <div class="col-lg-3 quicktech-ddd mt-3">

            <form action="{{ url()->current() }}" method="GET">
                {{-- <div class="quikctech-filter-price">
                  <div class="price-range">
                    <h5>Filter by Price</h5>
                    <hr />
                    <div id="price-slider"></div>
                    <div class="price-labels mt-2">
                      <span id="min-price-label">৳250</span>
                      <span id="max-price-label">৳5500</span>
                    </div>
                  </div>
                </div> --}}

                <div class="quikctech-filter-price">
                    <div class="price-range">
                        <h5>Filter by Price</h5>
                        <hr />
                        <div class="price-slider"></div>
                        <div class="price-labels mt-2">
                            <span class="min-price-label">৳<span class="min-price">0</span></span>
                            <span class="max-price-label">৳<span class="max-price">0</span></span>
                        </div>
                        <input type="hidden" class="min-price-input" name="min_price" value="{{ request('min_price', @$minPrice) }}">
                        <input type="hidden" class="max-price-input" name="max_price" value="{{ request('max_price', @$maxPrice) }}">
                    </div>
                </div>
                
                   <div class="mt-5">
                    <div class="quicktech-containers">
    <h5>SIZE</h5>
    <hr/>
    <div class="quicktech-unique-sizes">
      <button class="quicktech-unique-size">30</button>
      <button class="quicktech-unique-size">32</button>
      <button class="quicktech-unique-size">34</button>
      <button class="quicktech-unique-size">36</button>
      <button class="quicktech-unique-size">38</button>
    </div>
  </div>
                  </div>

                <div class="product-categories mt-5">
                  <h5>Product Categories</h5>
                  <hr />
                  <ul class="category-list">
                    <li>
                      <a href="{{ url()->current() }}?topsale=topsale">
                        <span>Top Selling ⚡</span>
                        <span class="badge badge-pill badge-light">{{ @$topsellCount }}</span>
                      </a>
                    </li>
                    @forelse($allCategories as $row)
                    <li>
                      <a href="{{ route('category',  $row->slug) }}">
                        <span>{{ $row->name }}</span>
                        <span class="badge badge-pill">{{ $row->products_count }}</span>
                      </a>
                    </li>
                    @empty
                    @endforelse
                  </ul>
                </div>
                <!-- Checkboxes with Count -->
                <div class="search-box mt-5 mb-3">
                    <h5>Filter by Brand</h5>
                    <hr />
                    <input type="text" class="form-control dd" placeholder="Search here..." id="brand-search" />
                    <div class="quicktech-seacrch-iconn">
                        <i class="fa-solid fa-magnifying-glass"></i>
                    </div>
                </div>

                <div class="checkbox-list" id="brand-list">
                    @php $visibleBrands = 10; @endphp
                    @forelse($allBrands as $index => $row)
                        <div class="form-check brand-item {{ $index < $visibleBrands ? '' : 'd-none' }}">
                            <input class="form-check-input" type="checkbox" id="brand-{{ $row->id }}" name="brand[]" value="{{ $row->id }}" />
                            <label class="form-check-label" for="brand-{{ $row->id }}"> {{ $row->name }} <span class="count-badge">{{ $row->products_count }}</span>
                            </label>
                        </div>
                    @empty
                        <p>No brands available.</p>
                    @endforelse
                </div>

                @if($allBrands->count() > $visibleBrands)
                    <p id="show-more" class="btn btn-link">See More</p>
                    <br>
                @endif

                <button type="submit" {{-- id="filter-button" --}} class="btn btn-primary mt-3">Apply Filter</button>
            </form>

          </div>
          <div class="col-lg-9 quicktech-padding-categories">
            <div class="quicktech-categories-searchbar">
                <input type="text" id="product-search" class="form-control dd" placeholder="Search here..." />
                <div class="quicktecg-cat-s-icon">
                    <i class="fa-solid fa-magnifying-glass"></i>
                </div>
            </div>
            <div class="quicktech-defult-btn text-end mt-3">
              <div class="dropdown">
                <button class="btn btn-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false"> Default Sorting </button>
                <ul class="dropdown-menu">
                  <li>
                    <a class="dropdown-item" href="{{url()->full()}}&filter=1">Default sorting</a>
                  </li>
                  <li>
                    <a class="dropdown-item" href="{{url()->full()}}&filter=2">Price: low to hight</a>
                  </li>
                  <li>
                    <a class="dropdown-item" href="{{url()->full()}}&filter=3">Price: high to low</a>
                  </li>
                </ul>
              </div>
            </div>
            <div class="row gapp mt-4">
              @forelse($products as $row)
              <div class="col-lg-4 col-6 col-sm-6">
                <a href="{{ route('product', $row->slug) }}">
                  <div class="quictech-product-img text-center">
                    <img src="{{ asset($row->image->image) }}" class="w-100" alt="" />
                    <div class="quickech-wishlist">
                      <!--<a class="quicktech-wish" href="#">-->
                      <!--  <i class="fa-regular fa-heart"></i>-->
                      <!--</a>-->
                      <div class="quickech-wishlist wishlist-item" data-product-id="{{ $row->id }}">
                          <a class="quicktech-wish" href="javascript:void(0)">
                            @if(isset(Auth::guard('customer')->user()->id) == @$row->wishlist->customer_id && $row->id == isset($row->wishlist->product_id))
                            <i class="fa-regular fa-heart wishlist-icon"></i>
                            @else
                            <i class="fa-regular fa-heart"></i>
                            @endif
                          </a>
                      </div>
                    </div>
                    <h4 style="white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 100%;" class="hov">{{ Str::limit($row->name, 40) }}</h4>
                    @if($row->old_price)
                    <span>SALE</span>
                    @endif
                    <p>৳ {{ $row->new_price }} <s>৳ {{ $row->old_price }}</s>
                    </p>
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
        </div>
      </div>
    </section>
    <!-- categories -->
@endsection


@section('script')

  <script>
  const sizes = document.querySelectorAll('.quicktech-unique-size');

  // Load the active sizes from localStorage on page load
  const savedSizes = JSON.parse(localStorage.getItem('activeSizes')) || [];
  if (savedSizes.length > 0) {
    sizes.forEach(size => {
      if (savedSizes.includes(size.dataset.size)) {
        size.classList.add('active'); // Set saved buttons as active
      }
    });
  }

  sizes.forEach(size => {
    size.addEventListener('click', (event) => {
      event.preventDefault(); // Prevent the default behavior (page reload)

      const sizeValue = size.dataset.size;

      if (size.classList.contains('active')) {
        size.classList.remove('active'); // Remove active class if already active
        // Remove the size from savedSizes
        const index = savedSizes.indexOf(sizeValue);
        if (index > -1) {
          savedSizes.splice(index, 1);
        }
      } else {
        size.classList.add('active'); // Add active class
        savedSizes.push(sizeValue); // Add the size to savedSizes
      }

      // Save the updated sizes in localStorage
      localStorage.setItem('activeSizes', JSON.stringify(savedSizes));
    });
  });
</script>



<script>
    $(document).ready(function() {
        $('#product-search').on('keyup', function() {
            var searchValue = $(this).val().toLowerCase(); // Get the search input
            $('.quictech-product-img').filter(function() {
                // Toggle the visibility of products based on search value
                $(this).parent().toggle($(this).find('h4').text().toLowerCase().indexOf(searchValue) > -1);
            });
        });
    });
</script>
<script>
    $(document).ready(function() {
        // Filter brands based on the search input
        $('#brand-search').on('input', function() {
            var searchTerm = $(this).val().toLowerCase(); // Get the search term
            $('.brand-item').each(function() {
                var brandName = $(this).find('label').text().toLowerCase(); // Get the brand name
                $(this).toggle(brandName.includes(searchTerm)); // Show/hide based on search term
            });
        });

        // Show more functionality
        $('#show-more').on('click', function() {
            $('.brand-item.d-none').removeClass('d-none'); // Show hidden brands
            $(this).hide(); // Hide the "See More" button
        });
    });
</script>
{{-- Filter Code (Mobile) --}}
<script>
    $(document).ready(function () {
        // Initialize price sliders for each filter section
        $('.price-slider').each(function () {
            var $slider = $(this);
            var $minPriceInput = $slider.siblings('.min-price-input');
            var $maxPriceInput = $slider.siblings('.max-price-input');
            var $minPriceLabel = $slider.siblings('.price-labels').find('.min-price');
            var $maxPriceLabel = $slider.siblings('.price-labels').find('.max-price');
    
            // Set initial values based on inputs
            var minVal = parseInt($minPriceInput.val()) || {{ $minPrice ?? 0 }};
            var maxVal = parseInt($maxPriceInput.val()) || {{ $maxPrice ?? 0 }}; // Set a default max value
    
            // Initialize the jQuery UI slider
            $slider.slider({
                range: true,
                min: {{ $minPrice ?? 0 }},
                max: {{ $maxPrice ?? 0 }}, // Set a max limit according to your requirement
                values: [minVal, maxVal],
                slide: function (event, ui) {
                    $minPriceLabel.text(ui.values[0]);
                    $maxPriceLabel.text(ui.values[1]);
                },
                change: function (event, ui) {
                    $minPriceInput.val(ui.values[0]);
                    $maxPriceInput.val(ui.values[1]);
                }
            });
    
            // Set initial label values
            $minPriceLabel.text(minVal);
            $maxPriceLabel.text(maxVal);
        });
    });
</script>
@endsection

