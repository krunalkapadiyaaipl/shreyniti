<?php

namespace App\Http\Controllers;

use App\Models\Invite;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;

class InviteController extends Controller
{

    public function index(): JsonResponse
    {
        try {
            $invites = Invite::with(['admin','guest','event','invitation'])->get();

            foreach ($invites as $invite) {
                if ($invite->event && is_array($invite->event->photo)) {
                    $invite->event->photo = array_map(function ($path) {
                        return asset('new/' . $path);
                    }, $invite->event->photo);
                }
            }

            return response()->json([
                'success' => true,
                'message' => 'Invites fetched successfully.',
                'data'    => $invites,
            ]);
        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch invites.',
                'error'   => $e->getMessage(),
            ]);
        }
    }


    public function store(Request $request): JsonResponse
    {
        try {
            $validated = $request->validate([
                'admin_id' => 'required|exists:admins,admin_id',
                'guest_id' => 'required|exists:guests,guest_id',
                'evt_id'   => 'required|exists:events,evt_id',
                'invitation_id'   => 'nullable|exists:invitations,invitation_id',
                'person_count' => 'nullable|integer',
                'need'     => 'nullable|array',
                'need.*'   => 'string|max:255',
                'status'   => 'nullable|in:0,1,2',
            ]);


            if (is_string($validated['need'] ?? null)) {
                $validated['need'] = json_decode($validated['need'], true);
            }

            $invite = Invite::create($validated);

            return response()->json([
                'success' => true,
                'message' => 'Invite created successfully.',
                'data'    => $invite->load(['admin','guest','event','invitation']),
            ], 201);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to create invite.',
                'error'   => $e->getMessage(),
            ], 500);
        }
    }



    public function show($id): JsonResponse
    {
        try {
            $invite = Invite::with(['admin','guest','event','invitation'])->findOrFail($id);

            if ($invite->event && is_array($invite->event->photo)) {
                $invite->event->photo = array_map(function ($path) {
                    return asset('new/' . $path);
                }, $invite->event->photo);
            }

            return response()->json([
                'success' => true,
                'message' => 'Invite details fetched successfully.',
                'data'    => $invite,
            ]);
        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to fetch invite.',
                'error'   => $e->getMessage(),
            ], 500);
        }
    }



    public function update(Request $request, $id): JsonResponse
    {
        try {
            $invite = Invite::findOrFail($id);

            $validated = $request->validate([
                'admin_id' => 'nullable|exists:admins,admin_id',
                'guest_id' => 'nullable|exists:guests,guest_id',
                'evt_id'   => 'nullable|exists:events,evt_id',
                'invitation_id'   => 'nullable|exists:invitations,invitation_id',
                'person_count' => 'nullable|integer',
                'need'     => 'nullable|array',
                'need.*'   => 'string|max:255',
                'status'   => 'nullable|in:0,1,2',
            ]);

            $invite->update($validated);

            return response()->json([
                'success' => true,
                'message' => 'Invite updated successfully.',
                'data'    => $invite->load(['admin','guest','event','invitation']),
            ]);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to update invite.',
                'error'   => $e->getMessage(),
            ], 500);
        }
    }



    public function destroy($id): JsonResponse
    {
        try {
            $invite = Invite::findOrFail($id);
            $invite->delete();

            return response()->json([
                'success' => true,
                'message' => 'Invite deleted successfully.',
            ]);

        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'Failed to delete invite.',
                'error'   => $e->getMessage(),
            ], 500);
        }
    }
}
