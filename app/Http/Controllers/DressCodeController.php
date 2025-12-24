<?php

namespace App\Http\Controllers;

use App\Models\DressCode;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;

class DressCodeController extends Controller
{

    public function index(): JsonResponse
    {
        try {
            $data = DressCode::with('admin')->get();

            return response()->json([
                'success' => true,
                'message' => 'Dress codes fetched successfully',
                'data'    => $data
            ]);
        } catch (Exception $e) {
            return response()->json(['success' => false, 'error' => $e->getMessage()], 500);
        }
    }


    public function store(Request $request): JsonResponse
    {
        try {
            $validated = $request->validate([
                'name'      => 'required|string|max:255',
                'admin_id'  => 'required|exists:admins,admin_id'
            ]);

            $dressCode = DressCode::create([
                'name'      => $validated['name'],
                'admin_id'  => $validated['admin_id']
            ]);

            return response()->json([
                'success' => true,
                'message' => 'Dress code created successfully',
                'data'    => $dressCode
            ], 201);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'error' => $e->getMessage()], 500);
        }
    }


    public function show($id): JsonResponse
    {
        try {
            $dressCode = DressCode::findOrFail($id);

            return response()->json([
                'success' => true,
                'message' => 'Dress code fetched successfully',
                'data'    => $dressCode
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'error' => $e->getMessage()], 500);
        }
    }


    public function update(Request $request, $id): JsonResponse
    {
        try {
            $dressCode = DressCode::findOrFail($id);

            $validated = $request->validate([
                'name'      => 'nullable|string|max:255',
                'admin_id'  => 'nullable|exists:admins,admin_id'
            ]);

            $dressCode->update($validated);

            return response()->json([
                'success' => true,
                'message' => 'Dress code updated successfully',
                'data'    => $dressCode
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'error' => $e->getMessage()], 500);
        }
    }

   
    public function destroy($id): JsonResponse
    {
        try {
            $dressCode = DressCode::findOrFail($id);
            $dressCode->delete();

            return response()->json([
                'success' => true,
                'message' => 'Dress code deleted successfully'
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'error' => $e->getMessage()], 500);
        }
    }
}
