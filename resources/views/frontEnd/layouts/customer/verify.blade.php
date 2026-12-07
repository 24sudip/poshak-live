@extends('frontEnd.layouts.master')
@section('title','Customer Verify')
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
          <div class="col-lg-6">
            <div class="quicktech-login-img">
              <img src="{{asset($generalsetting->white_logo)}}" alt="" />
            </div>
          </div>
          <div class="col-lg-6">
            <div class="otp-container mt-5">
              <h2>OTP Verification</h2>
              <p>Enter the OTP you received at <strong>{{ $phone }}</strong>
              </p>

              <form action="{{ route('customer.verify') }}" method="POST" id="otpForm">
                @csrf
                  <div class="otp-input-container">
                    <input type="text" inputmode="numeric" min="0" max="9" maxlength="1" pattern="[0-9]" class="otp-input m-1 one">
                    <input type="text" inputmode="numeric" min="0" max="9" maxlength="1" pattern="[0-9]" class="otp-input m-1 two">
                    <input type="text" inputmode="numeric" min="0" max="9" maxlength="1" pattern="[0-9]" class="otp-input m-1 three">
                    <input type="text" inputmode="numeric" min="0" max="9" maxlength="1" pattern="[0-9]" class="otp-input m-1 four">
                  </div>

                  <input type="hidden" name="verifyToken" id="verifyToken">

                  {{-- <p class="resend-otp">Resend OTP <span id="timer">(102)</span></p> --}}
                  <p class="resend-otp"><a href="{{ route('customer.resendcode') }}" class="text-dark">Resend OTP</a></p>
                  <button type="submit" class="verify-button">Verify</button>
              </form>

            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</section>
<!-- login -->

<script>
    const otpInputs = document.querySelectorAll('.otp-input');

    otpInputs.forEach((input, index) => {
        input.addEventListener('input', () => {
            if (input.value.length === 1) {
                if (index < otpInputs.length - 1) {
                    otpInputs[index + 1].focus();
                }
            }
        });

        input.addEventListener('keydown', (event) => {
            if (event.key === 'Backspace' && input.value === '') {
                if (index > 0) {
                    otpInputs[index - 1].focus();
                }
            }
        });
    });

    document.getElementById('otpForm').addEventListener('submit', function(e) {
        e.preventDefault(); // Prevent form submission for demo purposes

        let otp = '';
        otpInputs.forEach(input => {
            otp += input.value; // Concatenate each input's value
        });

        document.getElementById('verifyToken').value = otp;

        this.submit();
    });
</script>
@endsection

@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
@endpush
