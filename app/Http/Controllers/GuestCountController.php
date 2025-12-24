<?php

namespace App\Http\Controllers;

use App\Models\GuestCount;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;

class GuestCountController extends Controller
{

    public function index(): JsonResponse
    {
        try {
            $guestCounts = GuestCount::with('admin')->get();

            return response()->json([
                'success' => true,
                'message' => 'Guest counts fetched successfully',
                'data' => $guestCounts
            ]);
        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()]);
        }
    }

public function store(Request $request): JsonResponse
{
    $request->validate([
        'count'      => 'required|integer|min:0',
        'max_limit'  => 'required|integer|min:1',
        'admin_id'   => 'required|exists:admins,admin_id'
    ]);

    try {

        if ($request->count > $request->max_limit) {
            return response()->json([
                'success' => false,
                'message' => "Count cannot exceed max limit of {$request->max_limit}."
            ], 422);
        }

        $guestCount = GuestCount::create([
            'count'     => $request->count,
            'max_limit' => $request->max_limit,
            'admin_id'  => $request->admin_id
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Guest count created successfully',
            'data' => $guestCount
        ]);

    } catch (Exception $e) {
        return response()->json(['success' => false, 'message' => $e->getMessage()]);
    }
}


    public function show($id): JsonResponse
    {
        try {
            $guestCount = GuestCount::findOrFail($id);

            return response()->json([
                'success' => true,
                'data' => $guestCount
            ]);
        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => 'Guest count not found']);
        }
    }

public function update(Request $request, $id): JsonResponse
{
    $request->validate([
        'count'     => 'nullable|integer|min:0',
        'max_limit' => 'nullable|integer|min:1',
        'admin_id'  => 'nullable|exists:admins,admin_id'
    ]);

    try {
        $guestCount = GuestCount::findOrFail($id);

        $newCount     = $request->count ?? $guestCount->count;
        $newMaxLimit  = $request->max_limit ?? $guestCount->max_limit;

        if ($newCount > $newMaxLimit) {
            return response()->json([
                'success' => false,
                'message' => "Count cannot exceed max limit of {$newMaxLimit}."
            ], 422);
        }

        $guestCount->update([
            'count'     => $newCount,
            'max_limit' => $newMaxLimit,
            'admin_id'  => $request->admin_id ?? $guestCount->admin_id
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Guest count updated successfully',
            'data' => $guestCount
        ]);

    } catch (Exception $e) {
        return response()->json(['success' => false, 'message' => 'Guest count not found']);
    }
}
    public function destroy($id): JsonResponse
    {
        try {
            $guestCount = GuestCount::findOrFail($id);
            $guestCount->delete();

            return response()->json([
                'success' => true,
                'message' => 'Guest count deleted successfully'
            ]);
        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => 'Guest count not found']);
        }
    }
}
