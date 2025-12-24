<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class DressCode extends Model
{
    protected $primaryKey = 'dc_id';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'name',
        'admin_id'
    ];


    public function admin()
    {
        return $this->belongsTo(Admin::class, 'admin_id', 'admin_id');
    }
}
