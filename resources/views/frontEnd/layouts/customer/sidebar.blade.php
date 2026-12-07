<div class="d-flex align-items-start">
  <div class="nav flex-column text-left quicktech-dash-tab nav-pills me-3" id="v-pills-tab" role="tablist" aria-orientation="vertical">
    <button class="nav-link {{-- active --}}" id="v-pills-dashboard-tab" data-bs-toggle="pill" data-bs-target="#v-pills-dashboard" type="button" role="tab" aria-controls="v-pills-dashboard" aria-selected="true">
      <i class="fa-solid fa-table-columns"></i> Dashboard </button>
    <button class="nav-link" id="v-pills-orders-tab" data-bs-toggle="pill" data-bs-target="#v-pills-orders" type="button" role="tab" aria-controls="v-pills-orders" aria-selected="false">
      <i class="fa-solid fa-bag-shopping"></i> Orders </button>
      <button class="nav-link" id="v-pills-wishlist-tab" data-bs-toggle="pill" data-bs-target="#v-pills-wishlist" type="button" role="tab" aria-controls="v-pills-wishlist" aria-selected="false">
      <i class="fa-solid fa-bag-shopping"></i> Wishlist </button>
    <!--<button class="nav-link" id="v-pills-address-tab" data-bs-toggle="pill" data-bs-target="#v-pills-address" type="button" role="tab" aria-controls="v-pills-address" aria-selected="false">-->
    <!--  <i class="fa-solid fa-address-card"></i> Address </button>-->
    <button class="nav-link" id="v-pills-account-tab" data-bs-toggle="pill" data-bs-target="#v-pills-account" type="button" role="tab" aria-controls="v-pills-account" aria-selected="false">
      <i class="fa-solid fa-user"></i> Account Details </button>
    <button class="nav-link" onclick="event.preventDefault(); document.getElementById('logoutForm').submit();">
      <i class="fa-solid fa-right-from-bracket"></i> Logout </button>
    <form action="{{ route('customer.logout') }}" method="POST" id="logoutForm" style="display: none;">
        @csrf
    </form>
  </div>
</div>
