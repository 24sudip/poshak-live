<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Outlet extends Model
{
    use HasFactory;

    protected $guarded = [];

    // public function image()
    // {
    //     return $this->hasOne(Outletimage::class, 'outlet_id')->select('id','image','outlet_id');
    // }
    public function images()
    {
        return $this->hasMany(Outletimage::class, 'outlet_id')->select('id','image','outlet_id');
    }


}
