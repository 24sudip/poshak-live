<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    protected $guarded = [];
    public function getRouteKeyName() {
        return 'slug';
    }
    public function image()
    {
        return $this->hasOne(Productimage::class, 'product_id')->select('id','image','product_id');
    }
    public function images()
    {
        return $this->hasMany(Productimage::class, 'product_id')->select('id','image','product_id');
    }
    public function reviews()
    {
        // return $this->hasMany(Review::class, 'product_id')->select('id');
        return $this->hasMany(Review::class, 'product_id')->where('status', 'active');
    }
    public function averageRating()
    {
        return $this->hasMany(Review::class, 'product_id')
                    ->avg('rating'); // Calculate the average rating
    }
    public function category()
    {
        return $this->hasOne(Category::class,'id','category_id')->select('id','name','slug');
    }
    public function brand()
    {
        return $this->hasOne(Brand::class,'id','brand_id')->select('id','name','slug');
    }
    public function sizes()
    {
        return $this->belongsToMany('App\Models\Size','productsizes')->withTimestamps();
    }
    public function colors()
    {
        return $this->belongsToMany('App\Models\Color','productcolors')->withTimestamps();
    }
    public function prosizes()
    {
        return $this->hasMany('App\Models\Productsize');
    }
    public function procolors()
    {
        return $this->hasMany('App\Models\Productcolor');
    }
    public function variants()
    {
        return $this->hasMany('App\Models\Variant');
    }
    public function attributes()
    {
        return $this->hasMany('App\Models\Attribute');
    }
    

    public function offerCategories()
    {
        return $this->belongsToMany(OfferCategory::class, 'product_offercategories', 'product_id', 'offercategory_id');
    }

    public function offerCategoryIds()
    {
        return $this->belongsToMany(OfferCategory::class, 'product_offercategories', 'product_id', 'offercategory_id')
                    ->pluck('offercategory_id')
                    ->toArray();
    }
    
    public function questions(){
        return $this->hasMany(Question::class);
    }

    public function wishlist(){
        return $this->hasOne(Wishlist::class);
    }

}
