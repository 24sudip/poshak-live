@extends('frontEnd.layouts.master')
@section('title','Order Success')
@section('content')

<style>
    @media print {
    .invoice-innter{
        transform: scale(0.9);
        margin-left: -220px !important;
    }
    .invoice_btn{
        margin-bottom: 0 !important;
    }
    td{
        font-size: 18px;
    }
    p{
        margin:0;
    }
    .noprint{
        display: none;
    }
    header,footer,.no-print,.left-side-menu,.navbar-custom {
      display: none !important;
    }
  }
</style>
<section class="customer-section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-sm-8">
                <div class="success-img noprint">
                    <img src="{{asset('public/frontEnd/images/order-success.png')}}" alt="">
                </div>
                <div class="success-title noprint">
                    
                    @php $company_contact = App\Models\Contact::first(); @endphp
                    <h2>
                        সফলভাবে আপনার অর্ডারটি কনফার্ম করা হয়েছে !
                        <br>
                        ঢাকা সিটিতে ২/৩ দিনে সিটির বাইরের ৩/৪ দিনের মধ্যে ডেলিভারি পাবেন ধন্যবাদ !
                        <br>
                        বিস্তারিত জানতে ফোন করুন {{$company_contact->phone ?? ''}}
                        <!--01716737436-->
                        
                    </h2>
                    
                    
                    <div class="bg-light">
                       <div class="container">
                            <div class="row">
                            <div class="col-6 col-sm-6 col-md-3 col-lg-3" style="border: 1px solid #ffffff">
                                <p>Invoice ID : <br><strong>#{{$order->invoice_id}}</strong></p>
                            </div>
                            <div class="col-6 col-sm-6 col-md-3 col-lg-3" style="border: 1px solid #ffffff">
                                <p>Invoice Date: <br><strong>{{$order->created_at->format('d-m-y')}}</strong></p>
                            </div>
                            <div class="col-6 col-sm-6 col-md-3 col-lg-3" style="border: 1px solid #ffffff">
                                <p>Phone Number:<br> <strong>{{$order->shipping?$order->shipping->phone:''}}</strong></p>
                            </div>
                            <div class="col-6 col-sm-6 col-md-3 col-lg-3" style="border: 1px solid #ffffff">
                                <p>Total : <br> <strong>৳{{$order->amount}}</strong></p> 
                            </div>
                            <div class="col-12" style="border: 1px solid #ffffff">
                                <p>
                                    Payment Method <br>
                                    <strong>{{$order->payment?$order->payment->payment_method:''}}</strong>
                                </p>
                            </div>
                        </div>
                       </div>
                    </div><!--Design end bg-light -->
                </div>
                
                <div class="d-flex noprint mx-auto my-3">
                    <button onclick="printFunction()" class="no-print invoice_btn mx-2"><i class="fa fa-print"></i></button>
                    <button onclick="printFunction()" class="no-print invoice_btn mx-2"><i class="fa fa-download"></i></button>
                </div>

                <!--<h5 class="my-3">Your Order Details</h5>-->
                <!--<div class="success-table">-->
                <!--    <table class="table table-bordered">-->
                <!--        <tbody>-->
                <!--            <tr>-->
                <!--                <td colspan="2">-->
                <!--                    <p>Invoice ID</p>-->
                <!--                    <p><strong># {{$order->invoice_id}}</strong></p>-->
                <!--                </td>-->
                <!--                <td colspan="2">-->
                <!--                    <p>Phone</p>-->
                <!--                    <p><strong>{{$order->shipping?$order->shipping->phone:''}}</strong></p>-->
                <!--                </td>-->
                <!--                <td colspan="2">-->
                <!--                    <p>Date</p>-->
                <!--                    <p><strong>{{$order->created_at->format('d-m-y')}}</strong></p>-->
                <!--                </td>-->
                <!--            </tr>-->
                <!--            <tr>-->
                <!--                <td colspan="3">-->
                <!--                    <p>Total</p>-->
                <!--                    <p><strong>৳ {{$order->amount}}</strong></p>-->
                <!--                </td>-->
                <!--                <td colspan="3">-->
                <!--                    <p>Payment Method</p>-->
                <!--                    <p><strong>Cash On Delivery</strong></p>-->
                <!--                </td>-->
                <!--            </tr>-->
                <!--        </tbody>-->
                <!--    </table>-->
                <!--</div>-->
                <!-- success table -->
                <!--<h5 class="my-4">Pay with cash upon delivery</h5>-->
                <!--<div class="success-table">-->
                <!--    <h6 class="mb-3">Order Delivery</h6>-->
                <!--    <table class="table table-bordered">-->
                <!--        <thead>-->
                <!--            <tr>-->
                <!--                <th>Product</th>-->
                <!--                <th>Total</th>-->
                <!--            </tr>-->
                <!--        </thead>-->
                <!--        <tbody>-->
                <!--            @foreach($order->orderdetails as $key=>$value)-->
                <!--            <tr>-->
                <!--                <td>-->
                <!--                    <p>{{$value->product_name}} x {{$value->qty}} @if($value->product_color) <span>(color: {{$value->product_color}})</span>@endif </p>-->
                <!--                </td>-->
                <!--                <td><p><strong>৳ {{$value->sale_price}}</strong></p></td>-->
                <!--            </tr>-->
                <!--            @endforeach-->
                <!--            <tr>-->
                <!--                <th  class="text-end px-4">Net Total</th>-->
                <!--                <td><strong id="net_total">৳{{$order->amount-$order->shipping_charge}}</strong></td>-->
                <!--            </tr>-->
                <!--            <tr>-->
                <!--                <th  class="text-end px-4">Shipping Cost</th>-->
                <!--                <td>-->
                <!--                    <strong id="cart_shipping_cost">৳{{$order->shipping_charge}}</strong>-->
                <!--                </td>-->
                <!--            </tr>-->
                <!--            <tr>-->
                <!--                <th  class="text-end px-4">Grand Total</th>-->
                <!--                <td>-->
                <!--                    <strong id="grand_total">৳{{$order->amount}}</strong>-->
                <!--                </td>-->
                <!--            </tr>-->
                <!--        </tbody>-->
                <!--    </table>-->
                <!--    <table class="table table-bordered">-->
                <!--        <tbody>-->
                <!--            <tr>-->
                <!--                <td>-->
                <!--                    <h5 class="my-4">Billing Address</h5>-->
                <!--                    <p>{{$order->shipping?$order->shipping->name:''}}</p>-->
                <!--                    <p>{{$order->shipping?$order->shipping->phone:''}}</p>-->
                <!--                    <p>{{$order->shipping?$order->shipping->address:''}}</p>-->
                <!--                    <p>{{$order->shipping?$order->shipping->area:''}}</p>-->
                <!--                </td>-->
                <!--            </tr>-->
                <!--        </tbody>-->
                <!--    </table>-->
                <!--</div>-->
                <div class="invoice-innter justify-content-center" style="width:760px;margin: 0 auto;background: #fff;overflow: hidden;padding: 30px;padding-top: 0;">
                    <table style="width:100%">
                        <tr>
                            <td style="width: 40%; float: left; padding-top: 15px;">
                                <img src="{{asset($generalsetting->white_logo)}}" width="190px" style="margin-top:25px !important" alt="">
                                <p style="font-size: 14px; color: #222; margin: 20px 0;"><strong>Payment Method:</strong> <span style="text-transform: uppercase;">{{$order->payment?$order->payment->payment_method:''}}</span></p>
                                <div class="invoice_form">
                                    <p style="font-size:16px;line-height:1.8;color:#222"><strong>Invoice From:</strong></p>
                                    <p style="font-size:16px;line-height:1.8;color:#222">{{$generalsetting->name}}</p>
                                    <p style="font-size:16px;line-height:1.8;color:#222">{{$contact->phone}}</p>
                                    <p style="font-size:16px;line-height:1.8;color:#222">{{$contact->email}}</p>
                                    <p style="font-size:16px;line-height:1.8;color:#222">{{$contact->address}}</p>
                                </div>
                            </td>
                            <td  style="width:60%;float: left;">
                                <div class="invoice-bar" style=" background: linear-gradient(to right, #3650a1, #714098); transform: skew(38deg); width: 100%; margin-left: 65px; padding: 20px 60px; ">
                                    <p style="font-size: 30px; color: #fff; transform: skew(-38deg); text-transform: uppercase; text-align: right; font-weight: bold;">Invoice </p>
                                </div>
                                <div class="invoice-bar" style="background: #fff; transform: skew(36deg); width: 72%; margin-left: 182px; padding: 12px 32px; margin-top: 6px;">
                                    <p style="font-size: 15px; color: #222;font-weight:bold; transform: skew(-36deg); text-align: right; padding-right: 18px">Invoice ID : <strong>#{{$order->invoice_id}}</strong></p>
                                    <p style="font-size: 15px; color: #222;font-weight:bold; transform: skew(-36deg); text-align: right; padding-right: 32px">Invoice Date: <strong>{{$order->created_at->format('d-m-y')}}</strong></span></p>
                                </div>
                                <div class="invoice_to" style="padding-top: 20px;">
                                    <p style="font-size:16px;line-height:1.8;color:#222;text-align: right;"><strong>Invoice To:</strong></p>
                                    <p style="font-size:16px;line-height:1.8;color:#222;text-align: right;">{{$order->shipping?$order->shipping->name:''}}</p>
                                    <p style="font-size:16px;line-height:1.8;color:#222;text-align: right;">{{$order->shipping?$order->shipping->phone:''}}</p>
                                    <p style="font-size:16px;line-height:1.8;color:#222;text-align: right;">{{$order->shipping?$order->shipping->address:''}}</p>
                                    <p style="font-size:16px;line-height:1.8;color:#222;text-align: right;">{{$order->shipping?$order->shipping->area:''}}</p>
                                </div>
                            </td>
                        </tr>
                    </table>
                    <table class="table" style="margin-top: 30px;margin-bottom: 0;">
                        <thead style="background: linear-gradient(to right, #3650a1, #714098); color: #fff;">
                            <tr>
                                <th>SL</th>
                                <th>Product</th>
                                <th>Color</th>
                                <th>Price</th>
                                <th>Qty</th>
                                <th>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach($order->orderdetails as $key=>$value)
                            <tr>
                                <td>{{$loop->iteration}}</td>
                                <td>{{$value->product_name}} </td>
                                <td> {{ $value->product_color }} </td>
                                <td>৳{{$value->sale_price}}</td>
                                <td>{{$value->qty}}</td>
                                <td>৳{{$value->sale_price*$value->qty}}</td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                    <div class="invoice-bottom">
                        
                        <table class="table" style="width: 300px; float: right;    margin-bottom: 30px;">
                            <tbody style="background:#f1f9f8">
                                <tr>
                                    <td><strong>SubTotal</strong></td>
                                    <td><strong>৳{{$order->orderdetails->sum('sale_price')}}</strong></td>
                                </tr>
                                <tr>
                                    <td><strong>Shipping(+)</strong></td>
                                    <td><strong>৳{{$order->shipping_charge}}</strong></td>
                                </tr>
                                <tr>
                                    <td><strong>Discount(-)</strong></td>
                                    <td><strong>৳{{$order->discount}}</strong></td>
                                </tr>
                                <tr style="background:linear-gradient(to right, #3650a1, #714098);color:#fff">
                                    <td><strong>Grand Total</strong></td>
                                    <td><strong>৳{{$order->amount}}</strong></td>
                                </tr>
                            </tbody>
                        </table>
                        <div class="terms-condition" style="overflow: hidden; width: 100%; text-align: center; padding: 20px 0; border-top: 1px solid #ddd;">
                            <h5 style="font-style: italic;"><a href="{{route('page',['slug'=>'terms-condition'])}}">Terms & Conditions</a></h5>
                            <p style="text-align: center; font-style: italic; font-size: 15px; margin-top: 10px;">* This is a computer generated invoice, does not require any signature.</p>
                        </div>
                    </div>
                </div>
                <!-- success table -->
                <a href="{{route('home')}}" class=" my-5 btn btn-primary noprint">Go To Home</a>
            </div>
        </div>
    </div>
</section>
<script>
    function printFunction() {
        window.print();
    }
    $(document).ready(function () {
        
        @php 
            $items = []; 
            
            foreach( $order->orderdetails as $key => $value ) {
            
                $items[] = [
                    'product_name'  => $value->product_name,
                    'product_color' => $value->product_color,
                    'sale_price'    => $value->sale_price,
                    'quantity'      => $value->qty,
                    'total'         => $value->sale_price*$value->qty
                ];
                
            }
            
        @endphp
        
        dataLayer.push({
            event :'Purchase', 
            ecommerce : {
              orderId : {{$order->id}},
              currency: 'BDT',
              subTotal : {{$order->orderdetails->sum('sale_price')}},
              shipping : {{$order->shipping_charge}},
              discount : {{$order->discount}},
              grandTotal : {{$order->amount}}
            }
        });
    });
</script>
@endsection


@push('script')
<script src="{{asset('public/frontEnd/')}}/js/parsley.min.js"></script>
<script src="{{asset('public/frontEnd/')}}/js/form-validation.init.js"></script>
@endpush