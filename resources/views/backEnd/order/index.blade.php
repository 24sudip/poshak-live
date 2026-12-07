@extends('backEnd.layouts.master')
@section('title',$order_status->name.' Order')
@section('content')

<style>
    .selected-row {
        background-color: #d1ecf1 !important;
    }
</style>

<div class="container-fluid">
    
    <!-- start page title -->
    <div class="row">
        <div class="col-12">
            <div class="page-title-box">
                <div class="page-title-right">
                    <a href="{{route('admin.order.create')}}" class="btn btn-danger rounded-pill"><i class="fe-shopping-cart"></i> Add New</a>
                </div>
                <h4 class="page-title">{{$order_status->name}} Order ({{$order_status->orders_count}})</h4>
            </div>
        </div>
    </div>       
    <!-- end page title --> 
   <div class="row order_page">
    <div class="col-12">
        <div class="card">
            <div class="card-body">
                <div class="row">
                    <div class="col-sm-8">
                        <ul class="action2-btn">
                            <li><a data-bs-toggle="modal" data-bs-target="#asignUser" class="btn rounded-pill btn-success"><i class="fe-plus"></i> Assign User</a></li>
                            <li><a data-bs-toggle="modal" data-bs-target="#changeStatus" class="btn rounded-pill btn-primary"><i class="fe-plus"></i> Change Status</a></li>
                           {{-- <li><a href="{{route('admin.order.bulk_destroy')}}" class="btn rounded-pill btn-danger order_delete"><i class="fe-plus"></i> Delete All</a></li> --}}
                            <li>
    <a href="{{ route('admin.order.bulk_destroy') }}"
     
       class="btn rounded-pill btn-danger order_delete">
        <i class="fe-plus"></i> Delete All
    </a>
</li>

<script>
// document.addEventListener('DOMContentLoaded', function () {

//     document.querySelectorAll('.order_delete').forEach(function (btn) {

//         btn.addEventListener('click', function (e) {
//             e.preventDefault(); // STOP default redirect

//             let url = this.getAttribute('href');

//             if (confirm("Are you sure you want to delete this?")) {
//                 // OK → go to URL
//                 window.location.href = url;
//             } 
//             // CANCEL → do nothing (delete is prevented)
//         });

//     });

// });
</script>
                            <li><a href="{{route('admin.order.order_print')}}" class="btn rounded-pill btn-info multi_order_print"><i class="fe-printer"></i> Print</a></li>
                            <li><a href="{{route('admin.bulk_courier')}}" class="btn rounded-pill btn-warning multi_order_courier"><i class="fe-truck"></i> Courier</a></li>
                            <li><button id="downloadCSV" class="btn rounded-pill btn-success">CSV</button></li>
                        </ul>
                        
                    </div>
<!--                    <script>-->
<!--document.addEventListener('DOMContentLoaded', function () {-->


<!--    document.querySelectorAll('.order_delete').forEach(function (btn) {-->
<!--        btn.addEventListener('click', function (e) {-->
<!--            e.preventDefault();-->
<!--            let url = this.getAttribute('href');-->

<!--            if (confirm("Are you sure you want to delete ALL selected orders?")) {-->
<!--                window.location.href = url;-->
<!--            }-->
<!--        });-->
<!--    });-->

<!--});-->
<!--</script>-->
                    <div class="col-sm-4">
                        <form class="custom_form">
                            <div class="form-group">
                                <input type="text" name="keyword" placeholder="Search">
                                <button class="btn  rounded-pill btn-info">Search</button>
                            </div>
                        </form>
                    </div>
                </div>
                <div class="table-responsive ">
                    <div class="modal fade" id="courierModal" tabindex="-1" aria-labelledby="courierModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="courierModalLabel">Courier Report</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <!--<table class="table table-bordered">-->
        <!--  <thead>-->
        <!--    <tr>-->
        <!--      <th>Logo</th>-->
        <!--      <th>Name</th>-->
        <!--      <th>Total Parcel</th>-->
        <!--      <th>Success</th>-->
        <!--      <th>Cancelled</th>-->
        <!--      <th>Success %</th>-->
        <!--    </tr>-->
        <!--  </thead>-->
        <!--  <tbody id="courierTableBody">-->
            <!-- Will be filled by JS -->
        <!--  </tbody>-->
        <!--</table>-->
        <div class="modal-body">
    <!-- Summary Cards -->
    <div class="row text-center mb-3" id="courierSummaryCards">
        <!-- Will be filled by JS -->
    </div>

    <div class="table-responsive">
        <table class="table table-bordered">
        <thead>
            <tr>
                <th>Logo</th>
                <th>Name</th>
                <th>Total Parcel</th>
                <th>Success</th>
                <th>Cancelled</th>
                <th>Success %</th>
            </tr>
        </thead>
        <tbody id="courierTableBody">
            <!-- Will be filled by JS -->
        </tbody>
    </table>
    </div>
    <hr>
<h5>Order History</h5>
<div class="table-responsive">
    <table class="table table-striped" id="orderHistoryTable">
    <thead>
        <tr>
            <th>Invoice ID</th>
            <th>Product</th>
            <th>Qty</th>
            <th>Price</th>
            <th>Status</th>
        </tr>
    </thead>
    <tbody></tbody>
</table>
</div>
</div>
      </div>
    </div>
  </div>
</div>
<script>
//     document.addEventListener('DOMContentLoaded', function () {
//     const courierModal = document.getElementById('courierModal');
//     courierModal.addEventListener('show.bs.modal', function (event) {
//         let button = event.relatedTarget;
//         let courierData = JSON.parse(button.getAttribute('data-courier'));

//         let tbody = courierModal.querySelector('#courierTableBody');
//         tbody.innerHTML = '';

//         for (let key in courierData) {
//             if (key !== 'summary') {
//                 let c = courierData[key];
//                 tbody.innerHTML += `
//                     <tr>
//                         <td><img src="${c.logo}" alt="${c.name}" width="50"></td>
//                         <td>${c.name}</td>
//                         <td>${c.total_parcel}</td>
//                         <td>${c.success_parcel}</td>
//                         <td>${c.cancelled_parcel}</td>
//                         <td>${c.success_ratio}%</td>
//                     </tr>
//                 `;
//             }
//         }
//     });
// });

// document.addEventListener('DOMContentLoaded', function () {
//     const courierModal = document.getElementById('courierModal');
//     courierModal.addEventListener('show.bs.modal', function (event) {
//         let button = event.relatedTarget;
//         let courierData = JSON.parse(button.getAttribute('data-courier'));

//         let tbody = courierModal.querySelector('#courierTableBody');
//         tbody.innerHTML = '';

//         let totalParcel = 0;
//         let totalSuccess = 0;
//         let totalCancelled = 0;

//         // First loop: Calculate totals
//         for (let key in courierData) {
//             if (key !== 'summary') {
//                 let c = courierData[key];
//                 totalParcel += c.total_parcel;
//                 totalSuccess += c.success_parcel;
//                 totalCancelled += c.cancelled_parcel;
//             }
//         }

//         let totalSuccessRatio = totalParcel > 0 ? ((totalSuccess / totalParcel) * 100).toFixed(2) : 0;

//         // Add TOTAL row first
//         tbody.innerHTML += `
//             <tr class="fw-bold table-secondary">
//                 <td colspan="2">TOTAL</td>
//                 <td>${totalParcel}</td>
//                 <td>${totalSuccess}</td>
//                 <td>${totalCancelled}</td>
//                 <td>${totalSuccessRatio}%</td>
//             </tr>
//         `;

//         // Second loop: Add individual couriers
//         for (let key in courierData) {
//             if (key !== 'summary') {
//                 let c = courierData[key];
//                 tbody.innerHTML += `
//                     <tr>
//                         <td><img src="${c.logo}" alt="${c.name}" width="50"></td>
//                         <td>${c.name}</td>
//                         <td>${c.total_parcel}</td>
//                         <td>${c.success_parcel}</td>
//                         <td>${c.cancelled_parcel}</td>
//                         <td>${c.success_ratio}%</td>
//                     </tr>
//                 `;
//             }
//         }
//     });
// });

// proper working codeee
document.addEventListener('DOMContentLoaded', function () {
    const courierModal = document.getElementById('courierModal');

    courierModal.addEventListener('show.bs.modal', function (event) {
        let button = event.relatedTarget;
        let courierData = JSON.parse(button.getAttribute('data-courier'));

        let tbody = courierModal.querySelector('#courierTableBody');
        let summaryDiv = courierModal.querySelector('#courierSummaryCards');
        tbody.innerHTML = '';
        summaryDiv.innerHTML = '';

        let totalParcel = 0;
        let totalSuccess = 0;
        let totalCancelled = 0;

        // Calculate totals
        for (let key in courierData) {
            if (key !== 'summary') {
                let c = courierData[key];
                totalParcel += c.total_parcel;
                totalSuccess += c.success_parcel;
                totalCancelled += c.cancelled_parcel;
            }
        }

        let totalSuccessRatio = totalParcel > 0 ? ((totalSuccess / totalParcel) * 100).toFixed(2) : 0;

        // Render summary cards
        summaryDiv.innerHTML = `
            <div class="col-md-3">
                <div class="card border-primary shadow-sm">
                    <div class="card-body">
                        <h6 class="text-primary">Total Parcels</h6>
                        <h4 class="fw-bold">${totalParcel}</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card border-success shadow-sm">
                    <div class="card-body">
                        <h6 class="text-success">Delivered</h6>
                        <h4 class="fw-bold">${totalSuccess}</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card border-danger shadow-sm">
                    <div class="card-body">
                        <h6 class="text-danger">Returned</h6>
                        <h4 class="fw-bold">${totalCancelled}</h4>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card border-info shadow-sm">
                    <div class="card-body">
                        <h6 class="text-info">Success Rate</h6>
                        <h4 class="fw-bold">${totalSuccessRatio}%</h4>
                    </div>
                </div>
            </div>
        `;

        // Add individual couriers
        for (let key in courierData) {
            if (key !== 'summary') {
                let c = courierData[key];
                tbody.innerHTML += `
                    <tr>
                        <td><img src="${c.logo}" alt="${c.name}" width="50"></td>
                        <td>${c.name}</td>
                        <td>${c.total_parcel}</td>
                        <td>${c.success_parcel}</td>
                        <td>${c.cancelled_parcel}</td>
                        <td>${c.success_ratio}%</td>
                    </tr>
                `;
            }
        }
    });
});
document.addEventListener('DOMContentLoaded', function () {
    const courierModal = document.getElementById('courierModal');

    courierModal.addEventListener('show.bs.modal', function (event) {
        let button = event.relatedTarget;
        let courierData = JSON.parse(button.getAttribute('data-courier'));
        let phone = button.getAttribute('data-phone');

        let tbody = courierModal.querySelector('#courierTableBody');
        let summaryDiv = courierModal.querySelector('#courierSummaryCards');
        let historyTable = courierModal.querySelector('#orderHistoryTable tbody');

        tbody.innerHTML = '';
        summaryDiv.innerHTML = '';
        historyTable.innerHTML = '';

        let totalParcel = 0;
        let totalSuccess = 0;
        let totalCancelled = 0;

        // Calculate totals
        for (let key in courierData) {
            if (key !== 'summary') {
                let c = courierData[key];
                totalParcel += c.total_parcel;
                totalSuccess += c.success_parcel;
                totalCancelled += c.cancelled_parcel;
            }
        }

        let totalSuccessRatio = totalParcel > 0 ? ((totalSuccess / totalParcel) * 100).toFixed(2) : 0;

        // Summary Cards
        summaryDiv.innerHTML = `
            <div class="col-md-3"><div class="card border-primary shadow-sm"><div class="card-body">
                <h6 class="text-primary">Total Parcels</h6><h4 class="fw-bold">${totalParcel}</h4>
            </div></div></div>
            <div class="col-md-3"><div class="card border-success shadow-sm"><div class="card-body">
                <h6 class="text-success">Delivered</h6><h4 class="fw-bold">${totalSuccess}</h4>
            </div></div></div>
            <div class="col-md-3"><div class="card border-danger shadow-sm"><div class="card-body">
                <h6 class="text-danger">Returned</h6><h4 class="fw-bold">${totalCancelled}</h4>
            </div></div></div>
            <div class="col-md-3"><div class="card border-info shadow-sm"><div class="card-body">
                <h6 class="text-info">Success Rate</h6><h4 class="fw-bold">${totalSuccessRatio}%</h4>
            </div></div></div>
        `;

        // Courier Table
        for (let key in courierData) {
            if (key !== 'summary') {
                let c = courierData[key];
                tbody.innerHTML += `
                    <tr>
                        <td><img src="${c.logo}" alt="${c.name}" width="50"></td>
                        <td>${c.name}</td>
                        <td>${c.total_parcel}</td>
                        <td>${c.success_parcel}</td>
                        <td>${c.cancelled_parcel}</td>
                        <td>${c.success_ratio}%</td>
                    </tr>
                `;
            }
        }

        // Fetch Order History by phone
        if (phone) {
            fetch(`/admin/order-history/${phone}`)
                .then(res => res.json())
                .then(data => {
                    if (data.length) {
                        data.forEach(row => {
                            historyTable.innerHTML += `
                                <tr>
                                    <td>${row.invoice_id}</td>
                                    <td>${row.product_name}</td>
                                    <td>${row.qty}</td>
                                    <td>${row.price}</td>
                                    <td>${row.status}</td>
                                </tr>
                            `;
                        });
                    } else {
                        historyTable.innerHTML = `<tr><td colspan="5" class="text-center text-muted">No history found</td></tr>`;
                    }
                });
        }
    });
});
</script>
                <table id="datatable-buttons" class="table table-striped   w-100">
                    <thead>
                        <tr>
                            <th style="width:2%"><div class="form-check"><label class="form-check-label"><input type="checkbox" class="form-check-input checkall" value=""></label>
                            <th style="width:2%">SL</th>
                                    </div></th>
                                   
                            <th style="width:8%">Action</th>
                            <th style="width:8%">Invoice</th>
                             <th style="width:8%">ConsignmentId</th>
                            <th style="width:10%">Date</th>
                            <th style="width:10%">Name</th>
                            <th style="width:10%">Phone</th>
                            <th style="width:10%">Order Details</th>
                            <th style="width:10%">Order Note</th>
                            {{--<th style="width:10%">Assign</th>
                            
                            <th style="width:10%">Purchase</th> --}}
                            <th style="width:10%">Amount</th>
                            <th style="width:10%">Status</th>
                        </tr>
                    </thead>
                
                
                    <tbody>
                        @foreach($show_data as $key=>$value)
                        <tr>
                            <td><input type="checkbox" class="checkbox" value="{{$value->id}}"></td>
                            <td>{{$loop->iteration}}</td>
                            
                            <td>
                                <div class="button-list custom-btn-list">   
                                    <a href="{{route('admin.order.invoice',['invoice_id'=>$value->invoice_id])}}" title="Invoice"><i class="fe-eye"></i></a>
                                    <a href="{{route('admin.order.process',['invoice_id'=>$value->invoice_id])}}" title="Process"><i class="fe-settings"></i></a>
                                   {{-- <a href="{{route('admin.order.edit',['invoice_id'=>$value->invoice_id])}}" title="Edit"><i class="fe-edit"></i></a>  --}}
                                    
                                    <!-- Inside your loop -->

                                    <form method="post" action="{{route('admin.order.destroy')}}" class="d-inline">        
                                        @csrf
                                    <input type="hidden" value="{{$value->id}}" name="id">
                                    <button type="submit" title="Delete" class="delete-confirm"><i class="fe-trash-2"></i></button></form>
                                </div>
                            </td>
                            <td>{{$value->invoice_id}}
                            
                            
                            <br> Ip : {{$value->customer_ip}}
                            
                            </td>
                             <td>{{$value->consignment_id}}
                            
                            
                          
                            
                            </td>
                            <td>{{date('d-m-Y', strtotime($value->updated_at))}}<br> {{date('h:i:s a', strtotime($value->updated_at))}}</td>
                            
                            <td><strong>{{$value->shipping?$value->shipping->name:''}}
                            
                             @php
            $totalParcelCount = 0;
            if (!empty($value->courier_full)) {
                foreach ($value->courier_full as $key => $courier) {
                    if ($key !== 'summary' && isset($courier['total_parcel'])) {
                        $totalParcelCount += $courier['total_parcel'];
                    }
                }
            }
        @endphp

        @if($totalParcelCount > 1)
            <span class="badge bg-warning text-dark">Return Customer</span>
        @endif
                            
                            </strong><p>{{$value->shipping?$value->shipping->address:''}}</p></td>
                            <td>{{$value->shipping?$value->shipping->phone:''}} 
                            
                            {{-- @if(!empty($value->courier_summary))
        <span 
            class="badge bg-info cursor-pointer"
            data-bs-toggle="modal" 
            data-bs-target="#courierModal"
            data-courier="{{ json_encode($value->courier_full) }}"
        >
            {{ $value->courier_summary['success_ratio'] }}%
        </span>
    @endif--}}
    @if(!empty($value->courier_summary))
    <span 
        class="badge bg-info cursor-pointer"
        data-bs-toggle="modal" 
        data-bs-target="#courierModal"
        data-courier="{{ json_encode($value->courier_full) }}"
        data-phone="{{ $value->shipping ? $value->shipping->phone : '' }}"
    >
        {{ $value->courier_summary['success_ratio'] }}%
    </span>
@endif
    
    </td>
                            <td>
                                @foreach($value->orderdetails as $details)
                                    <div class="d-flex border p-1">
                                        <span>{{ $details->product_name }}</span>
                                        <span class="badge bg-primary mb-auto ms-2">{{ $details->qty }}</span>
                                    </div>
                                @endforeach
                            </td>
                            <td>{{$value->note}} <br> <span class="badge bg-success">{{ $value->admin_note }}</span> </td>
                            {{--<td>{{$value->user?$value->user->name:''}}</td>
                            
                            <td>
                                @php
                                    $purchaseTotal = App\Models\OrderDetails::where('order_id', $value->id)->sum('purchase_price');
                                @endphp
                                {{ $purchaseTotal }}
                            </td> --}}
                            <td>৳{{$value->amount}}</td>
                            <td>{{$value->status?$value->status->name:''}}</td>
                            
                        </tr>
                        @endforeach
                    </tbody>
                </table>
                </div>
                <div class="custom-paginate">
                    {{$show_data->links('pagination::bootstrap-4')}}
                </div>
            </div> <!-- end card body-->
           
        </div> <!-- end card -->
    </div><!-- end col-->
   </div>
</div>
<!-- Assign User End -->
<div class="modal fade" id="asignUser" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Assign User</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form action="{{route('admin.order.assign')}}" id="order_assign">
      <div class="modal-body">
        <div class="form-group">
            <select name="user_id" id="user_id" class="form-control">
                <option value="">Select..</option>
                @foreach($users as $key=>$value)
                <option value="{{$value->id}}">{{$value->name}}</option>
                @endforeach
            </select>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        <button type="submit" class="btn btn-success">Submit</button>
      </div>
      </form>
    </div>
  </div>
</div>
<!-- Assign User End-->

<!-- Assign User End -->
<div class="modal fade" id="changeStatus" tabindex="-1">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title">Assign User</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form action="{{route('admin.order.status')}}" id="order_status_form">
      <div class="modal-body">
        <div class="form-group">
            <select name="order_status" id="order_status" class="form-control">
                <option value="">Select..</option>
                @foreach($orderstatus as $key=>$value)
                <option value="{{$value->id}}">{{$value->name}}</option>
                @endforeach
            </select>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        <button type="submit" class="btn btn-success">Submit</button>
      </div>
      </form>
    </div>
  </div>
</div>
<!-- Assign User End-->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
$(document).ready(function(){
    $(".checkall").on('change',function(){
      $(".checkbox").prop('checked',$(this).is(":checked"));
    });

    // order assign
    $(document).on('submit', 'form#order_assign', function(e){
        e.preventDefault();
        var url = $(this).attr('action');
        var method = $(this).attr('method');
        let user_id=$(document).find('select#user_id').val();
    
        var order = $('input.checkbox:checked').map(function(){
          return $(this).val();
        });
        var order_ids=order.get();
        
        if(order_ids.length ==0){
            toastr.error('Please Select An Order First !');
            return ;
        }
        
        $.ajax({
           type:'GET',
           url:url,
           data:{user_id,order_ids},
           success:function(res){
               if(res.status=='success'){
                toastr.success(res.message);
                window.location.reload();
                
            }else{
                toastr.error('Failed something wrong');
            }
           }
        });
    
    });

    // order status change 
    $(document).on('submit', 'form#order_status_form', function(e){
        e.preventDefault();
        var url = $(this).attr('action');
        var method = $(this).attr('method');
        let order_status=$(document).find('select#order_status').val();
    
        var order = $('input.checkbox:checked').map(function(){
          return $(this).val();
        });
        var order_ids=order.get();
        
        if(order_ids.length ==0){
            toastr.error('Please Select An Order First !');
            return ;
        }
        
        $.ajax({
           type:'GET',
           url:url,
           data:{order_status,order_ids},
           success:function(res){
               if(res.status=='success'){
                toastr.success(res.message);
                window.location.reload();
                
            }else{
                toastr.error('Failed something wrong');
            }
           }
        });
    
    });
    // order delete
    // $(document).on('click', '.order_delete', function(e){
    //     e.preventDefault();
    //     var url = $(this).attr('href');
    //     var order = $('input.checkbox:checked').map(function(){
    //       return $(this).val();
    //     });
    //     var order_ids=order.get();
        
    //     if(order_ids.length ==0){
    //         toastr.error('Please Select An Order First !');
    //         return ;
    //     }
        
    //     $.ajax({
    //       type:'GET',
    //       url:url,
    //       data:{order_ids},
    //       success:function(res){
    //           if(res.status=='success'){
    //             toastr.success(res.message);
    //             window.location.reload();
                
    //         }else{
    //             toastr.error('Failed something wrong');
    //         }
    //       }
    //     });
    
    // });
    
    
    $(document).on('click', '.order_delete', function(e){
    e.preventDefault();

    if(!confirm("Are you sure you want to delete the selected orders?")) {
        return; // stop delete
    }

    var url = $(this).attr('href');

    var order_ids = $('input.checkbox:checked')
                        .map(function(){ return $(this).val(); })
                        .get();

    if(order_ids.length == 0){
        toastr.error('Please Select An Order First !');
        return;
    }

    $.ajax({
       type:'GET',
       url:url,
       data:{order_ids},
       success:function(res){
           if(res.status=='success'){
                toastr.success(res.message);
                window.location.reload();
           }
       }
    });

});
    
    // multiple print
    $(document).on('click', '.multi_order_print', function(e){
        e.preventDefault();
        var url = $(this).attr('href');
        var order = $('input.checkbox:checked').map(function(){
          return $(this).val();
        });
        var order_ids=order.get();
        
        if(order_ids.length ==0){
            toastr.error('Please Select Atleast One Order!');
            return ;
        }
        $.ajax({
           type:'GET',
           url,
           data:{order_ids},
           success:function(res){
               if(res.status=='success'){
                   console.log(res.items, res.info);                          
                   var myWindow = window.open("", "_blank");                   
                   myWindow.document.write(res.view);
            }else{
                toastr.error('Failed something wrong');
            }
           }
        });
    });
    // multiple courier
    // $(document).on('click', '.multi_order_courier', function(e){
    //     e.preventDefault();
        
    //     var confirmation = confirm('Are you sure you want to process selected orders?');
    //     if(!confirmation) return false;
        
    //     var url = $(this).attr('href');
    //     var order = $('input.checkbox:checked').map(function(){
    //       return $(this).val();
    //     });
    //     var order_ids=order.get();
        
    //     if(order_ids.length ==0){
    //         toastr.error('Please Select An Order First !');
    //         return ;
    //     }
    //     var status = 5;

    //     $.ajax({
    //       type: 'POST',
    // url: url,
    // data: { order_ids, _token: '{{ csrf_token() }}' },
    //       success: function (res) {
    //             console.log('Response:', res); // Log the response to the console
        
    //             if (res.status == 'success') {
    //                 toastr.success(res.message);
    //                 console.log('Success! Reloading...');
    //                 window.location.reload();
    //             } else {
    //                 toastr.error('Failed, something went wrong');
    //                 console.log('Error:', res.message); // Log the error message to the console
    //             }
    //         },
    //         error: function (xhr, status, error) {
    //             console.error('AJAX Error:', status, error); // Log AJAX errors to the console
    //         }
    //     });
    
    // });
    

toastr.options = {
    "closeButton": true,
    "debug": false,
    "newestOnTop": true,
    "progressBar": true,
    "positionClass": "toast-top-right",
    "preventDuplicates": false,
    "onclick": null,
    "showDuration": "300",
    "hideDuration": "1000",
    "timeOut": "10000",          // ⏱️ increased to 10 seconds
    "extendedTimeOut": "5000",   // ⏱️ extended show time
    "showEasing": "swing",
    "hideEasing": "linear",
    "showMethod": "fadeIn",
    "hideMethod": "fadeOut"
};

$(document).on('click', '.multi_order_courier', function(e){
    e.preventDefault();

    var confirmation = confirm('Are you sure you want to process selected orders?');
    if(!confirmation) return false;

    var url = $(this).attr('href');
    var order = $('input.checkbox:checked').map(function(){
        return $(this).val();
    });
    var order_ids = order.get();

    if(order_ids.length === 0){
        toastr.error('Please Select An Order First !');
        return;
    }

    $.ajax({
        type: 'POST',
        url: url,
        data: { order_ids, _token: '{{ csrf_token() }}' },
        beforeSend: function(){
            toastr.info('⏳ Processing courier orders... Please wait.');
            console.log('Sending AJAX request to:', url);
            console.log('Order IDs:', order_ids);
        },
        success: function (res) {
            console.group('📦 Bulk Courier Response');
            console.log('Full Response:', res);
            console.groupEnd();

            if (res.status === 'success') {
                toastr.success(res.message);

                if (res.report && res.report.length > 0) {
                    console.table(res.report);
                    toastr.info('Check console for detailed courier results.');
                }

                // delay reload a bit to let user see toast
                setTimeout(() => window.location.reload(), 2500);
            } else {
                toastr.error('Failed: ' + (res.message || 'Something went wrong.'));
                console.error('❌ Courier Error:', res.message, res);
            }
        },
        error: function (xhr, status, error) {
            toastr.error('⚠️ AJAX request failed: ' + error);
            console.error('AJAX Error:', {
                status: status,
                error: error,
                response: xhr.responseText
            });
        }
    });
});


})
</script>


<script>
    $(document).ready(function () {
        $('#downloadCSV').on('click', function () {
            let csv = [];

            // Extract headers: skip index 0 (checkbox) and index 2 (Action)
            const headers = [];
            $('#datatable-buttons thead th').each(function (index) {
                if (index !== 0 && index !== 2) {
                    headers.push($(this).text().trim());
                }
            });
            csv.push(headers.join(','));

            // Loop through checked rows only
            $('#datatable-buttons tbody tr').each(function () {
                const checkbox = $(this).find('input.checkbox');
                if (checkbox.is(':checked')) {
                    const rowData = [];
                    $(this).find('td').each(function (index) {
                        if (index !== 0 && index !== 2) {
                            let cellText = $(this).text().trim().replace(/\s+/g, ' ');
                            cellText = '"' + cellText.replace(/"/g, '""') + '"';
                            rowData.push(cellText);
                        }
                    });
                    csv.push(rowData.join(','));
                }
            });

            if (csv.length === 1) {
                alert('Please select at least one row.');
                return;
            }

            // Trigger download
            const csvString = csv.join('\n');
            const blob = new Blob([csvString], { type: 'text/csv;charset=utf-8;' });
            const link = document.createElement('a');
            link.href = URL.createObjectURL(blob);
            link.download = 'selected_products.csv';
            document.body.appendChild(link);
            link.click();
            document.body.removeChild(link);
        });
    });
</script>


@endsection