@extends('frontEnd.layouts.master')
@section('title','About Page')
@section('content')

<!-- our story -->
<section id="quicktech-ourstory" class="pt-100">
  <div class="container">
    <div class="row mt-5">
      <div class="col-lg-12">
        <div class="quicktech-outlet-head text-center">
          <h4>About Us</h4>
        </div>
      </div>
    </div>
    <div class="row mt-5">
      {!! $page->description_top !!}
      <div class="row gapp mt-5">
        <!-- person 1 start -->
        <div class="col-lg-3 col-sm-3">
          <div class="quicktech-ceo-img">
            <img style="border-radius: 50% ;" src="{{ asset($page->image) }}" class="w-100 " alt="">
          </div>
        </div>
        <div class="col-lg-9 col-sm-9">
          <div class="quicktech-ceo-details">
            <h5>{{ $page->name }}</h5>
            {!! $page->description !!}
          </div>
        </div>
        <!-- person 1 end -->
      </div>
      <div class="row gapp mt-5">
        @forelse($page->images as $row)
        <div class="col-lg-6 col-md-6">
          <div class="quicktech-see-gal">
            <img src="{{ asset($row->image) }}" class="w-100" alt="">
          </div>
        </div>
        @empty
        @endforelse
      </div>
    </div>
  </div>
</section>
<!-- our story -->

@endsection
