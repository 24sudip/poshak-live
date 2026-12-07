<section id="footer">
  <div class="container">
    <div class="row">
      <div class="col-lg-3 col-md-6">
        <div class="quicktech-footer-one">
       
          <h4>CONTACT US</h4>
          <ul class="address">
            <li>
              <i class="fa-solid fa-shop"></i> Company Name: {{ $generalsetting->name }}
            </li>
            <li>
              <i class="fa-solid fa-map-location"></i> : {{ $contact->address }}
            </li>
            <li>
              <i class="fa-solid fa-phone"></i> Hotline : +88{{ $contact->hotline }}
            </li>
          </ul>
        </div>
      </div>
     <div class="col-lg-3 col-md-6">
         <div class="quicktech-footer-one text-left">
             <h4>QUICK LINKS</h4>
             <ul>
                 <li>
              <a href="{{ route('about') }}">About Us</a>
            </li>
            <li>
              <a href="{{ route('outlet') }}">Outlet</a>
            </li>
            <li>
              <a href="{{ route('magazine') }}">Magazine</a>
            </li>
             
             </ul>
             </div>
     </div>
     
      <div class="col-lg-3 col-md-6">
        <div class="quicktech-footer-one text-left">
          <h4>HELP</h4>
          <ul>
            @forelse($pages as $page)
            <li>
              <a href="{{ route('page', $page->slug) }}" class="text-uppercase">{{ $page->name }}</a>
            </li>
            @empty
            @endforelse
            {{-- <li>
              <a href="http://127.0.0.1:8000/page/refund-return-policy">REFUND & RETURN POLICY</a>
            </li>
            <li>
              <a href="http://127.0.0.1:8000/page/privacy-policy">PRIVACY POLICY</a>
            </li> --}}
           
            
          </ul>
          
        </div>
      </div>
      
        <div class="col-lg-3 col-md-6">
         <div class="quicktech-footer-one text-left">
             <h4>SOCIALS</h4>
               <ul>
            <li>
              <a href="">
                <i class="fa-brands fa-facebook"></i> Our Facebook Page</a>
            </li>
            <li>
              <a href="">
                <i class="fa-solid fa-user-group"></i> Our Facebook group </a>
            </li>
          </ul>
           <div class="quicktech-payment-img">
            <h4>PAYMENTS ACCEPTED</h4>
            <img src="{{ asset('public/frontEnd') }}/images/paymentt.png" alt="" />
          </div>
             </div>
     </div>
      
      
      <div class="col-lg-12">
          <hr style="color:white;">
          <div class="copyright text-center mt-3">
              <p style="color:white;">Copyright © 2024 POSHAK All rights reserved | Designed & Develeoped <a href="https://www.quicktech-ltd.com/">Quicktech IT</a></p>
          </div>
      </div>
    </div>
  </div>
</section>
