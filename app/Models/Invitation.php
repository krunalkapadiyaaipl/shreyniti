<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Invitation extends Model
{
    protected $primaryKey = 'invitation_id';

    protected $fillable = [
        'invitation_received',
    ];
}
