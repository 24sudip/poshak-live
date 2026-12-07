<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Question extends Model
{
    use HasFactory;

    protected $guarded = [];

    public function customer(){
        return $this->belongsTo(Customer::class)->select('id', 'name');
    }

    public function user(){
        return $this->belongsTo(User::class)->select('id', 'name');
    }

}
