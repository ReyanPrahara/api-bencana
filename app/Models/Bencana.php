<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Bencana extends Model
{
    protected $table = 'bencana';

    protected $fillable = [
        'nama_bencana',
        'lokasi',
        'tanggal',
        'deskripsi'
    ];
}
