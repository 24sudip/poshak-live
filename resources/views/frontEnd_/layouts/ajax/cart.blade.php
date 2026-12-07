<style> 

.cart_name {
    max-width: 185px;
}
</style>
@php
    $subtotal = Cart::instance('shopping')->subtotal();
    $subtotal=str_replace(',','',$subtotal);
    $subtotal=str_replace('.00', '',$subtotal);
    $shipping = Session::get('shipping')?Session::get('shipping'):0;
    $discount = Session::get('discount')?Session::get('discount'):0;
@endphp
<table class="cart_table table table-bordered table-striped text-center mb-0">
    <thead>
        <tr>
             <tr>
                <th style="width: 10%;"></th>
                <th style="width: 20%;">Product</th>
                <th style="width: 20%;">Price</th>
                <th style="width: 20%;">Qty</th>
                <th style="width: 20%;">Total</th>
            </tr>
        </tr>
    </thead>

    <tbody>
        @foreach(Cart::instance('shopping')->content() as $value)
        <tr>
            <td>
                <button class="cart_remove" data-id="{{$value->rowId}}"><i class="fas fa-trash text-danger"></i></button>
            </td>
           <td class="text-left">
                <a style="font-size: 14px;" href="{{route('product',$value->options->slug)}}"><img src="{{asset($value->options->image)}}" style="height: 30px;" width="30"> {{Str::limit($value->name,20)}}</a>
            </td>
            <td>৳{{$value->price}}</td>
            <td width="15%" class="cart_qty">
                <div class="qty-cart vcart-qty">
                    <div class="quantity">
                        <button class="minus cart_decrement"  data-id="{{$value->rowId}}">-</button>
                        <input type="text" value="{{$value->qty}}" readonly />
                        <button class="plus  cart_increment" data-id="{{$value->rowId}}">+</button>
                    </div>
                </div>
            </td>
            <td>৳{{$value->price*$value->qty}}</td>
        </tr>
        @endforeach
    </tbody>
    <tfoot>
        <tr>
            <th colspan="4" class="text-end px-4">Net Total</th>
            <td><span id="net_total">৳{{$subtotal}}</span></td>
        </tr>
        <tr>
            <th colspan="4" class="text-end px-4">Shipping Cost</th>
            <td>
                <span id="cart_shipping_cost">৳{{$shipping}}</span>
            </td>
        </tr>
        <tr>
            <th colspan="4" class="text-end px-4">Grand Total</th>
            <td>
                <span id="grand_total">৳{{$subtotal+$shipping}}</span>
            </td>
        </tr>
    </tfoot>
</table>

<script src="{{asset('public/frontEnd/js/jquery-3.6.3.min.js')}}"></script>
<!-- cart js start -->
<script>
    $('.cart_store').on('click',function(){
    var id = $(this).data('id'); 
    var qty = $(this).parent().find('input').val();
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id,'qty':qty?qty:1},
           url:"{{route('cart.store')}}",
           success:function(data){               
            if(data){
                console.log('success');
                $("#custom-modal").html(data);
                $("#custom-modal").show();
                $("#page-overlay").show();
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }  
   });

    $('.cart_remove').on('click',function(){
    var id = $(this).data('id');   
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id},
           url:"{{route('cart.remove')}}",
           success:function(data){               
            if(data){
                $(".cartlist").html(data);
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }  
   });

    $('.cart_increment').on('click',function(){
    var id = $(this).data('id'); 
    var qty = $(this).parent().find("input").val();
    if(qty>=10){
        return false;
    }
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id},
           url:"{{route('cart.increment')}}",
           success:function(data){               
            if(data){
                $(".cartlist").html(data);
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }  
   });

    $('.cart_decrement').on('click',function(){
    var id = $(this).data('id'); 
    var qty = $(this).parent().find("input").val();
    if(qty<=1){
        return false;
    }
    $("#loading").show();
    if(id){
        $.ajax({
           type:"GET",
           data:{'id':id},
           url:"{{route('cart.decrement')}}",
           success:function(data){               
            if(data){
                $(".cartlist").html(data);
                $("#loading").hide();
                return cart_count();
            }
           }
        });
     }  
   });

    function cart_count(){
        $.ajax({
           type:"GET",
           url:"{{route('cart.count')}}",
           success:function(data){               
            if(data){
                $("#cart-qty").html(data);
            }else{
               $("#cart-qty").empty();
            }
           }
        }); 
   };
</script>
<!-- cart js end -->