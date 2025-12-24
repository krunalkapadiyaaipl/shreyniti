<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Invite extends Model
{
    use HasFactory;

    protected $primaryKey = 'inv_id';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'admin_id',
        'guest_id',
        'evt_id',
        'person_count',
        'invitation_id',
        'need',
        'status',
    ];

    protected $casts = [
        'need' => 'array',
    ];

    public function admin()
    {
        return $this->belongsTo(Admin::class, 'admin_id', 'admin_id');
    }

    public function guest()
    {
        return $this->belongsTo(Guest::class, 'guest_id', 'guest_id');
    }

    public function event()
    {
        return $this->belongsTo(Event::class, 'evt_id', 'evt_id');
    }

    public function invitation()
{
    return $this->belongsTo(Invitation::class, 'invitation_id', 'invitation_id');
}
}
