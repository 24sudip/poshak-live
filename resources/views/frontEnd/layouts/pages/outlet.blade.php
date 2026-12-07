@extends('frontEnd.layouts.master')
@section('title','Outlet Page')
@section('content')

<!-- outlets -->
@forelse($page as $row)
<section id="quicktech-outlets" class="pt-100">
  <div class="container">
    <div class="row mt-5">
      <div class="col-lg-12">
        <div class="quicktech-outlet-head text-center">
          <h4>{{ $row->name }}</h4>
          <p>{{ $row->address }} <br> Contact # {{ $row->phone }} </p>
        </div>
      </div>
    </div>
    <div class="row gapp mt-5">
      <div class="col-lg-6 col-md-6">
        <div id="carouselExample" class="carousel slide">
          <div class="carousel-inner">
            @forelse($row->images as $key => $image)
            <div class="carousel-item {{ $key == 0 ? 'active' : '' }}">
              <img src="{{ asset($image->image) }}" class="d-block w-100 out-imgg" alt="...">
            </div>
            @empty
            @endforelse
          </div>
          <button class="carousel-control-prev" type="button" data-bs-target="#carouselExample" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
          </button>
          <button class="carousel-control-next" type="button" data-bs-target="#carouselExample" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
          </button>
        </div>
      </div>
      <div class="col-lg-6 col-md-6">
        {{-- <iframe class="mapp" src="https://www.google.com/maps/embed?pb=!1m14!1m12!1m3!1d29204.31800449363!2d90.374144!3d23.799398399999998!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!5e0!3m2!1sen!2sbd!4v1725426526925!5m2!1sen!2sbd" width="100%" height="365" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe> --}}
        {!! $row->google_map !!}
      </div>
    </div>
  </div>
</section>
@empty
@endforelse
<!-- outlets -->

@endsection
