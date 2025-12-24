<?php

namespace App\Http\Controllers;

use App\Models\Admin;
use App\Models\Guest;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;

class AuthController extends Controller
{

    public function login(Request $request): JsonResponse
    {
        try {
            $validated = $request->validate([
                'mobile' => 'required|digits:10'
            ]);

            $mobile = $validated['mobile'];

            $admin = Admin::with('role')->where('mobile', $mobile)->first();

            if ($admin) {
                return response()->json([
                    'success' => true,
                    'message' => 'Admin login successful.',
                    'user_type' => 'admin',
                    'data' => $admin
                ], 200);
            }

            $guest = Guest::with('role')->where('mobile', $mobile)->first();

            if ($guest) {
                return response()->json([
                    'success' => true,
                    'message' => 'Guest login successful.',
                    'user_type' => 'guest',
                    'data' => $guest
                ], 200);
            }

            return response()->json([
                'success' => false,
                'message' => 'Mobile number not found.',
            ], 404);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Login failed.',
                'error' => $e->getMessage()
            ], 500);
        }
    }
}
