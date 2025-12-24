<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Guest extends Model
{
    protected $primaryKey = 'guest_id';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'role_id',
        'admin_id',
        'name',
        'mobile',
        'email',
    ];

    public function role()
    {
        return $this->belongsTo(Role::class, 'role_id', 'role_id');
    }


    public function admin()
    {
        return $this->belongsTo(Admin::class, 'admin_id', 'admin_id');

    }

    public function invites()
{
    return $this->hasMany(Invite::class, 'guest_id', 'guest_id');
}
}
