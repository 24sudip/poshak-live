<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Print</title>

    <link rel="stylesheet" href="{{asset('public/frontEnd/css/bootstrap.min.css')}}" />
    <link rel="stylesheet" href="{{asset('public/frontEnd/css/all.min.css')}}" />
</head>
<body>
    <style>
        .customer-invoice {
            /*page-break-before: always;*/
        }
        .invoice-innter {
            page-break-inside: avoid;
        }
        body{
            background:#F1F2F5
        }
        .customer-invoice {
            margin: 25px 0;
        }
        .invoice_btn{
            margin-bottom: 15px;
        }
        p{
            margin:0;
        }
        td{
            font-size: 16px;
        }
        @page { 
            margin:0px;
        }
        @media print {
            .invoice_btn{
                margin-bottom: 0 !important;
            }
            td{
                font-size: 18px;
            }
            p{
                margin:0;
            }
            header,footer,.no-print,.left-side-menu,.navbar-custom {
                display: none !important;
            }
        }
</style>
<div class="container">
    <div class="row">
        <div class="col-sm-12 mt-3 text-center">
            <button onclick="printFunction()"class="no-print btn btn-xs btn-success waves-effect waves-light"><i class="fa fa-print"></i></button>
        </div>
    </div>
</div>
<section class="customer-invoice ">
    <div class="col-md-6 mx-auto">
        <div class="row">
            @foreach($orders as $order)
            <div class="col-sm-6 mt-3">
                <div class="invoice-innter" style="margin: 5px auto;background: #fff;overflow: hidden;padding: 5px;">
                    
                    <div class="d-flex justify-content-between my-2">
                        <div>
                            <img src="{{asset($generalsetting->white_logo)}}" width="120px" alt="">
                        </div>
                        <div>
                            ID: #{{$order->invoice_id}}
                        </div>
                    </div>
                    
                    <div class="card p-2 text-truncate border-3 border-dark">
                        Name: {{$order->shipping?$order->shipping->name:''}} <br>
                        Phone: {{$order->shipping?$order->shipping->phone:''}} <br>
                        Address: {{$order->shipping?$order->shipping->address:''}}
                    </div>
                    
                    <div class="card py-1">
                        <table>
                            @foreach($order->orderdetails as $key=>$value)
                                <tr>
                                    <td>{{$loop->iteration}}. </td>
                                    <td>{{$value->product_name}} </td>
                                    <td>{{$value->qty}}</td>
                                </tr>
                            @endforeach
                        </table>
                    </div>
                    
                    <table class="table-bordered my-2 table border-3 border-dark">
                        <tr>
                            <td><strong>Final Total</strong></td>
                            <td><strong>৳{{$order->amount}}</strong></td>
                        </tr>
                    </table>
                    
                    <div class="d-flex justify-content-between">
                        <div>{{$order->created_at->format('d-m-y')}}</div>
                        <div><img src="{{asset($generalsetting->white_logo)}}" width="120px" alt=""></div>
                    </div>
                    
                </div>
            </div>
            @endforeach
        </div>
    </div>
</section>
<script>
    function printFunction() {
        window.print();
    }
</script>

</body>
</html>
