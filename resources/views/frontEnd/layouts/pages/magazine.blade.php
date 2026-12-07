@extends('frontEnd.layouts.master')
@section('title','Magazine Page')
@section('content')

<!-- magazine -->
<section id="quicktech-privacy" class="pt-100">
  <div class="container">
    <div class="row mt-5">
      <div class="col-lg-12">
        <div class="quicktech-outlet-head text-center">
          <h4>Magazine</h4>
        </div>
      </div>
    </div>
    <div class="row gapp mt-5">
      @forelse($page as $row)
      <div class="col-lg-6">
        <a href="{{ asset($row->image) }}">
          <div class="quicktech-magazine-img">
            <img src="{{ asset($row->image) }}" class="w-100" alt="" />
            <p>{{ $row->title }}</p>
          </div>
        </a>
      </div>
      @empty
      @endforelse
    </div>
  </div>
</section>
<!-- magazine-->

@endsection
