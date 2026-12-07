@extends('frontEnd.layouts.master')
@section('title','Customer Account')
@section('content')

    
    
<section class="contact-section contact">
    <div class="container">
        <div class="row">
            <div class="col-sm-6">
                <div class="contact-form">
                    <!--<form action="{{route('home')}}" method="POST" class="row" enctype="multipart/form-data" data-parsley-validate="">-->
                    <!--    @csrf-->
                    <!--    <div class="col-sm-6">-->
                    <!--        <div class="form-group mb-3">-->
                    <!--            <label for="name">Full Name *</label>-->
                    <!--            <input type="text" id="name" class="form-control @error('name') is-invalid @enderror" name="name" value="{{old('name')}}" required>-->
                    <!--            @error('name')-->
                    <!--                <span class="invalid-feedback" role="alert">-->
                    <!--                    <strong>{{ $message }}</strong>-->
                    <!--                </span>-->
                    <!--            @enderror-->
                    <!--        </div>-->
                    <!--    </div>-->
                        <!-- col-end -->
                    <!--    <div class="col-sm-6">-->
                    <!--        <div class="form-group mb-3">-->
                    <!--            <label for="phone">Phone Number *</label>-->
                    <!--            <input type="number" id="phone" class="form-control @error('phone') is-invalid @enderror" name="phone" value="{{old('phone')}}"  required>-->
                    <!--            @error('phone')-->
                    <!--                <span class="invalid-feedback" role="alert">-->
                    <!--                    <strong>{{ $message }}</strong>-->
                    <!--                </span>-->
                    <!--            @enderror-->
                    <!--        </div>-->
                    <!--    </div>-->
                        <!-- col-end -->
                    <!--    <div class="col-sm-12">-->
                    <!--        <div class="form-group mb-3">-->
                    <!--            <label for="email">Email Address *</label>-->
                    <!--            <input type="email" id="email" class="form-control @error('email') is-invalid @enderror" name="email" value="{{old('email')}}"  required>-->
                    <!--            @error('email')-->
                    <!--                <span class="invalid-feedback" role="alert">-->
                    <!--                    <strong>{{ $message }}</strong>-->
                    <!--                </span>-->
                    <!--            @enderror-->
                    <!--        </div>-->
                    <!--    </div>-->
                        <!-- col-end -->
                    <!--    <div class="col-sm-12">-->
                    <!--        <div class="form-group mb-3">-->
                    <!--            <label for="subject">Subject *</label>-->
                    <!--            <input type="text" id="subject" class="form-control @error('subject') is-invalid @enderror" name="subject" value="{{old('subject')}}"  required>-->
                    <!--            @error('subject')-->
                    <!--                <span class="invalid-feedback" role="alert">-->
                    <!--                    <strong>{{ $message }}</strong>-->
                    <!--                </span>-->
                    <!--            @enderror-->
                    <!--        </div>-->
                    <!--    </div>-->
                        <!-- col-end -->
                    <!--    <div class="col-sm-12">-->
                    <!--        <div class="form-group mb-3">-->
                    <!--            <label for="message">Message *</label>-->
                    <!--            <textarea type="text" id="message" class="form-control @error('message') is-invalid @enderror" name="message" value="{{old('message')}}"  required></textarea>-->
                    <!--            @error('message')-->
                    <!--                <span class="invalid-feedback" role="alert">-->
                    <!--                    <strong>{{ $message }}</strong>-->
                    <!--                </span>-->
                    <!--            @enderror-->
                    <!--        </div>-->
                    <!--    </div>-->
                        <!-- col-end -->
                    <!--    <div class="col-sm-12">-->
                    <!--        <div class="form-group mb-3">-->
                    <!--            <button type="submit" class="submit-btn">send now</button>-->
                    <!--        </div>-->
                    <!--    </div>-->
                        <!-- col-end -->
                    <!--</form>-->
                    
                    <div class="info">
                      <h3 class="mb-3">Follow Us</h3>
                      @foreach($socials as $social)
                      @if(strtolower($social->title) == 'facebook' || strtolower($social->title) == 'youtube' || strtolower($social->title) == 'instagram')
                      <a href="{{$social->link}}" target="_blank">
                      <div class="address">
                        <i class="{{$social->icon}}"></i>
                        <h4>{{$social->title}}:</h4>
                        <p>{{$social->link}}</p>
                      </div>
                      </a>
                      @endif
                      @endforeach
                      
                      <!--<a href="#">-->
                      <!--<div class="address">-->
                      <!--  <i class="fa-brands fa-instagram"></i>-->
                      <!--  <h4>Instagram:</h4>-->
                      <!--  <p>https://instagram.com/</p>-->
                      <!--</div>-->
                      <!--</a>-->
                      
                      <!--<a href="#">-->
                      <!--<div class="address">-->
                      <!--  <i class="fa-brands fa-youtube"></i>-->
                      <!--  <h4>YouTube:</h4>-->
                      <!--  <p>https://youtube.com/</p>-->
                      <!--</div>-->
                      <!--</a>-->
            
            
                      <h3 class="my-3">Contact Us</h3>
                      <div class="email">
                          <a href="mailto:{{$contact->email}}" target="_blank">
                        <i class="fa fa-envelope"></i>
                        <h4>Email:</h4>
                        <p>{{$contact->email}}</p>
                        </a>
                      </div>
            
                      <div class="phone">
                          <a href="https://m.me/109015898917463" target="_blank">
                        <i class="fa-brands fa-facebook-messenger"></i>
                        <h4>Messenger:</h4>
                        <p>https://m.me/109015898917463</p>
                        </a>
                      </div>
                      
                      <div class="phone">
                          <a href="https://wa.me/message/62UCSWLSCYJAM1" target="_blank">
                        <i class="fa-brands fa-whatsapp"></i>
                        <h4>Whatsapp:</h4>
                        <p>{{$contact->phone}}</p>
                        </a>
                      </div>
                    </div>
                </div>
            </div>
            <div class="col-sm-6">
                <div class="row">
                    <div class="col-sm-6">
                        <div class="card">
                            <div class="card-header">
                               <h6> <i data-feather="phone"></i> Phone</h6>
                            </div>
                            <div class="card-body">
                                <p>Hotline : {{$contact->hotline}}</p>
                                <p>{{$contact->phone}}</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-6">
                        <div class="card">
                            <div class="card-header">
                                <h6> <i data-feather="mail"></i> Email</h6>
                            </div>
                            <div class="card-body">
                                <p>Hotmail : {{$contact->hotmail}}</p>
                                <p>{{$contact->email}}</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-12 mt-1">
                        <div class="card mt-4">
                            <div class="card-header">
                                <h6> <i data-feather="map-pin"></i> Address</h6>
                            </div>
                            <div class="card-body">
                                <p>Address : {{$contact->address}}</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-12">
                        <!--<div class="social-media footer-about">-->
                        <!--    <h6>SOCIAL MEDIA</h6>-->
                        <!--    <ul>-->
                        <!--        @foreach($socialicons as $value)-->
                        <!--        <li><a href="{{$value->link}}" style="background:{{$value->color}}"><i class="{{$value->icon}}"></i></a></li>-->
                        <!--        @endforeach-->
                        <!--    </ul>-->
                        <!--</div>-->
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>
@endsection
@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
@endpush