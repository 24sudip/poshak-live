@extends('frontEnd.layouts.master')
@section('title','Customer Order Details')
@section('content')

<!-- order details -->
<section id="quicktech-orderdetails" class="pt-100">
  <div class="container">
    <div class="row quicktech-bg mt-5">
      <div class="col-lg-12">
        <div class="quicktech order-header">
          {{-- <h2>Order Number : <span class="order-number">#{{ $order_details->order_id }}</span> --}}
          <h2>Invoice Number : <span class="order-number">#{{ $order_details->order->invoice_id }}</span>
          </h2>
          <h2>Status : <span class="order-status">{{ $order_details->order->status->name }}</span>
          </h2>
        </div>
        <div class="quicktech order-details">
          <table class="quicktech order-items">
            <thead>
              <tr>
                <th>IMAGE</th>
                <th>ITEMS</th>
                <th>QTY</th>
                <th>PRICE</th>
                <th>TOTAL PRICE</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td>
                  <img class="order-detail-img" src="{{ asset($order_details->image->image) }}" alt="Product Image">
                </td>
                <td>{{ $order_details->product_name }}</td>
                <td>x{{ $order_details->qty }}</td>
                <td>৳{{ $order_details->sale_price }}</td>
                <td>৳{{ $order_details->sale_price * $order_details->qty }}</td>
              </tr>
            </tbody>
          </table>
          <div class="quicktech customer-details">
            <h3>CUSTOMER & ORDER DETAILS</h3>
            <table>
              <tr>
                <td>Customer Name:</td>
                <td>{{ $order_details->order->shipping->name }}</td>
              </tr>
              <tr>
                <td>Phone Number:</td>
                <td>{{ $order_details->order->shipping->phone }}</td>
              </tr>
              <tr>
                <td>Email Address:</td>
                <td>{{ $order_details->order->shipping->email }}</td>
              </tr>
              <tr>
                <td>Delivery Type:</td>
                <td>{{ $order_details->order->shipping->area }}</td>
              </tr>
              <tr>
                <td>Payment Method:</td>
                <td>{{ $order_details->order->payment->payment_method }}</td>
              </tr>
              <tr>
                <td>Note:</td>
                <td>{{ $order_details->order->note ?? 'N/A' }}</td>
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
              <p>{{ $order_details->order->shipping->address }}</p>
            </div>
            {{-- <div class="quicktech-ad d-flex gap-2">
              <strong>Area:</strong>
              <p>Bholahat</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>City:</strong>
              <p>Chapainawabganj</p>
            </div> --}}
          </div>
        </div>
        <div class="col-lg-4">
          <div class="quicktech order-summary">
            <h3>ORDER SUMMARY</h3>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Order Date:</strong>
              <p>{{ \Carbon\Carbon::parse($order_details->order->created_at)->format('F d, Y') }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Order Time:</strong>
              <p>12:19 pm</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Sub Total:</strong>
              <p>৳ {{ $order_details->sale_price * $order_details->qty }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Discount:</strong>
              <p>৳ {{ $order_details->order->discount }}</p>
            </div>
            <div class="quicktech-ad d-flex gap-2">
              <strong>Delivery Fee:</strong>
              <p>৳ {{ $order_details->order->shipping_charge  }}</p>
            </div>
          </div>
        </div>
      </div>
      <div class="quicktech total">
        <h2>TOTAL: ৳ {{ $order_details->order->amount }}</h2>
      </div>
    </div>
  </div>
  </div>
</section>
<!-- order details -->

@endsection
