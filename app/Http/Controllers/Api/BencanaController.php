<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Bencana;

class BencanaController extends Controller
{
    // READ ALL
    public function index()
    {
        return response()->json(Bencana::all());
    }

    // CREATE
    public function store(Request $request)
    {
        $bencana = Bencana::create([
            'nama_bencana' => $request->nama_bencana,
            'lokasi'       => $request->lokasi,
            'tanggal'      => $request->tanggal,
            'deskripsi'    => $request->deskripsi
        ]);

        return response()->json($bencana, 201);
    }

    // READ BY ID
    public function show($id)
    {
        return response()->json(Bencana::findOrFail($id));
    }

    // UPDATE
    public function update(Request $request, $id)
    {
        $bencana = Bencana::findOrFail($id);

        $bencana->update([
            'nama_bencana' => $request->nama_bencana,
            'lokasi'       => $request->lokasi,
            'tanggal'      => $request->tanggal,
            'deskripsi'    => $request->deskripsi
        ]);

        return response()->json($bencana);
    }

    // DELETE
    public function destroy($id)
    {
        Bencana::destroy($id);
        return response()->json(['message' => 'Data berhasil dihapus']);
    }
}
