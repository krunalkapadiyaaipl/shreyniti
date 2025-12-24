<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Event extends Model
{
    use HasFactory;

    protected $primaryKey = 'evt_id';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'admin_id',
        'event_name',
        'evt_date',
        'evt_time',
        'evt_place',
        'groom_name',
        'bride_name',
        'person_count',
        'photo',
        'evt_description',
        'dc_ids',
        'need_ids',
    ];

    protected $casts = [
        'photo' => 'array',
        'dc_ids' => 'array',
        'need_ids' => 'array',
    ];

    public function admin()
    {
        return $this->belongsTo(Admin::class, 'admin_id', 'admin_id');
    }

public function invites()
{
    return $this->hasMany(Invite::class, 'evt_id', 'evt_id');
}

}
