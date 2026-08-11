<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Booking;
use Illuminate\Http\Request;

class BookingController extends Controller
{
    // GET (All)
    public function index() {
        return response()->json([
            'status' => 'success',
            'data' => Booking::orderBy('id', 'desc')->get()
        ]);
    }

    // GET (Single)
    public function show($id) {
        return response()->json([
            'status' => 'success',
            'data' => Booking::find($id)
        ]);
    }

    // POST (Create)
    public function store(Request $request) {
        $booking = Booking::create($request->all());
        return response()->json(['status' => 'success', 'message' => 'Booking added']);
    }

    // PUT (Update - Admin Only)
    public function update(Request $request, $id) {
        // Cek Role
        if ($request->user()->role !== 'admin') {
            return response()->json(['status' => 'error', 'message' => 'Access denied'], 403);
        }

        $booking = Booking::find($id);
        if($booking) {
            $booking->update($request->all());
            return response()->json(['status' => 'success', 'message' => 'Booking updated']);
        }
        return response()->json(['status' => 'error', 'message' => 'Not found'], 404);
    }

    // DELETE (Admin Only)
    public function destroy(Request $request, $id) {
        // Cek Role
        if ($request->user()->role !== 'admin') {
            return response()->json(['status' => 'error', 'message' => 'Access denied'], 403);
        }

        $booking = Booking::find($id);
        if($booking) {
            $booking->delete();
            return response()->json(['status' => 'success', 'message' => 'Booking deleted']);
        }
        return response()->json(['status' => 'error', 'message' => 'Not found'], 404);
    }
}