<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class TempFile extends Model
{
    use HasFactory;


    protected $fillable = ['uuid','filename','mime','hash','size','disk','path','used'];
    protected $casts = ['used' => 'boolean'];
}
