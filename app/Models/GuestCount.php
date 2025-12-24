<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class GuestCount extends Model
{
    use HasFactory;

    protected $primaryKey = 'gc_id';

    protected $fillable = [
        'count',
        'max_limit',
        'admin_id'
    ];


    public function admin()
    {
        return $this->belongsTo(Admin::class, 'admin_id', 'admin_id');
    }
}
