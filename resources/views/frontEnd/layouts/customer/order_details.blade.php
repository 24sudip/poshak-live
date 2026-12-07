@extends('frontEnd.layouts.master')
@section('title','Customer Order Details')
@section('content')
<!-- order details -->
<section id="quicktech-orderdetails" class="pt-100">
  <div class="container">
    <div class="row quicktech-bg mt-5">
      <div class="col-lg-12">
        <div class="quicktech order-header">
          {{-- <h2>Order Number : <span class="order-number">#{{ $order_id }}</span> --}}
          <h2>Invoice Number : <span class="order-number">#{{ $order->invoice_id }}</span>
          </h2>
          <h2>Status : <span class="order-status">{{ $order->status->name }}</span>
          </h2>
        </div>
        <div class="quicktech order-details">
          <table class="quicktech order-items">
            <thead>
              <tr>
                <th>IMAGE</th>
                <th>ITEMS</th>
                <th>Size/Color</th>
                <th>QTY</th>
                <th>PRICE</th>
                <th>TOTAL PRICE</th>
              </tr>
            </thead>
            <tbody>
              @forelse($order_details as $row)
              <tr>
                <td>
                  <img class="order-detail-img" src="{{ asset($row->image->image) }}" alt="Product Image">
                </td>
                <td>
                    {{ $row->product_name }}
                    @if($row->order_variants)
                        <br>
                        <span>Price: ৳{{ $row->sale_price }}</span>
                    @endif
                    <br>
                    @forelse($row->order_variants as $data)
                        @php
                            $extra_price = collect($row->order_variants)->sum('attribute_price');
                        @endphp
                        <span>{{ $data->variant_name }}: {{ $data->attribute_name }} (৳{{ $data->attribute_price }})</span>
                        <br>
                    @empty
                    @endforelse
                </td>
                <td>{{ $row->product_color }}</td>
                <td>{{ $row->qty }}</td>
                <td>৳{{ $row->sale_price + @$extra_price }}</td>
                <td>৳{{ ($row->sale_price + @$extra_price) * $row->qty }}</td>
              </tr>
              @empty
              @endforelse
            </tbody>
          </table>
          <div class="quicktech customer-details">
            <h3>CUSTOMER & ORDER DETAILS</h3>
            <table>
              <tr>
                <td>Customer Name:</td>
                <td>{{ $order->shipping->name }}</td>
              </tr>
              <tr>
                <td>Phone Number:</td>
                <td>{{ $order->shipping->phone }}</td>
              </tr>
              <tr>
                <td>Email Address:</td>
                <td>{{ $order->shipping->email }}</td>
              </tr>
              <tr>
                <td>Delivery Type:</td>
                <td>{{ $order->shipping->area }}</td>
              </tr>
              <tr>
                <td>Payment Method:</td>
                <td>{{ $order->payment->payment_method }}</td>
              </tr>
              <tr>
                <td>Note:</td>
                <td>{{ $order->note ?? 'N/A' }}</td>
              </tr>
            </table>
          </div>
        </div>
      </div>
      <div class="row justify-content-center">
        <div class="col-lg-4">
          <div class="quicktech delivery-address">
            <h3>DELIVERY ADDRESS</h3>
            <div class="quicktech-ad d-flex gap-2">
              <strong>ADDRESS:</strong>
              <p>{{ $order->shipping->address }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Zila:</strong>
              <p>{{ $order->shipping->zilla ?? 'N\A' }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Thana:</strong>
              <p>{{ $order->shipping->thana ?? 'N\A'}}</p>
            </div>
          </div>
        </div>
        <div class="col-lg-4">
          <div class="quicktech order-summary">
            <h3>ORDER SUMMARY</h3>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Order Date:</strong>
              <p>{{ \Carbon\Carbon::parse($order->created_at)->format('F d, Y') }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Order Time:</strong>
              <p>12:19 pm</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Sub Total:</strong>
              {{-- <p>৳ {{ $sale_price * $qty }}</p> --}}
              <p>৳ {{ ($order->amount - $order->shipping_charge) + $order->discount }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Discount:</strong>
              <p>৳ {{ $order->discount }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Delivery Fee:</strong>
              <p>৳ {{ $order->shipping_charge  }}</p>
            </div>
          </div>
        </div>
      </div>
      <div class="quicktech total">
        <h2>TOTAL: ৳ {{ $order->amount }}</h2>
      </div>
    </div>
  </div>
  </div>
</section>
<!-- order details -->
@endsection
<script>
    window.dataLayer = window.dataLayer || [];
    dataLayer.push({
        'event': 'purchase',
        'ecommerce': {
            'checkout': {
                'products': {!! json_encode($order_details->map(function($item) {
                    return [
                        'id' => (string) $item->product_id, 
                        'name' => $item->product_name, 
                        'price' => (string) $item->sale_price, 
                        'quantity' => (string) $item->qty, 
                        'size' => '', // Add size if available
                        'color' => $item->product_color ?? ''
                    ];
                })->values()) !!}
            }
        }
    });
</script>
