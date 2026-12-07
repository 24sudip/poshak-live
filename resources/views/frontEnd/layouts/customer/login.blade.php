@extends('frontEnd.layouts.master')
@section('title','Customer Login')
@section('content')

<style>
   .quicktech-login-img {
	padding: 100px 30px;
}
    .quicktech-login-img img{
        width:80%;
    }
</style>


<!-- login -->
<section id="quicktech-login" class="pt-100">
  <div class="container">
    <div class="row mt-5 flex justify-content-center align-items-center">
      <div class="col-lg-10">
        <div class="row quicktech-login-border">
          {{-- <form action=""> --}}
              <div class="col-lg-6">
                <div class="quicktech-login-img">
                  <img src="{{asset($generalsetting->white_logo)}}" alt="" />
                </div>
              </div>
              <div class="col-lg-6">
                <div class="quicktech-login-form text-center">
                  <h2>Login</h2>
                  <br />
                  <form action="{{ route('customer.login') }}" method="POST" data-parsley-validate="">
                    @csrf
                    <div class="form-group">
                      <input type="tel" class="form-control @error('phone') is-invalid @enderror" id="phone" name="phone" placeholder="Phone Number" />
                      @error('phone')
                          <span class="invalid-feedback" role="alert">
                              <strong>{{ $message }}</strong>
                          </span>
                      @enderror
                    </div>
                    <button type="submit" class="quicktech-otp-btn"> Login With OTP </button>
                  </form>
                </div>
              </div>
          {{-- </form> --}}
        </div>
      </div>
    </div>
  </div>
</section>
<!-- login -->
@endsection
@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
@endpush
