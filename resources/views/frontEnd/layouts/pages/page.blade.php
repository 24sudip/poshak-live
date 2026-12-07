@extends('frontEnd.layouts.master')
@section('title','Page')
@section('content')

<section id="quicktech-privacy" class="pt-100">
  <div class="quicktech-categories-banner">
    <img src="{{ asset('public/frontEnd') }}/images/categories.banner.png" class="w-100" alt="" />
  </div>
  <div class="container">
    <div class="row mt-5">
      <div class="col-lg-12">
        <div class="quicktech-privacy-policy">
          <h3>{{$page->title}}</h3>
          {!! $page->description !!}
        </div>
      </div>
    </div>
  </div>
</section>

@endsection
