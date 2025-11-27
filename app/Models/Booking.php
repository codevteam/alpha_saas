<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Booking extends Model
{
    //
    protected $fillable = [
        'service_name',
        'customer_id',
        'start_time',
        'end_time',
    ];
}
