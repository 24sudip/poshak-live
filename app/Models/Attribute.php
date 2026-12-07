<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Attribute extends Model
{
    use HasFactory;

    protected $guarded = [];

    public function variant()
    {
        return $this->belongsTo(Variant::class);
    }
    
       public function images()
    {
        return $this->hasMany(AttributeImage::class, 'attribute_id', 'id');
    }
    
    

}
