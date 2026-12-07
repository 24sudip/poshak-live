@extends('frontEnd.layouts.master')
@section('title','Customer Account')
@section('content')

<!-- dashboard -->
<section id="quicktech-dashboard" class="pt-100">
  <div class="container">
    <div class="row mt-5">
      <div class="col-lg-3">
        @include('frontEnd.layouts.customer.sidebar')
      </div>
      <div class="col-lg-9">
        <div class="tab-content" id="v-pills-tabContent">

          {{-- Determine the active tab --}}
          @php
            $activeTab = session('activeTab', 'dashboard'); // Default to dashboard
          @endphp

          {{-- Dashboard --}}
          <div class="tab-pane fade {{ $activeTab == 'dashboard' ? 'show active' : '' }}" id="v-pills-dashboard" role="tabpanel" aria-labelledby="v-pills-dashboard-tab" tabindex="0">
            <div class="row">
              <div class="col-lg-12">
                <div class="quicktech-dashboard-tab-content">
                  {{-- <p> Hello 8801720299987 (not 8801720299987 ? <a href="#"> Log out)</a></p> --}}
                  <p> From your account dashboard you can view your recent orders, manage your shipping and billing addresses, and edit your password and account details. </p>
                </div>
              </div>
            </div>
          </div>

          {{-- Order --}}
          <div class="tab-pane fade {{ $activeTab == 'orders' ? 'show active' : '' }}" id="v-pills-orders" role="tabpanel" aria-labelledby="v-pills-orders-tab" tabindex="0">
            <div class="row">
              <div class="col-lg-12">
                <div class="quicktech-order-content-main">
                  <div class="quicktech-order-con">
                    <div class="row gapp">

                      @forelse($orders as $row)
                      <div class="col-lg-6">
                        <div class="order-card">
                          <header>
                            <h1>ORDER ID <span class="order-id">#{{ $row->invoice_id }}</span>
                            </h1>
                            <a href="{{ route('customer.order.details', $row->id) }}" class="view-button">View</a>
                          </header>
                          <div class="mt-2">
                            <div class="label">Shipping Address</div>
                            <div class="value">{{ $row->address }}</div>
                          </div>
                          <div class="footer">
                            <div>
                              <div>Order Date:</div>
                              <div>Status:</div>
                              <div>Payment Method:</div>
                              <div>Total:</div>
                            </div>
                            <div>
                              <div>{{ \Carbon\Carbon::parse($row->created_at)->format('F d, Y') }}</div>
                              <div>{{ ucfirst($row->status->name) }}</div>
                              <div>{{ $row->payment->payment_method ?? 'Cash On Delivery'   }}</div>
                              <div>৳ {{ $row->amount }}</div>
                            </div>
                          </div>
                        </div>
                      </div>
                      @empty
                      @endforelse

                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {{-- wishlist --}}
          <div class="tab-pane fade {{ $activeTab == 'wishlists' ? 'show active' : '' }}" id="v-pills-wishlist" role="tabpanel" aria-labelledby="v-pills-wishlist-tab" tabindex="0">
            <div class="row gapp">

              @forelse($wishlists as $row)
              <div class="col-lg-6">
              {{-- <a href="#"> --}}
                <div class="quicktech-wishlistt">
                  <div style="border: 1px solid #ddd; padding: 10px; border-radius:10px;" class="quicktech-wishlist-inner">
                    <div class="quicktech-wishlist-img d-flex gap-3 align-items-center">
                      <img style="width:60px; height:60px;" src="{{ asset(@$row->product->image->image) }}" alt="">
                      <h6 style="color:black;">{{ @$row->product->name }}</h6>
                      <a href="{{ route('customer.wishlist.remove') }}" style="border: none; background-color: transparent;"><i style="color:red;" class="fa-solid fa-trash" onclick="event.preventDefault();document.getElementById('wishlist-form').submit();"></i></a>
                      <form action="{{ route('customer.wishlist.remove') }}" id="wishlist-form" method="POST">
                          @csrf
                          <input type="hidden" name="wishlist_id" value="{{ $row->id }}">
                      </form>
                    </div>
                  </div>
                </div>
                {{-- </a> --}}
              </div>
              @empty
              @endforelse

            </div>
          </div>


          {{-- Address --}}
          <div class="tab-pane fade {{ $activeTab == 'address' ? 'show active' : '' }}" id="v-pills-address" role="tabpanel" aria-labelledby="v-pills-address-tab" tabindex="0">
            <div class="row">
              <div class="col-lg-12">
                <div class="quicktech-order-content-main">
                  <div class="quicktech-addresses">
                    <div class="quikctech-d-fl d-flex justify-content-between">
                      <h2>Addresses</h2>
                      {{-- <button class="quicktech-add-address-btn" onclick="toggleQuickTechForm('add')">+ Add Address</button> --}}
                    </div>
                    <div id="quicktech-address-form" class="quicktech-address-form">

                      <form action="{{ route('customer.address.update') }}" method="POST">
                          @csrf
                          <input type="text" name="name" value="{{ old('name') ?? $address->name }}" placeholder="Enter Name">
                          <div class="d-flex">
                            <input type="text" name="phone" value="{{ old('phone') ?? $address->phone }}" placeholder="Enter Phone">
                            <input type="email" name="email" value="{{ old('email') ?? $address->email }}" placeholder="Enter Email">
                          </div>
                          <input type="text" name="address" value="{{ old('address') ?? $address->address }}" id="quicktech-address" placeholder="Enter Address">
                          <div class="quicktech-buttons">
                            <button class="quicktech-close-btn" onclick="toggleQuickTechForm()">Close</button>
                            <button class="quicktech-save-btn">Save</button>
                          </div>
                      </form>

                    </div>
                    <div class="quicktech-address-list">
                      <div class="quicktech-address-item">
                        {{-- <span>8801720299987</span> --}}
                        <span>Name</span>
                        <button class="quicktech-edit-btn" onclick="toggleQuickTechForm()">Edit</button>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          {{-- Account Details --}}
          <div class="tab-pane fade {{ $activeTab == 'account' ? 'show active' : '' }}" id="v-pills-account" role="tabpanel" aria-labelledby="v-pills-account-tab" tabindex="0">
            <div class="row">
              <div class="col-lg-12">
                <div class="quicktech-container">

                  <form action="{{ route('customer.account.update') }}" method="POST">
                      @csrf
                      <div class="quicktech-row">
                        <input style="width: 100%;" type="text" name="name" placeholder="Full Name" value="{{ old('name') ?? $customer->name }}">
                      </div>
                      <div class="quicktech-row">
                        <input type="text" name="phone" placeholder="Phone Number" value="{{ old('phone') ?? $customer->phone }}" disabled>
                        <!--<input type="email" name="email" placeholder="Email" value="{{ old('email') ?? $customer->email }}">-->
                         <input  type="text" name="address" placeholder="Address" value="{{ old('address') ?? $customer->address }}">
                      </div>
                      <!--<div class="quicktech-row">-->
                      <!--  <input style="width: 100%;" type="text" name="address" placeholder="Address" value="{{ old('address') ?? $customer->address }}">-->
                      <!--</div>-->
                      {{-- <div class="quicktech-row">
                        <select>
                          <option>Select Gender</option>
                          <option>Male</option>
                          <option>Female</option>
                          <option>Other</option>
                        </select>
                        <select>
                          <option>Select birth year</option>
                          <option>1990</option>
                          <option>1991</option>
                          <option>1992</option>
                          <!-- Add more years as needed -->
                        </select>
                      </div> --}}
                      <button type="submit" class="quicktech-btn">Save Changes</button>
                  </form>

                </div>
              </div>
            </div>
          </div>

        </div>
      </div>
    </div>
</section>
<!-- dashboard -->

@endsection
@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>


@endpush
