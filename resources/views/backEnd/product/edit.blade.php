@extends('backEnd.layouts.master')
@section('title','Product Edit')
@section('css')
<style>
    .increment_btn,
    .remove_btn,
    .btn-warning {
        margin-top: -17px;
        margin-bottom: 10px;
    }
</style>
<link href="{{asset('public/backEnd')}}/assets/libs/select2/css/select2.min.css" rel="stylesheet" type="text/css" />
<link href="{{asset('public/backEnd')}}/assets/libs/summernote/summernote-lite.min.css" rel="stylesheet" type="text/css" />

<!-- Bootstrap CSS -->
<!--<link href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/css/bootstrap.min.css" rel="stylesheet">-->
<!-- Bootstrap JS (jQuery and Popper.js are required) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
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
                <h4 class="page-title">Product Edit</h4>
            </div>
        </div>
        
    </div>
    <!-- end page title -->
    <div class="row justify-content-center">
        <div class="col-lg-12">
            <div class="card">
                <div class="card-body">
                    <form action="{{route('products.update')}}" method="POST" class="row" data-parsley-validate="" enctype="multipart/form-data">
                        @csrf
                        <input type="hidden" value="{{$edit_data->id}}" name="id" />
                        <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="name" class="form-label">Product Name *</label>
                                <input type="text" class="form-control @error('name') is-invalid @enderror" name="name" value="{{$edit_data->name }}" id="name" required="" />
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
                                <select class="form-control select2 @error('category_id') is-invalid @enderror" name="category_id" value="{{ old('category_id') }}" required>
                                    <optgroup>
                                        <option value="">Select..</option>
                                        @foreach($categories as $category)
                                        <option value="{{$category->id}}" @if($edit_data->category_id==$category->id) selected @endif>{{$category->name}}</option>
                                        @foreach ($category->childrenCategories as $childCategory)<option value="{{$childCategory->id}}" @if($edit_data->category_id==$childCategory->id) selected @endif>- {{$childCategory->name}}</option>
                                        } @endforeach @endforeach
                                    </optgroup>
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
                                <select class="form-control select2 @error('category_id') is-invalid @enderror" name="category_id" value="{{ old('category_id') }}" required>
                                    <optgroup>
                                        <option value="">Select..</option>
                                        @foreach($categories as $category)
                                        <option value="{{ $category->id }}" @if($edit_data->category_id == $category->id) selected @endif>{{ $category->name }}</option>
                                            @foreach ($category->categories as $subcategory)
                                            <option value="{{ $subcategory->id }}" @if($edit_data->category_id == $subcategory->id) selected @endif>- {{ $subcategory->name }}</option>
                                                @foreach ($subcategory->childrenCategories as $childcategory)
                                                <option value="{{ $childcategory->id }}" @if($edit_data->category_id == $childcategory->id) selected @endif>-- {{ $childcategory->name }}</option>
                                                @endforeach
                                            @endforeach
                                        @endforeach
                                    </optgroup>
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
                                        <option value="{{$value->id}}" @if($edit_data->brand_id==$value->id) selected @endif>{{$value->name}}</option>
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
                      {{--  <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="product_weight" class="form-label">Product Weight </label>
                                <input type="text" class="form-control @error('product_weight') is-invalid @enderror" name="product_weight" value="{{ $edit_data->product_weight}}" id="product_weight" required />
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
                                <input type="text" class="form-control @error('purchase_price') is-invalid @enderror" name="purchase_price" value="{{ $edit_data->purchase_price}}" id="purchase_price" required />
                                @error('purchase_price')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->
                         <div class="col-sm-4">
                            <div class="form-group mb-3">
                                <label for="old_price" class="form-label">Old Price *</label>
                                <input type="text" class="form-control @error('old_price') is-invalid @enderror" name="old_price" value="{{ $edit_data->old_price }}" id="old_price" />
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
                                <input type="text" class="form-control @error('new_price') is-invalid @enderror" name="new_price" value="{{ $edit_data->new_price }}" id="new_price" required />
                                @error('new_price')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col-end -->
                        <div class="col-sm-6">
                            <div class="form-group mb-3">
                                <label for="stock" class="form-label">Stock *</label>
                                <input type="text" class="form-control @error('stock') is-invalid @enderror" name="stock" value="{{ $edit_data->stock }}" id="stock" />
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
                            <div class="input-group control-group increment">
                                <input type="file"  name="image[]" class="form-control @error('image') is-invalid @enderror" />
                                <!--<div class="input-group-btn">-->
                                <!--    <button class="btn btn-success btn-increment" type="button"><i class="fa fa-plus"></i></button>-->
                                <!--</div>-->
                                @error('image')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>

                            <div class="clone hide" style="display: none;">
                                <div class="control-group input-group">
                                    <input type="file" name="image[]" class="form-control" />
                                    <div class="input-group-btn">
                                        <button class="btn btn-danger" type="button"><i class="fa fa-trash"></i></button>
                                    </div>
                                </div>
                            </div>
                            <div class="product_img">
                                @foreach($edit_data->images as $image)
                                <img src="{{asset($image->image)}}" class="edit-image border" alt="" />
                                <a href="{{route('products.image.destroy',['id'=>$image->id])}}" class="btn btn-xs btn-danger waves-effect waves-light"><i class="mdi mdi-close"></i></a>
                                @endforeach
                            </div>
                        </div>
                        <!-- col end -->
                        <!--<div class="col-sm-6">-->
                        <!--    <div class="form-group mb-3">-->
                        <!--        <label for="roles" class="form-label">Size (Optional)</label>-->
                        <!--         <select class="form-control select2" name="proSize[]"  multiple="multiple">-->
                        <!--                <option value="">Select</option>-->
                        <!--                @foreach($totalsizes as $totalsize)-->
                        <!--                <option value="{{$totalsize->id}}" @foreach($selectsizes as $selectsize) @if($totalsize->id == $selectsize->size_id)selected="selected"@endif @endforeach>{{$totalsize->sizeName}}</option>-->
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
                        <!--         <select class="form-control select2" name="proColor[]"  multiple="multiple">-->
                        <!--                <option value="">Select..</option>-->
                        <!--                @foreach($totalcolors as $totalcolor)-->
                        <!--                <option value="{{$totalcolor->id}}" @foreach($selectcolors as $selectcolor) @if($totalcolor->id == $selectcolor->color_id) selected="selected" @endif @endforeach>{{$totalcolor->colorName}}-->
                        <!--                </option>-->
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
                                <textarea name="short_description" rows="6" class="summernote form-control @error('short_description') is-invalid @enderror" required>{{$edit_data->short_description}}</textarea>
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
                                <label for="description" class="form-label">Description</label>
                                <textarea name="description" rows="6" class="summernote form-control @error('description') is-invalid @enderror">{{$edit_data->description}}</textarea>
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
                                <label for="meta_description" class="form-label">Meta Description</label>
                                <textarea name="meta_description" rows="6" class="form-control @error('meta_description') is-invalid @enderror">{{$edit_data->meta_description}}</textarea>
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
                        <!--        <textarea name="ingredients" rows="6" class="summernote form-control @error('ingredients') is-invalid @enderror" required>{{$edit_data->ingredients}}</textarea>-->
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
                        <!--        <textarea name="how_to_use" rows="6" class="summernote form-control @error('how_to_use') is-invalid @enderror" required>{{$edit_data->how_to_use}}</textarea>-->
                        <!--        @error('how_to_use')-->
                        <!--        <span class="invalid-feedback" role="alert">-->
                        <!--            <strong>{{ $message }}</strong>-->
                        <!--        </span>-->
                        <!--        @enderror-->
                        <!--    </div>-->
                        <!--</div>-->
                        <!-- col end -->

                          
                            
                            
                            
                            
                            
                        <!--</section>-->
                        <div class="col-sm-12 mb-3">
                            <div class="form-group">
                                  <button type="button" class="btn btn-info" id="add_section">
                        <i class="fa fa-plus"></i> Add Variant
                    </button>
                                </div>
                        </div>
                       
          <section id="mainSection" >
    <!-- Initial variant section -->
 <div class="row section_item" style="display:none">
        <div class="col-lg-12">
            <div class="card" style="background: #efefef;">
                <div class="card-title d-flex justify-content-between" style="background: #d9d9f3; padding: 1% 2%;">
                    <h3>Add Variant</h3>
                    <button type="button" class="btn btn-info" id="add_section">
                        <i class="fa fa-plus"></i> Add More
                    </button>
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
                    <section class="attributeSection" id="attributeSection0">
                        <div class="row attribute_section_item">
                            <div class="col-sm-3">
                                <div class="form-group mb-3">
                                    <input type="text" class="form-control @error('attribute_name.0.0') is-invalid @enderror"
                                           name="attribute_name[0][]" value="{{ old('attribute_name.0.0') }}" placeholder="Attribute Name">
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
                                    <input type="file" class="form-control @error('attribute_image.0.0.*') is-invalid @enderror"
                                           name="attribute_image[0][0][]" multiple="multiple" placeholder="Image">
                                    @error('attribute_image.0.0')
                                        <span class="invalid-feedback" role="alert">
                                            <strong>{{ $message }}</strong>
                                        </span>
                                    @enderror
                                </div>
                            </div>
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
                                    <input type="checkbox" value="1" name="status" @if($edit_data->status==1)checked @endif>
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
                        <div class="col-sm-2 mb-3">
                            <div class="form-group">
                                <!--<label for="topsale" class="d-block">Hot Deals</label>-->
                                <label for="topsale" class="d-block">Top/Best Sell</label>
                                <label class="switch">
                                    <input type="checkbox" value="1" name="topsale" @if($edit_data->topsale==1)checked @endif>
                                    <span class="slider round"></span>
                                </label>
                                @error('topsale')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        
                        <!-- col end -->
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="1" id="new_arival" name="new_arival" @if($edit_data->new_arival==1)checked @endif />
                                <label class="form-check-label" for="new_arival">New Arival</label>
                            </div>
                        </div>
                        <!-- col end -->
                        
                        
                        <!-- col end -->
                        <div class="col-sm-2">
                            <div class="form-check">
                                <input type="checkbox" class="form-check-input" value="1" id="trending" name="trending" @if($edit_data->trending==1)checked @endif />
                                <label class="form-check-label" for="trending">Trending</label>
                            </div>
                        </div>
                        <!-- col end -->
                        
                        <!-- col end -->
                        <div class="col-sm-2 mb-3">
                            <div class="form-group">
                                <label for="feature_product" class="d-block">Feature Product</label>
                                <label class="switch">
                                    <input type="checkbox" value="1" name="feature_product" @if($edit_data->feature_product==1)checked @endif />
                                    <span class="slider round"></span>
                                </label>
                                @error('feature_product')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        <!-- col end -->

                        <!-- col end -->

                        @forelse($offercategories as $row)
                        <div class="col-sm-2 mb-3">
                            <div class="form-group">
                                <label for="offercategory_id" class="d-block">{{ $row->name }}</label>
                                <label class="switch">
                                    <input type="checkbox" value="{{ $row->id }}" name="offercategory_id[]" @if(in_array($row->id, $edit_data->offerCategoryIds()))checked @endif>
                                    <span class="slider round"></span>
                                </label>
                                @error('offercategory_id')
                                <span class="invalid-feedback" role="alert">
                                    <strong>{{ $message }}</strong>
                                </span>
                                @enderror
                            </div>
                        </div>
                        @empty
                        @endforelse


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
      <div class="row ">
                                <div class="col-lg-12">
                                    <div class="card" style="background: #efefef;">
                                        <div class="card-title d-flex justify-content-between" style="background: #d9d9f3; padding: 1% 2%;">
                                          <h3>Variant and Attribute List</h3>
                                             {{-- <a href="{{ route('products.variant-attribute.destroy', $edit_data->slug) }}" class="btn btn-danger">
                                                <i class="fa fa-trash delete-confirm" title="Delete"></i> Variants & Attributes
                                            </a> --}}
                    <!--                                          <button type="button" class="btn btn-info" id="add_section">-->
                    <!--    <i class="fa fa-plus"></i> Add More-->
                    <!--</button>-->
                                        </div>
       
                                        <div class="card-body">
                                            <table class="table table-bordered">
                                                <tr>
                                                    <th>No.</th>
                                                    <th>Variant Name</th>
                                                    <th>Atthibute Color</th>
                                                    <th>Atthibute Size</th>
                                                    <th>Atthibute Quantity</th>
                                                    <th>Atthibute Image</th>
                                                    <th>Action</th>
                                                </tr>
                                                @forelse($edit_data->attributes as $row)
                                                <tr>
                                                    <td>{{ $loop->iteration }}</td>
                                                    <td>{{ @$row->variant->variant_name }}</td>
                                                    <td>{{ @$row->attribute_name }}</td>
                                                    <td>{{ @$row->attribute_size }}</td>
                                                    <td>{{ @$row->attribute_qty }}</td>
                                                    <td>  @if (!empty($row->decoded_images) && is_array($row->decoded_images) && isset($row->decoded_images[0]))
                                                         <img src="{{ asset($row->decoded_images[0]) }}" alt="Attribute Image" style="width:80px;height:80px">
                                                          @endif
                                                    </td>
                                                 
                                                    <td>
                                    
                                                        <a href="#" class="btn btn-warning mt-2" data-toggle="modal" data-target="#editAttributeModal{{ $row->id }}">
                                                                     <i class="fa fa-edit"></i> Edit
                                                                   </a>    
                                                                   
                                               
                                                      
                                                        <a href="{{ route('products.attribute.destroy', $row->id) }}" class="btn btn-danger">
                                                            <i class="fa fa-trash"></i> Delete
                                                        </a>
                                                    </td>
              
                                                </tr>
                
                                                <!-- Edit Modal for Attribute -->
                        <div class="modal fade" id="editAttributeModal{{ $row->id }}" tabindex="-1" role="dialog" aria-labelledby="editAttributeModalLabel{{ $row->id }}" aria-hidden="true">
                            <div class="modal-dialog" role="document">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="editAttributeModalLabel{{ $row->id }}">Edit Attribute</h5>
                                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                                            <span aria-hidden="true">&times;</span>
                                        </button>
                                    </div>
                                    <form action="{{ route('attributes.update', $row->id) }}" method="POST" enctype="multipart/form-data">
                                        @csrf
                                        @method('POST')
                                        
                                              
                                        <div class="modal-body">
                                             
                                            <!-- Attribute Color -->
                                            <!--<div class="form-group">-->
                                            <!--    <label for="attribute_name">Attribute Color</label>-->
                                            <!--    <input type="text" class="form-control" name="attribute_name" value="{{ $row->attribute_name }}" required>-->
                                            <!--</div>-->

                                            <!-- Attribute Size -->
                                            <div class="form-group">
                                                <label for="attribute_size">Attribute Size</label>
                                                <input type="text" class="form-control" name="attribute_size" value="{{ $row->attribute_size }}" required>
                                            </div>

                                            <!-- Attribute Quantity -->
                                            <div class="form-group">
                                                <label for="attribute_qty">Attribute Quantity</label>
                                                <input type="number" class="form-control" name="attribute_qty" value="{{ $row->attribute_qty }}" required>
                                            </div>

                                            <!-- Attribute Image -->
                                            <!--<div class="form-group">-->
                                            <!--    <label for="attribute_image">Attribute Image</label>-->
                                            <!--    <input type="file" class="form-control" name="attribute_image[]" multiple>-->
                                            <!--</div>-->
                                        </div>
                                        <div class="modal-footer">
                                            <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                            <button type="submit" class="btn btn-primary">Save Changes</button>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>
                        
                                                @empty
                                                 <tr>
                                                                     
                                                     <td colspan="7" class="text-center">No variants or attributes found.</td>
                                                 </tr>
                                                @endforelse
                                            </table>
                     
                                        </div>
                                    </div>
                                </div>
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
$(document).ready(function() {
    $('.modal').on('hidden.bs.modal', function() {
        $(this).find('form')[0].reset();
    });
});
</script>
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
