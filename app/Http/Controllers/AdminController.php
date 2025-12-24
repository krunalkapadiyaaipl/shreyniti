<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;

class AdminController extends Controller
{

    public function index(): JsonResponse
    {
        try {
            $admins = Admin::with('role')->get();

            return response()->json([
                'success' => true,
                'message' => 'Admins fetched successfully.',
                'data' => $admins
            ], 200);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to load admins.',
                'error' => $e->getMessage()
            ], 500);
        }
    }

    public function store(Request $request): JsonResponse
    {
        try {
            $validated = $request->validate([
                'role_id' => 'required|exists:roles,role_id',
                'name'    => 'required|string|max:255',
                'mobile'  => 'required|digits:10|unique:admins,mobile',
                'email'   => 'required|email|unique:admins,email',
            ]);

            $admin = Admin::create($validated);

            return response()->json([
                'success' => true,
                'message' => 'Admin created successfully.',
                'data' => $admin
            ], 201);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to create admin.',
                'error' => $e->getMessage()
            ], 500);
        }
    }


    public function show($id): JsonResponse
    {
        try {
            $admin = Admin::with('role')->findOrFail($id);

            return response()->json([
                'success' => true,
                'message' => 'Admin details fetched successfully.',
                'data' => $admin
            ], 200);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch admin.',
                'error' => $e->getMessage()
            ], 500);
        }
    }


    public function update(Request $request, $id): JsonResponse
    {
        try {
            $admin = Admin::findOrFail($id);

            $validated = $request->validate([
                'role_id' => 'nullable|exists:roles,role_id',
                'name'    => 'nullable|string|max:255',
                'mobile'  => 'nullable|digits:10|unique:admins,mobile,' . $admin->admin_id . ',admin_id',
                'email'   => 'nullable|email|unique:admins,email,' . $admin->admin_id . ',admin_id',
            ]);

            $admin->update($validated);

            return response()->json([
                'success' => true,
                'message' => 'Admin updated successfully.',
                'data' => $admin
            ], 200);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to update admin.',
                'error' => $e->getMessage()
            ], 500);
        }
    }


    public function destroy($id): JsonResponse
    {
        try {
            $admin = Admin::findOrFail($id);
            $admin->delete();

            return response()->json([
                'success' => true,
                'message' => 'Admin deleted successfully.'
            ], 200);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete admin.',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
