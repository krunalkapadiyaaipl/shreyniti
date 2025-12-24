<?php

namespace App\Http\Controllers;

use App\Models\Guest;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;
use Maatwebsite\Excel\Facades\Excel;
use App\Imports\GuestImport;

class GuestController extends Controller
{

  public function index(): JsonResponse

  {

    try {

      $guests = Guest::with(['role', 'admin'])->get();

      return response()->json([

        'success' => true,

        'message' => 'Guests fetched successfully.',

        'data' => $guests

      ], 200);

    } catch (Exception $e) {

      return response()->json([

        'success' => false,

        'message' => 'Failed to load guests.',

        'error' => $e->getMessage()

      ], 500);

    }

  }

  public function store(Request $request): JsonResponse

{

  try {

    $validated = $request->validate([

      'role_id' => 'required|exists:roles,role_id',

      'admin_id' => 'required|exists:admins,admin_id',

      'name'   => 'required|string|max:255',

      'mobile'  => 'required|regex:/^[0-9]{10,15}$/|unique:guests,mobile',

      'email'  => 'nullable|email|unique:guests,email',

    ], [

      'mobile.regex' => 'The mobile number must be between 10 to 15 digits.',

      'mobile.required' => 'The mobile number field is required.',

      'mobile.unique' => 'This mobile number is already registered.',

    ]);

    $guest = Guest::create($validated);

    return response()->json([

      'success' => true,

      'message' => 'Guest added successfully.',

      'data' => $guest->load(['role', 'admin'])

    ], 201);


  } catch (Exception $e) {

    return response()->json([

      'success' => false,

      'message' => 'Failed to add guest.',

      'error' => $e->getMessage()

    ], 500);

  }

}


  public function show($id): JsonResponse

  {

    try {

      $guest = Guest::with(['role', 'admin'])->findOrFail($id);

      return response()->json([

        'success' => true,

        'message' => 'Guest details fetched successfully.',

        'data' => $guest

      ], 200);



    } catch (Exception $e) {

      return response()->json([

        'success' => false,

        'message' => 'Failed to fetch guest.',

        'error' => $e->getMessage()

      ], 500);

    }

  }

  public function update(Request $request, $id): JsonResponse

{

  try {

    $guest = Guest::findOrFail($id);

    $validated = $request->validate([

      'role_id' => 'nullable|exists:roles,role_id',

      'admin_id' => 'nullable|exists:admins,admin_id',

      'name'   => 'nullable|string|max:255',

      'mobile'  => 'nullable|regex:/^[0-9]{10,15}$/|unique:guests,mobile,' . $guest->guest_id . ',guest_id',

      'email'  => 'nullable|email|unique:guests,email,' . $guest->guest_id . ',guest_id',

    ], [

      'mobile.regex' => 'The mobile number must be between 10 to 15 digits.',

      'mobile.unique' => 'This mobile number is already registered.',

    ]);


    $guest->update($validated);

    return response()->json([

      'success' => true,

      'message' => 'Guest updated successfully.',

      'data' => $guest->load(['role', 'admin'])

    ], 200);


  } catch (Exception $e) {

    return response()->json([

      'success' => false,

      'message' => 'Failed to update guest.',

      'error' => $e->getMessage()

    ], 500);

  }

}

  public function destroy($id): JsonResponse

  {

    try {

      $guest = Guest::findOrFail($id);

      $guest->delete();


      return response()->json([

        'success' => true,

        'message' => 'Guest deleted successfully.'

      ], 200);


    } catch (Exception $e) {

      return response()->json([

        'success' => false,

        'message' => 'Failed to delete guest.',

        'error' => $e->getMessage()

      ], 500);

    }

  }


public function import(Request $request): JsonResponse

{

  try {

    $request->validate([

      'file' => 'required|mimes:xlsx,xls,csv',

      'admin_id' => 'required|exists:admins,admin_id'

    ]);

    $adminId = $request->admin_id;

    $import = new GuestImport($adminId);

    Excel::import($import, $request->file('file'));


    return response()->json([

      'success' => true,

      'message' => 'Guests imported successfully.',

      'total_success_count' => $import->successCount,

      'total_duplicate_count' => $import->duplicateCount,

      'duplicate_entries' => $import->duplicateData

    ], 200);



  } catch (Exception $e) {

    return response()->json([

      'success' => false,

      'message' => 'Import failed.',

      'error' => $e->getMessage()

    ], 500);

  }

}

}
