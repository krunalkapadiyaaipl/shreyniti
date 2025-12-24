<?php

namespace App\Http\Controllers;

use App\Models\DressCode;
use App\Models\Event;
use App\Models\Need;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Exception;
use Illuminate\Support\Facades\File;
use Barryvdh\DomPDF\Facade\Pdf;
use App\Models\Invite;


class EventController extends Controller
{
    private $uploadPath = 'new/event_photos';
    private $fullPath;

    public function __construct()
    {
        $this->fullPath = public_path($this->uploadPath);

        if (!File::isDirectory($this->fullPath)) {
            File::makeDirectory($this->fullPath, 0777, true, true);
        }
    }


private function convertToArray($value)
{

    if ($value === null) {
        return [];
    }


    if (is_int($value)) {
        return [$value];
    }


    if (is_string($value) && is_numeric($value)) {
        return [(int)$value];
    }

    if (is_string($value)) {
        return array_map('intval', array_filter(explode(',', $value)));
    }


    if (is_array($value)) {


        if (count($value) === 1 && is_string($value[0])) {
            return array_map('intval', array_filter(explode(',', $value[0])));
        }


        return array_map('intval', $value);
    }

    return [];
}

    public function index(): JsonResponse
    {
        try {
            $events = Event::with('admin')->get();

            foreach ($events as $event) {

                $event->dc_ids   = $this->convertToArray($event->dc_ids);
                $event->need_ids = $this->convertToArray($event->need_ids);

                $event->need_details = Need::whereIn('need_id', $event->need_ids)->get();
                $event->dc_details = DressCode::whereIn('dc_id', $event->dc_ids)->get();
            }

            return response()->json([
                'success' => true,
                'message' => 'Events fetched successfully',
                'data' => $events
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }

    public function store(Request $request): JsonResponse
    {
        try {
            $photosArr = [];

            if ($request->hasFile('photo')) {
                foreach ($request->file('photo') as $photo) {
                    $fileName = time() . rand(1000,9999) . '.' . $photo->getClientOriginalExtension();
                    $photo->move($this->fullPath, $fileName);
                    $photosArr[] = asset($this->uploadPath.'/'.$fileName);
                }
            }

            $event = Event::create([
                'admin_id'       => $request->admin_id,
                'event_name'     => $request->event_name,
                'evt_date'       => $request->evt_date,
                'evt_time'       => $request->evt_time,
                'evt_place'      => $request->evt_place,
                'person_count'     => $request->person_count,
                'groom_name'     => $request->groom_name,
                'bride_name'     => $request->bride_name,
                'photo'          => $photosArr,
                'evt_description'=> $request->evt_description,
                'dc_ids'         => $this->convertToArray($request->dc_ids),
                'need_ids'       => $this->convertToArray($request->need_ids),
            ]);

            $event->need_details = Need::whereIn('need_id', $event->need_ids)->get();
            $event->dc_details = DressCode::whereIn('dc_id', $event->dc_ids)->get();

            return response()->json([
                'success' => true,
                'message' => 'Event created successfully',
                'data' => $event
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }

    public function update(Request $request, $id): JsonResponse
    {
        try {
            $event = Event::findOrFail($id);

            $photosArr = $event->photo ?? [];

            if ($request->hasFile('photo')) {
                foreach ($request->file('photo') as $photo) {
                    $fileName = time() . rand(1000,9999) . '.' . $photo->getClientOriginalExtension();
                    $photo->move($this->fullPath, $fileName);
                    $photosArr[] = asset($this->uploadPath.'/'.$fileName);
                }
            }

            $event->update([
                'admin_id'       => $request->admin_id ?? $event->admin_id,
                'event_name'     => $request->event_name ?? $event->event_name,
                'evt_date'       => $request->evt_date ?? $event->evt_date,
                'evt_time'       => $request->evt_time ?? $event->evt_time,
                'evt_place'      => $request->evt_place ?? $event->evt_place,
                'person_count'     => $request->person_count ?? $event->person_count,
                'groom_name'     => $request->groom_name ?? $event->groom_name,
                'bride_name'     => $request->bride_name ?? $event->bride_name,
                'photo'          => $photosArr,
                'evt_description'=> $request->evt_description ?? $event->evt_description,
                'dc_ids'         => $this->convertToArray($request->dc_ids ?? $event->dc_ids),
                'need_ids'       => $this->convertToArray($request->need_ids ?? $event->need_ids),
            ]);

            $event->need_details = Need::whereIn('need_id', $event->need_ids)->get();
            $event->dc_details = DressCode::whereIn('dc_id', $event->dc_ids)->get();

            return response()->json([
                'success' => true,
                'message' => 'Event updated successfully',
                'data' => $event
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }


    public function destroy($id): JsonResponse
    {
        try {
            Event::findOrFail($id)->delete();

            return response()->json([
                'success' => true,
                'message' => 'Event deleted successfully'
            ]);

        } catch (Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 500);
        }
    }


public function exportEventPdf($id)
{
    try {

        $event = Event::findOrFail($id);

        $invites = Invite::with('guest')
            ->where('evt_id', $id)
            ->get();

        $totalInvited = $invites->sum('person_count');


        $totalAttended = $invites->where('attending', 1)->sum('person_count');

        $pdf = Pdf::loadView('events.event_pdf', [
            'event'         => $event,
            'invites'       => $invites,
            'totalInvited'  => $totalInvited,
            'totalAttended' => $totalAttended,
        ]);

        return $pdf->download('event-'.$event->event_name.'.pdf');

    } catch (Exception $e) {
        return response()->json([
            'success' => false,
            'message' => $e->getMessage()
        ], 500);
    }
}




}
