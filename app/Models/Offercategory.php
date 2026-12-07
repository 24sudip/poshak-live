<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Offercategory extends Model
{
    use HasFactory;

    protected $guarded = [];


    public function products()
    {
        return $this->belongsToMany(Product::class, 'product_offercategories', 'offercategory_id', 'product_id');
    }

    public function products_offercategories()
    {
        return $this->hasMany(ProductOffercategory::class, 'offercategory_id', 'id');
    }

    public function productIds()
    {
        return $this->belongsToMany(Product::class, 'product_offercategories', 'offercategory_id', 'product_id')
                    ->pluck('product_id')
                    ->toArray();
    }

}
