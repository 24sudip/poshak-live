<!-- navbar -->
<nav class="header">
  <div class="container">
    <div class="row quicktech-head">
      <div class="col-lg-4">
        <div class="quicktech-logos-main d-flex align-items-center">
          <div class="quicktech-logos">
            <a class="logo" href="{{ route('home') }}">
              <img src="{{asset($generalsetting->white_logo)}}" class="w-100" alt="" />
            </a>
          </div>
          <!-- Dropdown Button for Brands -->
          <div class="dropdown">
            <button class="quicktech-brand-btn dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false"> Brands </button>
            <div class="dropdown-menu dropdown-menu-large p-4">
              <div class="row">
                <!-- Sidebar with Brand List -->
                <div class="col-md-4 brand-list">

                  {{-- |Search (Brands)| --}}
                  <input class="form-control mb-3" type="text" placeholder="Search for brands..." />

                  <ul class="list-group">
                    @forelse($brands as $row)
                    <li class="list-group-item">
                      <a href="#">{{ $row->name }} {{ $row->products->count() > 0 ? '('.$row->products->count().')' : '' }}</a>
                    </li>
                    @empty
                    <h3>No Brand found!!</h3>
                    @endforelse
                  </ul>
                </div>
                <!-- Brand Logos Grid -->
                <div class="col-md-8">
                  <div class="brand-logos">
                    @forelse($brands as $row)
                    <a href="#">
                      <img src="{{ asset($row->image) }}" alt="{{ $row->title }}" />
                    </a>
                    @empty
                    <h3>No Brand found!!</h3>
                    @endforelse
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="col-lg-4">
        {{-- |Search (main)| --}}
        <form action="{{route('search')}}" class="d-flex m-auto quicktech-search-input" role="search">
          {{-- <input class="form-control quicktech-input me-2" type="search" placeholder="Search" aria-label="Search" /> --}}
          <input type="text" placeholder="Find what you need..." value="" class="form-control quicktech-input me-2 search_keyword search_click" name="keyword" />
          <button class="searh-btn" type="submit">
            <i class="fa-solid fa-magnifying-glass"></i>
          </button>
        </form>
        <div class="search_result bg-light position-absolute w-25" style="z-index: 999999"></div>
      </div>
      <div class="col-lg-4">
        <div class="quicketch-login-bag-btn d-flex justify-content-end gap-3 text-end">
          @if(auth()->guard('customer')->check())
          <div class="dropdown">
            <a class="btn btn-secondary dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
              {{ auth()->guard('customer')->user()->name ?? 'Customer' }}
            </a>

            <ul class="dropdown-menu">
              <li><a class="dropdown-item" href="{{ route('customer.account') }}">Dashboard</a></li>
              <li><a class="dropdown-item" href="{{ route('customer.logout') }}" onclick="event.preventDefault(); document.getElementById('logoutForm').submit();">Logout</a></li>
              <form action="{{ route('customer.logout') }}" method="POST" id="logoutForm" style="display: none;">
                  @csrf
              </form>
            </ul>
          </div>
          @else
          <a href="{{ route('customer.login') }}" >Login</a>
          @endif
          <a class="quicketch--cartt-btn" data-bs-toggle="offcanvas" data-bs-target="#offcanvasRight" aria-controls="offcanvasRight">
            <i class="fa-solid fa-bag-shopping"></i> My Bag </a>
        </div>
      </div>
    </div>
    <hr />
    <!-- top-categories -->
    <div class="row quicktech-cate">
      <div class="col-lg-12">
        <ul class="navbar-nav align-items-center">

          @forelse($menucategories as $category)
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="{{ route('category',  $category->slug) }}" id="navbarDropdown" role="button">{{ $category->name }}</a>
            <div class="dropdown-menu">
              <div class="d-flex">

                @forelse($category->categories as $subcategory)
                <div class="dropdown-column" @if($loop->iteration % 2 == 1) style="background-color: #e0e0e052" @endif>
                  {{-- <h5>{{ $subcategory->name }}</h5> --}}
                  <a href="{{ route('category',  $subcategory->slug) }}" class="text-bold">{{ $subcategory->name }}</a>
                  <ul>
                    @forelse($subcategory->childrenCategories as $childcategory)
                    <li>
                      <a href="{{ route('category',  $childcategory->slug) }}">{{ $childcategory->name }}</a>
                    </li>
                    @empty
                    @endforelse
                  </ul>
                </div>
                @empty
                @endforelse

              </div>
            </div>
          </li>
          @empty
          @endforelse

          @forelse($offercategories as $row)
          <li>
            <a class="quicktech-sale" href="{{ route('offercategory',  $row->slug) }}">{{ $row->name }}</a>
          </li>
          {{-- <li>
            <a class="quicktech-sale" href="#">Buy 1 Get 1</a>
          </li> --}}
          @empty
          @endforelse

        </ul>
      </div>
    </div>
    <!-- top-categories -->
  </div>
</nav>
<!-- navbar -->
<!-- mobile navigation -->
<section id="quicktech-mobile-nav">
  <div class="container">
    <div class="row">
      <div class="col-2">
        <div class="quicktech-menu-sidebar">
          <button class="quicktech-mobile-menu-icon" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasExample" aria-controls="offcanvasExample">
            <i class="fa-solid fa-bars"></i>
          </button>
          <!-- mobilesidebar -->
          <div class="offcanvas offcanvas-start" tabindex="-1" id="offcanvasExample" aria-labelledby="offcanvasExampleLabel">
            <div class="offcanvas-header">
              <h5 class="offcanvas-title" id="offcanvasExampleLabel"> MENU </h5>
              <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
            </div>
            <div class="offcanvas-body">
              <div class="container">
                <div class="quicktecch-profile">
                  <img src="{{ asset('public/frontEnd') }}/images/pro.jpg" alt="Profile Icon" />
                  <a href="login.html">Login</a>
                </div>
                <div class="accordion mt-2" id="categoryAccordion">
                  <div class="quicktecch-category" data-bs-toggle="collapse" data-bs-target="#makeup" aria-expanded="false" aria-controls="makeup">
                    <span>Makeup</span>
                    <span class="toggle-icon">+</span>
                  </div>
                  <div id="makeup" class="quicktecch-submenu collapse" data-bs-parent="#categoryAccordion">
                    <a href="#">Face</a>
                    <a href="#">Eyes</a>
                    <a href="#">Lips</a>
                    <a href="#">Nails</a>
                    <a href="#">Tools & Brushes</a>
                    <a href="#">Top Brands</a>
                  </div>
                  <div class="quicktecch-category" data-bs-toggle="collapse" data-bs-target="#skin" aria-expanded="false" aria-controls="skin">
                    <span>Skin Care</span>
                    <span class="toggle-icon">+</span>
                  </div>
                  <div id="skin" class="quicktecch-submenu collapse" data-bs-parent="#categoryAccordion">
                    <a href="#">Face</a>
                    <a href="#">Eyes</a>
                    <a href="#">Lips</a>
                    <a href="#">Nails</a>
                    <a href="#">Tools & Brushes</a>
                    <a href="#">Top Brands</a>
                  </div>
                  <div class="quicktecch-category" data-bs-toggle="collapse" data-bs-target="#hair" aria-expanded="false" aria-controls="hair">
                    <span>Hair Care</span>
                    <span class="toggle-icon">+</span>
                  </div>
                  <div id="hair" class="quicktecch-submenu collapse" data-bs-parent="#categoryAccordion">
                    <a href="#">Face</a>
                    <a href="#">Eyes</a>
                    <a href="#">Lips</a>
                    <a href="#">Nails</a>
                    <a href="#">Tools & Brushes</a>
                    <a href="#">Top Brands</a>
                  </div>
                  <div class="quicktecch-category" data-bs-toggle="collapse" data-bs-target="#personalCare" aria-expanded="false" aria-controls="personalCare">
                    <span>Personal Care</span>
                    <span class="toggle-icon">+</span>
                  </div>
                  <div id="personalCare" class="quicktecch-submenu collapse" data-bs-parent="#categoryAccordion">
                    <a href="#">Face</a>
                    <a href="#">Eyes</a>
                    <a href="#">Lips</a>
                    <a href="#">Nails</a>
                    <a href="#">Tools & Brushes</a>
                    <a href="#">Top Brands</a>
                  </div>
                  <div class="quicktecch-category" data-bs-toggle="collapse" data-bs-target="#momAndBaby" aria-expanded="false" aria-controls="momAndBaby">
                    <span>Mom & Baby</span>
                    <span class="toggle-icon">+</span>
                  </div>
                  <div id="momAndBaby" class="quicktecch-submenu collapse" data-bs-parent="#categoryAccordion">
                    <a href="#">Face</a>
                    <a href="#">Eyes</a>
                    <a href="#">Lips</a>
                    <a href="#">Nails</a>
                    <a href="#">Tools & Brushes</a>
                    <a href="#">Top Brands</a>
                  </div>
                  <div class="quicktecch-category" data-bs-toggle="collapse" data-bs-target="#fragrance" aria-expanded="false" aria-controls="fragrance">
                    <span>Fragrance</span>
                    <span class="toggle-icon">+</span>
                  </div>
                  <div id="fragrance" class="quicktecch-submenu collapse" data-bs-parent="#categoryAccordion">
                    <a href="#">Face</a>
                    <a href="#">Eyes</a>
                    <a href="#">Lips</a>
                    <a href="#">Nails</a>
                    <a href="#">Tools & Brushes</a>
                    <a href="#">Top Brands</a>
                  </div>
                </div>
              </div>
            </div>
          </div>
          <!-- mobile-sidebar -->
        </div>
      </div>
      <div class="col-10">
        <div class="quicktech-mobile-logo">
          <a href="{{ route('home') }}">
            <img src="{{asset($generalsetting->white_logo)}}" alt="" />
          </a>
        </div>
      </div>
      <div class="col-12 mt-2">
        <div class="quicktech-search-mobile">
          {{-- |Search (mobile)| --}}
              <form action="{{route('search')}}">
              {{-- <input type="text" placeholder="search" /> --}}
              <input type="text" placeholder="Find what you need..." value="" class="msearch_keyword msearch_click" name="keyword" />
              <div class="quicktech-searchmob-icon">
                <button>
                  <i class="fa-solid fa-magnifying-glass"></i>
                </button>
              </form>
          </div>
          <div class="search_result"></div>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- mobile navigation -->
