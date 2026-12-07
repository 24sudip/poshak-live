@extends('backEnd.layouts.master')
@section('title','Product Create')
@section('css')
<style>
    .increment_btn,
    .remove_btn {
        margin-top: -17px;
        margin-bottom: 10px;
    }
</style>
<link href="{{asset('public/backEnd')}}/assets/libs/select2/css/select2.min.css" rel="stylesheet" type="text/css" />
<link href="{{asset('public/backEnd')}}/assets/libs/summernote/summernote-lite.min.css" rel="stylesheet" type="text/css" />
@endsection
@section('content')
<div class="container-fluid">
    <!-- start page title -->
    <div class="row">
        <div class="col-12">
            <div class="page-title-box">
                <div class="page-title-right">
                    <a href="{{route('products.index')}}" class="btn btn-primary rounded-pill">Manage</a>
                </div>
                <h4 class="page-title">Product Create</h4>
            </div>
        </div>
    </div>
    <!-- end page title -->
    <div class="row justify-content-center">
        <div class="col-lg-12">
            <div class="card">
                <div class="card-body">
                    <form action="{{route('products.store')}}" method="POST" class="row" data-parsley-validate="" enctype="multipart/form-data">
                        @csrf
                        <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="name" class="form-label">Product Name *</label>
                                <input type="text" class="form-control @error('name') is-invalid @enderror" name="name" value="{{ old('name') }}" id="name" required="" />
                                @error('name')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->
                        {{-- <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="category_id" class="form-label">Categories *</label>
                                <select class="form-control select2 @error('category_id') is-invalid @enderror" name="category_id" value="{{ old('category_id') }}"  required>
                                        <option value="">Select..</option>
                                        @foreach($categories as $category)
                                        <option value="{{$category->id}}">{{$category->name}}</option>
                                        @foreach ($category->childrenCategories as $childCategory)
                                        <option value="{{$childCategory->id}}">- {{$childCategory->name}}</option>
                                        @endforeach @endforeach
                                </select>
                                @error('category_id')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div> --}}
                        <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="category_id" class="form-label">Categories *</label>
                                <select class="form-control select2 @error('category_id') is-invalid @enderror" name="category_id" value="{{ old('category_id') }}"  required>
                                        <option value="">Select..</option>
                                        @foreach($categories as $category)
                                        <option value="{{ $category->id }}">{{ $category->name }}</option>
                                            @foreach ($category->categories as $subcategory)
                                            <option value="{{ $subcategory->id }}">- {{ $subcategory->name }}</option>
                                                @foreach ($subcategory->childrenCategories as $childcategory)
                                                <option value="{{ $childcategory->id }}">-- {{ $childcategory->name }}</option>
                                                @endforeach
                                            @endforeach
                                        @endforeach
                                </select>
                                @error('category_id')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->

                        <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="category_id" class="form-label">Brands</label>
                                <select class="form-control select2 @error('brand_id') is-invalid @enderror" value="{{ old('brand_id') }}" name="brand_id">
                                        <option value="">Select..</option>
                                        @foreach($brands as $value)
                                        <option value="{{$value->id}}">{{$value->name}}</option>
                                        @endforeach
                                </select>
                                @error('brand_id')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->
                        {{--<div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="product_weight" class="form-label">Product Weight </label>
                                <input type="text" class="form-control @error('product_weight') is-invalid @enderror" name="product_weight" value="{{ old('product_weight') }}" id="product_weight" />
                                @error('product_weight')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>--}}
                        <!-- col-end -->
                        <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="purchase_price" class="form-label">Purchase Price *</label>
                                <input type="text" class="form-control @error('purchase_price') is-invalid @enderror" name="purchase_price" value="{{ old('purchase_price') }}" id="purchase_price" required />
                                @error('purchase_price')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->
                          <!-- col-end -->
                        <div class="col-sm-4">
                            <div class="form-group mb-3">
                                <label for="old_price" class="form-label">Old Price *</label>
                                <input type="text" class="form-control @error('old_price') is-invalid @enderror" name="old_price" value="{{ old('old_price') }}" id="old_price" />
                                @error('old_price')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->
                        <div class="col-sm-4">
                            <div class="form-group mb-3">
                                <label for="new_price" class="form-label">New Price *</label>
                                <input type="text" class="form-control @error('new_price') is-invalid @enderror" name="new_price" value="{{ old('new_price') }}" id="new_price" required />
                                @error('new_price')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->
                        <div class="col-sm-6 d-none">
                            <div class="form-group mb-3">
                                <label for="stock" class="form-label">Stock *</label>
                                <input type="text" class="form-control @error('stock') is-invalid @enderror" name="stock" value="0" id="stock" />
                                @error('stock')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->

                        <div class="col-sm-4 mb-3">
                            <label for="image">Image *</label>
                            <div class="clone hide" style="display: none;">
                                <div class="control-group input-group">
                                    <input type="file" name="image[]" class="form-control" />
                                    <!--<div class="input-group-btn">-->
                                    <!--    <button class="btn btn-danger" type="button"><i class="fa fa-trash"></i></button>-->
                                    <!--</div>-->
                                </div>
                            </div>
                            <div class="input-group control-group increment">
                                <input type="file" name="image[]" class="form-control @error('image') is-invalid @enderror" />
                                <!--<div class="input-group-btn">-->
                                <!--    <button class="btn btn-success btn-increment" type="button"><i class="fa fa-plus"></i></button>-->
                                <!--</div>-->
                                @error('image')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->
                        <!--<div class="col-sm-6">-->
                        <!--    <div class="form-group mb-3">-->
                        <!--        <label for="roles" class="form-label">Size (Option)</label>-->
                        <!--         <select class="form-control select2" name="proSize[]"  multiple="multiple">-->
                        <!--            <option value="">Select</option>-->
                        <!--                @foreach($sizes as $size)-->
                        <!--                <option value="{{$size->id}}">{{$size->sizeName}}</option>-->
                        <!--                @endforeach-->
                        <!--        </select>-->
                        <!--        @error('sizes')-->
                        <!--            <span class="invalid-feedback" role="alert">-->
                        <!--                <strong>{{ $message }}</strong>-->
                        <!--            </span>-->
                        <!--        @enderror-->
                        <!--    </div>-->
                        <!--</div>-->
                        <!-- col end -->
                        <!--<div class="col-sm-6">-->
                        <!--    <div class="form-group mb-3">-->
                        <!--        <label for="color" class="form-label">Color (Optional)</label>-->
                        <!--         <select class="form-control select2" name="proColor[]"  multiple="multiple" >-->
                        <!--            <option value="">Select</option>-->
                        <!--                @foreach($colors as $color)-->
                        <!--                <option value="{{$color->id}}">{{$color->colorName}}</option>-->
                        <!--                @endforeach-->
                        <!--        </select>-->
                        <!--        @error('colors')-->
                        <!--            <span class="invalid-feedback" role="alert">-->
                        <!--                <strong>{{ $message }}</strong>-->
                        <!--            </span>-->
                        <!--        @enderror-->
                        <!--    </div>-->
                        <!--</div>-->
                        <!-- col end -->
                        <div class="col-sm-12 mb-3">
                            <div class="form-group">
                                <label for="short_description" class="form-label">Short Description *</label>
                                <textarea name="short_description" rows="6" class="summernote form-control @error('short_description') is-invalid @enderror" required></textarea>
                                @error('short_description')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-12 mb-3">
                            <div class="form-group">
                                <label for="description" class="form-label">Description *</label>
                                <textarea name="description" rows="6" class="summernote form-control @error('description') is-invalid @enderror" required></textarea>
                                @error('description')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-12 mb-3">
                            <div class="form-group">
                                <label for="meta_description" class="form-label">Meta Description *</label>
                                <textarea name="meta_description" rows="6" class="form-control @error('meta_description') is-invalid @enderror" required></textarea>
                                @error('meta_description')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->
                        <!--<div class="col-sm-12 mb-3">-->
                        <!--    <div class="form-group">-->
                        <!--        <label for="ingredients" class="form-label">Ingredients *</label>-->
                        <!--        <textarea name="ingredients" rows="6" class="summernote form-control @error('ingredients') is-invalid @enderror" required></textarea>-->
                        <!--        @error('ingredients')-->
                        <!--        <span class="invalid-feedback" role="alert">-->
                        <!--            <strong>{{ $message }}</strong>-->
                        <!--        </span>-->
                        <!--        @enderror-->
                        <!--    </div>-->
                        <!--</div>-->
                        <!-- col end -->
                        <!--<div class="col-sm-12 mb-3">-->
                        <!--    <div class="form-group">-->
                        <!--        <label for="how_to_use" class="form-label">How To Use *</label>-->
                        <!--        <textarea name="how_to_use" rows="6" class="summernote form-control @error('how_to_use') is-invalid @enderror" required></textarea>-->
                        <!--        @error('how_to_use')-->
                        <!--        <span class="invalid-feedback" role="alert">-->
                        <!--            <strong>{{ $message }}</strong>-->
                        <!--        </span>-->
                        <!--        @enderror-->
                        <!--    </div>-->
                        <!--</div>-->
                        <!-- col end -->
<div>
 <button type="button" class="btn btn-info" id="add_section">
                        <i class="fa fa-plus"></i> Add Variant
                    </button>
                                        </div>

                        <section id="mainSection">
                            <!-- Initial variant section -->
                            <div class="row section_item" style="display:none">
                                <div class="col-lg-12">
                                    <div class="card" style="background: #efefef;">
                                        <div class="card-title d-flex justify-content-between" style="background: #d9d9f3; padding: 1% 2%;">
                                            <h3>Add Variant</h3>
                                            <!--<button type="button" class="btn btn-info" id="add_section">-->
                                            <!--    <i class="fa fa-plus"></i> Add More-->
                                            <!--</button>-->
                                        </div>
                                        <div class="card-body">
                                         <div class="row">
                                                <div class="col-sm-10">
                                                    <div class="form-group mb-3">
                                                        <input type="text" class="form-control @error('variant_name.0') is-invalid @enderror"
                                                               name="variant_name[]" value="{{ old('variant_name.0') }}" placeholder="Variant Name">
                                                        @error('variant_name.0')
                                                            <span class="invalid-feedback" role="alert">
                                                                <strong>{{ $message }}</strong>
                                                            </span>
                                                        @enderror
                                                    </div>
                                                </div>
                                            </div> 
                                               {{--   <div class="col-sm-3">
                            <div class="form-group mb-3">
                                <label for="category_id" class="form-label">Colors </label>
                                <select class="form-control select2 " name="color_id" value="" >
                                    <option value="">Select..</option>
                                   @foreach($categories as $category)
                                    <option value="{{$category->id}}" @if(request()->get('category_id') == $category->id) selected @endif>{{$category->name}}</option>
                                    @endforeach
                                    
                                    @foreach($colors as $color)
                                    <option value="{{$color->id}}">{{$color->colorName}}</option>
                                   
                                      @endforeach
                                </select>
                              
                            </div>
                        </div> --}}
                                            <section class="attributeSection">
                                                <div class="row attribute_section_item">
                                                    <div class="col-sm-3">
                                                        <div class="form-group mb-3">
                                                            <input type="text" class="form-control @error('attribute_name.0.0') is-invalid @enderror"
                                                                   name="attribute_name[0][]" value="{{ old('attribute_name.0.0') }}" placeholder="Attribute Color">
                                                            @error('attribute_name.0.0')
                                                                <span class="invalid-feedback" role="alert">
                                                                    <strong>{{ $message }}</strong>
                                                                </span>
                                                            @enderror
                                                        </div>
                                                    </div> 
                                                    
                                                    <div class="col-sm-2">
                                                        <div class="form-group mb-3">
                                                            <input type="text" class="form-control @error('attribute_size.0.0') is-invalid @enderror"
                                                                   name="attribute_size[0][]" value="{{ old('attribute_size.0.0') }}" placeholder="Attribute Size">
                                                            @error('attribute_size.0.0')
                                                                <span class="invalid-feedback" role="alert">
                                                                    <strong>{{ $message }}</strong>
                                                                </span>
                                                            @enderror
                                                        </div>
                                                    </div>
                                                    
                                                    <div class="col-sm-2">
                                                        <div class="form-group mb-3">
                                                            <input type="text" class="form-control @error('attribute_qty.0.0') is-invalid @enderror"
                                                                   name="attribute_qty[0][]" value="{{ old('attribute_qty.0.0') }}" placeholder="Attribute Quantity">
                                                            @error('attribute_qty.0.0')
                                                                <span class="invalid-feedback" role="alert">
                                                                    <strong>{{ $message }}</strong>
                                                                </span>
                                                            @enderror
                                                        </div>
                                                    </div>
                                                    
                                                    <div class="col-sm-3">
                                                        <div class="form-group mb-3">
                                                            <input type="file"  name="attribute_image[0][0][]" value="{{ old('attribute_image.0.0') }}" class="form-control @error('attribute_image.0.0') is-invalid @enderror" multiple="multiple" placeholder="Image"/>

                                                            @error('attribute_image.0.0')
                                                                <span class="invalid-feedback" role="alert">
                                                                    <strong>{{ $message }}</strong>
                                                                </span>
                                                            @enderror
                                                        </div>
                                                    </div>
                                                    
                                                    <!--<div class="col-sm-1 offset-1">-->
                                                    <!--    <button type="button" class="btn btn-success add_attribute">-->
                                                    <!--        <i class="fa fa-plus"></i>-->
                                                    <!--    </button>-->
                                                    <!--</div>-->
                                                </div>
                                            </section>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </section>

                        <div class="col-sm-2 mb-3">
                            <div class="form-group">
                                <label for="status" class="d-block">Status</label>
                                <label class="switch">
                                    <input type="checkbox" value="1" name="status" checked />
                                    <span class="slider round"></span>
                                </label>
                                @error('status')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="1" id="topsale" name="topsale" />
                                <!--<label class="form-check-label" for="topsale">Hot Deals</label>-->
                                <label class="form-check-label" for="topsale">Top/Best Sell</label>
                            </div>
                        </div>
                        
                        <!-- col end -->
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="1" id="new_arival" name="new_arival" />
                                <label class="form-check-label" for="new_arival">New Arival</label>
                            </div>
                        </div>
                        <!-- col end -->
                        
                        <!-- col end -->
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="1" id="feature_product" name="feature_product" />
                                <label class="form-check-label" for="feature_product">Feture Product</label>
                            </div>
                        </div>
                        <!-- col end -->
                        
                        <!-- col end -->
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="1" id="trending" name="trending" />
                                <label class="form-check-label" for="trending">Trending</label>
                            </div>
                        </div>
                        <!-- col end -->

                        @forelse($offercategories as $row)
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="{{ $row->id }}" id="offercategory_id" name="offercategory_id[]" />
                                <label class="form-check-label" for="offercategory_id">{{ $row->name }}</label>
                            </div>
                        </div>
                        @empty
                        @endforelse
                        <!-- col end -->

                        <div>
                            <input type="submit" class="btn btn-success" value="Submit" />
                        </div>
                    </form>
                </div>
                <!-- end card-body-->
            </div>
            <!-- end card-->
        </div>
        <!-- end col-->
    </div>
</div>
@endsection
@section('script')
<script src="{{asset('public/backEnd/')}}/assets/libs/parsleyjs/parsley.min.js"></script>
<script src="{{asset('public/backEnd/')}}/assets/js/pages/form-validation.init.js"></script>
<script src="{{asset('public/backEnd/')}}/assets/libs/select2/js/select2.min.js"></script>
<script src="{{asset('public/backEnd/')}}/assets/js/pages/form-advanced.init.js"></script>
<!-- Plugins js -->
<script src="{{asset('public/backEnd/')}}/assets/libs//summernote/summernote-lite.min.js"></script>
<script>
    $(".summernote").summernote({
        placeholder: "Enter Your Text Here",
    });
</script>
<script type="text/javascript">
    $(document).ready(function () {
        $(".btn-increment").click(function () {
            var html = $(".clone").html();
            $(".increment").after(html);
        });
        $("body").on("click", ".btn-danger", function () {
            $(this).parents(".control-group").remove();
        });
    });
</script>
<script type="text/javascript">
    $(document).ready(function () {
        $(".increment_btn").click(function () {
            var html = $(".clone_price").html();
            $(".increment_price").after(html);
        });
        $("body").on("click", ".remove_btn", function () {
            $(this).parents(".increment_control").remove();
        });

        $('.select2').select2();
    });
</script>

<script>
let sectionCount = 0;

// Add new variant section
$('#add_section').on('click', function () {
    sectionCount++;

    const variantSection = `
    <div class="row section_item">
        <div class="col-lg-12">
            <div class="card" style="background: #efefef;">
                <div class="card-title d-flex justify-content-between" style="background: #d9d9f3; padding: 1% 2%;">
                    <h3>Add Variant</h3>
                    <button type="button" class="btn btn-danger remove_section">
                        <i class="fa fa-minus"></i> Remove
                    </button>
                </div>
                <div class="card-body">
                    <div class="row">
                        <div class="col-sm-10">
                            <div class="form-group mb-3">
                                <input type="text" class="form-control" name="variant_name[]" placeholder="Variant Name" required>
                            </div>
                        </div>
                    </div>
                    <section class="attributeSection" id="attributeSection${sectionCount}">
                        <div class="row attribute_section_item">
                            <div class="col-sm-3">
                                <div class="form-group mb-3">
                                    <input type="text" class="form-control" name="attribute_name[${sectionCount}][]" placeholder="Attribute Name">
                                </div>
                            </div>
                            <div class="col-sm-2">
                                <div class="form-group mb-3">
                                    <input type="text" class="form-control" name="attribute_size[${sectionCount}][]" placeholder="Attribute Size">
                                </div>
                            </div>
                            <div class="col-sm-2">
                                <div class="form-group mb-3">
                                    <input type="text" class="form-control" name="attribute_qty[${sectionCount}][]" placeholder="Attribute Quantity">
                                </div>
                            </div>
                            <div class="col-sm-3">
                                <div class="form-group mb-3">
                                    <input type="file" class="form-control" required name="attribute_image[${sectionCount}][0][]" multiple="multiple" placeholder="Image">
                                </div>
                            </div>
                        </div>
                    </section>
                    <button type="button" class="btn btn-success add_more_size_qty" data-section="${sectionCount}">
                        <i class="fa fa-plus"></i> Add More Size & Quantity
                    </button>
                </div>
            </div>
        </div>
    </div>`;

    $('#mainSection').append(variantSection);
});

// Add More Size & Quantity for the Same Variant
$(document).on('click', '.add_more_size_qty', function () {
    const sectionIndex = $(this).data('section');

    // Retrieve the hidden input field containing the variant_id
    const variantId = $(`input[name='variant_id[]']`).eq(sectionIndex).val(); 

    const newSizeQtyRow = `
    <div class="row attribute_section_item">
        <input type="hidden" name="variant_id[${sectionIndex}][]" value="${variantId}">
        
        <div class="col-sm-2">
            <div class="form-group mb-3">
                <input type="text" class="form-control" name="attribute_size[${sectionIndex}][]" placeholder="Attribute Size">
            </div>
        </div>
        <div class="col-sm-2">
            <div class="form-group mb-3">
                <input type="text" class="form-control" name="attribute_qty[${sectionIndex}][]" placeholder="Attribute Quantity">
            </div>
        </div>
       
        <div class="col-sm-1 offset-1">
            <button type="button" class="btn btn-danger remove_attribute">
                <i class="fa fa-minus"></i> Remove
            </button>
        </div>
    </div>`;

    $(`#attributeSection${sectionIndex}`).append(newSizeQtyRow);
});

// Remove attribute row
$(document).on('click', '.remove_attribute', function () {
    $(this).closest('.attribute_section_item').remove();
});
$(document).on('click', '.remove_section', function () {
    $(this).closest('.section_item').remove();
});
</script>
@endsection
