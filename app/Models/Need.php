<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Need extends Model
{
    use HasFactory;

    protected $primaryKey = 'need_id';

    protected $fillable = [
        'need_name',
        'admin_id',  
    ];

    protected $casts = [
        'need_name' => 'array',
    ];


    public function admin()
    {
        return $this->belongsTo(Admin::class, 'admin_id', 'admin_id');
    }
}
