<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class About extends Model
{
    use HasFactory;

    protected $guarded = [];


    public function images()
    {
        return $this->hasMany(Aboutimage::class, 'about_id')->select('id','image','about_id');
    }

}
