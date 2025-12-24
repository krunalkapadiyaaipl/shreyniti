<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <title>Event PDF</title>

    <style>
        body {
            font-family: sans-serif;
            font-size: 14px;
            border: 2px solid #f39c12;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th,
        td {
            border: 1px solid #555;
            padding: 6px;
        }

        th {
            background: #f1f1f1;
        }

        h2 {
            text-align: center;
            margin-bottom: 0px;
        }

        h3 {
            text-align: center;
            margin-bottom: 5px;
            margin-top: 0;
            font-size: 22px;
            font-weight: bold;
            line-height: 15px;
            color: #f39c12
        }

        .box {
            padding: 10px;
            margin-top: 10px;
        }

        .summary-container {
            margin-top: 20px;
            display: flex;
            gap: 10px;
        }

        .card {
            padding: 12px;
            border-radius: 8px;
            color: #fff;
            text-align: center;
            font-size: 16px;
        }

        .card1 {
            padding-left: 2px;
            padding-right: 2px;
        }

        .total {
            background: #f39c12;
        }

        .attending {
            background: #27ae60;
        }

        .pending {
            background: #3498db;
        }

        .declined {
            background: #e74c3c;
        }

        .yellow {
            background: #968506
        }

        .orange {
            background: #fb7742
        }

        .maroon {
            background: #5e2a3a
        }

        .blue {
            background: #2a3a5e
        }

        .small-text {
            font-size: 14px;
            margin-top: 10px;
        }
    </style>
</head>

<body>

    <h2>Event Details</h2>

    <div class="box">
        <h3 style="background-color: #f39c12; color:#fff; padding:15px 12px 12px 12px; margin-top:0; border-radius:12px">
            {{ $event->event_name }} </h3>
        <div style="display: flex">
            <div style="width: 48%; float:left; margin-right:1%">
                <p style="font-size: 15px">Date & Time: <strong>{{ $event->evt_time }}</strong> </p>
                <p style="font-size: 15px">Event Place: <strong>{{ $event->evt_place }} </strong> </p>
            </div>

            <div style="width: 48%; float:left; margin-right:1%">
                <p style="font-size: 15px; text-align: right"> Groom Name: <strong>{{ $event->groom_name }} </strong>
                </p>
                <p style="font-size: 15px; text-align: right"> Bride Name: <strong> {{ $event->bride_name }} </strong>
                </p>
            </div>
            <div style="clear: both"></div>
        </div>
        <div style="clear: both"></div>
    </div>

    @php
        $totalAttended = 0;
        $attendingPersons = 0;
        $pendingPersons = 0;
        $declinedPersons = 0;

        foreach ($invites as $inv) {
            if ($inv->status == 1) {

                $attendingCount = 1;
                $needValue = $inv->need;


                if (is_array($needValue)) {
                    foreach ($needValue as $item) {

                        if (is_string($item) && preg_match('/Guests:\s*(\d+)\s*people/i', $item, $matches)) {
                            $attendingCount = (int) $matches[1];
                            break;
                        }
                    }
                }

                elseif (is_string($needValue)) {
                    if (preg_match('/Guests:\s*(\d+)\s*people/i', $needValue, $matches)) {
                        $attendingCount = (int) $matches[1];
                    }
                }

                $totalAttended += $attendingCount;
                $attendingPersons += $attendingCount;
            } elseif ($inv->status == 0) {

                $pendingPersons += $inv->person_count;
            } elseif ($inv->status == 2) {

                $declinedPersons += $inv->person_count;
            }
        }

        $totalInvited = $invites->sum('person_count');
        $attendingRSVPs = $invites->where('status', 1)->count();
        $pendingRSVPs = $invites->where('status', 0)->count();
        $declinedRSVPs = $invites->where('status', 2)->count();
    @endphp
    

    <div class="summary-container" style="display:flex; justify-content:space-between">

        <div class="card total" style="width:20%; margin-right:1%; margin-left:1%; float:left">
            <strong style="font-size: 18px">{{ $invites->count() }}</strong>
            <div>Total RSVPs</div>
        </div>


        <div class="card attending" style="width:20%; margin-right:1%; float:left">
            <strong style="font-size: 18px">{{ $attendingPersons }}</strong>
            <div>Attending Guests</div>
        </div>


        <div class="card pending" style="width:20%; margin-right:1%; float:left">
            <strong style="font-size: 18px">{{ $pendingRSVPs }}</strong>
            <div>Pending Guests</div>
        </div>


        <div class="card declined" style="width:20%; margin-right:2%; float:left">
            <strong style="font-size: 18px">{{ $declinedRSVPs }}</strong>
            <div>Declined Guests</div>
        </div>
        <div style="clear: both"></div>
    </div>


    <div class="small-text" style="margin-left:8px; margin-top:10px; display:flex;">

        <div class="card card1 yellow" style="width: 23%; margin-right:1%; margin-left:0%; float:left">
            <strong>Attending:</strong> <br />
            {{ $attendingRSVPs }} RSVPs
            ({{ $attendingPersons }} guests)

        </div>

        <div class="card card1 blue" style="width: 23%; margin-right:1%; margin-left:0%; float:left">
            <strong>Pending:</strong> <br />
            {{ $pendingRSVPs }} RSVPs
            ({{ $pendingPersons }} guests)

        </div>
        <div class="card card1 orange" style="width: 23%; margin-right:1%; margin-left:0%; float:left ">
            <strong>Declined:</strong> <br />
            {{ $declinedRSVPs }} RSVPs
            ({{ $declinedPersons }} guests)
        </div>

        <div class="card card1 maroon" style="width: 23%; margin-right:1%; margin-left:0%; float:left">
            <strong>Total Invited:</strong> <br /> {{ $totalInvited }}
        </div>
        <div style="clear: both"></div>
    </div>

    <h3 style="margin-top:50px;">Guest List</h3>

    <table>
        <thead>
            <tr>
                <th>#</th>
                <th>Guest Name</th>
                <th>Mobile</th>
                <th>Invited Guests</th>
                <th>Attending Guests</th>
                <th>Status</th>
            </tr>
        </thead>

        <tbody>
            @foreach ($invites as $key => $inv)
                <tr>
                    <td>{{ $key + 1 }}</td>
                    <td>{{ $inv->guest->name ?? 'N/A' }}</td>
                    <td>{{ $inv->guest->mobile ?? 'N/A' }}</td>
                    <td>{{ $inv->person_count }}</td>

                    <td>
                        @php
                            $attendingCount = '-';

                            if ($inv->status == 1) {
                                $needValue = $inv->need;
                                $attendingCount = 1;


                                if (is_array($needValue)) {
                                    foreach ($needValue as $item) {

                                        if (
                                            is_string($item) &&
                                            preg_match('/Guests:\s*(\d+)\s*people/i', $item, $matches)
                                        ) {
                                            $attendingCount = (int) $matches[1];
                                            break;
                                        }
                                    }
                                }

                                elseif (is_string($needValue)) {
                                    if (preg_match('/Guests:\s*(\d+)\s*people/i', $needValue, $matches)) {
                                        $attendingCount = (int) $matches[1];
                                    }
                                }
                            }
                        @endphp

                        {{ $attendingCount }}
                    </td>

                    <td>
                        @if ($inv->status == 1)
                            Attending
                        @elseif($inv->status == 0)
                            Pending
                        @elseif ($inv->status == 2)
                            Declined
                        @endif
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>

    <div class="box">
        {{-- Additional summary if needed --}}
    </div>

</body>

</html>
