<?php

namespace App\Http\Controllers;

use App\Models\Need;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class NeedController extends Controller
{

    public function index(): JsonResponse
    {
        
        $needs = Need::with(['admin'])->get();
        return response()->json([
            'success' => true,
            'data' => $needs
        ]);
    }

    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'need_name' => 'required|array|min:1',
            'need_name.*' => 'string|max:255',
            'admin_id' => 'required|exists:admins,admin_id'
        ]);

        $need = Need::create([
            'need_name' => $validated['need_name'],
            'admin_id' => $validated['admin_id']
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Need created successfully',
            'data' => $need
        ]);
    }

    public function show($id): JsonResponse
    {
        $need = Need::find($id);

        if (!$need) {
            return response()->json(['success' => false, 'message' => 'Need not found'], 404);
        }

        return response()->json(['success' => true, 'data' => $need]);
    }

    public function update(Request $request, $id): JsonResponse
    {
        $need = Need::find($id);
        if (!$need) {
            return response()->json(['success' => false, 'message' => 'Need not found'], 404);
        }

        $validated = $request->validate([
            'need_name' => 'required|array|min:1',
            'need_name.*' => 'string|max:255',
            'admin_id' => 'required|exists:admins,admin_id'
        ]);

        $need->update([
            'need_name' => $validated['need_name'],
            'admin_id' => $validated['admin_id']
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Need updated successfully',
            'data' => $need
        ]);
    }

    public function destroy($id): JsonResponse
    {
        $need = Need::find($id);

        if (!$need) {
            return response()->json(['success' => false, 'message' => 'Need not found'], 404);
        }

        $need->delete();

        return response()->json([
            'success' => true,
            'message' => 'Need deleted successfully'
        ]);
    }
}
