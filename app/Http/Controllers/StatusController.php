<?php

namespace App\Http\Controllers;

use App\Models\Status;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;

class StatusController extends Controller
{

    public function index(): JsonResponse
    {
        try {
            $statuses = Status::with('admin')->get();

            return response()->json([
                'success' => true,
                'data' => $statuses
            ]);
        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }


    public function store(Request $request): JsonResponse
    {
        $request->validate([
            'status' => 'required|string|max:255',
            'admin_id' => 'required|integer|exists:admins,admin_id',
        ]);

        try {
            $status = Status::create([
                'status' => $request->status,
                'admin_id' => $request->admin_id,
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Status created successfully',
                'data' => $status
            ], 201);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }


    public function show($id): JsonResponse
    {
        try {
            $status = Status::with('admin')->find($id);

            if (!$status) {
                return response()->json(['success' => false, 'message' => 'Status not found'], 404);
            }

            return response()->json(['success' => true, 'data' => $status]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }


    public function update(Request $request, $id): JsonResponse
    {
        $request->validate([
            'status' => 'required|string|max:255',
            'admin_id' => 'sometimes|integer|exists:admins,admin_id',
        ]);

        try {
            $status = Status::find($id);

            if (!$status) {
                return response()->json(['success' => false, 'message' => 'Status not found'], 404);
            }

            $status->update([
                'status' => $request->status,
                'admin_id' => $request->admin_id ?? $status->admin_id,
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Status updated successfully',
                'data' => $status
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }


    public function destroy($id): JsonResponse
    {
        try {
            $status = Status::find($id);

            if (!$status) {
                return response()->json(['success' => false, 'message' => 'Status not found'], 404);
            }

            $status->delete();

            return response()->json([
                'success' => true,
                'message' => 'Status deleted successfully'
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }
}
