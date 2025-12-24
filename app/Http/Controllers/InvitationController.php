<?php

namespace App\Http\Controllers;

use App\Models\Invitation;
use Illuminate\Http\Request;

class InvitationController extends Controller
{

    public function index()
    {
        return response()->json([
            'success' => true,
            'data' => Invitation::all()
        ]);
    }


    public function store(Request $request)
    {
        $request->validate([
            'invitation_received' => 'required|in:yes,no',
        ]);

        $invitation = Invitation::create([
            'invitation_received' => $request->invitation_received,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Invitation created successfully.',
            'data' => $invitation
        ]);
    }


    public function show($id)
    {
        $invitation = Invitation::find($id);

        if (!$invitation) {
            return response()->json(['success' => false, 'message' => 'Not found'], 404);
        }

        return response()->json(['success' => true, 'data' => $invitation]);
    }


    public function update(Request $request, $id)
    {
        $request->validate([
            'invitation_received' => 'required|in:yes,no',
        ]);

        $invitation = Invitation::find($id);

        if (!$invitation) {
            return response()->json(['success' => false, 'message' => 'Not found'], 404);
        }

        $invitation->update([
            'invitation_received' => $request->invitation_received,
        ]);

        return response()->json([
            'success' => true,
            'message' => 'Invitation updated successfully.',
            'data' => $invitation
        ]);
    }


    public function destroy($id)
    {
        $invitation = Invitation::find($id);

        if (!$invitation) {
            return response()->json(['success' => false, 'message' => 'Not found'], 404);
        }

        $invitation->delete();

        return response()->json([
            'success' => true,
            'message' => 'Invitation deleted successfully.'
        ]);
    }
}
