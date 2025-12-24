<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Role;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class RoleController extends Controller
{

    public function index(): JsonResponse
    {
        $roles = Role::all();
        return response()->json([
            'success' => true,
            'data' => $roles
        ], 200);
    }

    public function store(Request $request): JsonResponse
    {
        $request->validate([
            'name' => 'required|string|max:255|unique:roles,name'
        ]);

        $role = Role::create([
            'name' => $request->name
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Role created successfully.',
            'data' => $role
        ], 201);
    }

    public function show($role_id): JsonResponse
    {
        $role = Role::findOrFail($role_id);

        return response()->json([
            'success' => true,
            'data' => $role
        ], 200);
    }

    public function update(Request $request, $role_id): JsonResponse
    {
        $role = Role::findOrFail($role_id);

        $request->validate([
            'name' => 'required|string|max:255|unique:roles,name,' . $role->role_id . ',role_id'
        ]);

        $role->update([
            'name' => $request->name
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Role updated successfully.',
            'data' => $role
        ], 200);
    }

    public function destroy($role_id): JsonResponse
    {
        $role = Role::findOrFail($role_id);

        if (in_array($role->role_id, [1, 2])) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot delete default roles (Admin or Guest).'
            ], 403);
        }

        $role->delete();

        return response()->json([
            'success' => true,
            'message' => 'Role deleted successfully.'
        ], 200);
    }
}
