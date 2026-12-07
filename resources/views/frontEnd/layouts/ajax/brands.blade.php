@forelse($brands as $row)
<a href="{{ route('brand',  $row->slug) }}">
  <img src="{{ asset($row->image) }}" alt="{{ $row->title }}" />
</a>
@empty
<h3>No Brand found!!</h3>
@endforelse
