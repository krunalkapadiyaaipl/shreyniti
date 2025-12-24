<?php

namespace App\Imports;

use App\Models\Guest;
use Maatwebsite\Excel\Concerns\ToModel;
use Maatwebsite\Excel\Concerns\WithHeadingRow;

class GuestImport implements ToModel, WithHeadingRow
{
    public $adminId;
    public $successCount = 0;
    public $duplicateCount = 0;
    public $duplicateData = [];

    public function __construct($adminId)
    {
        $this->adminId = $adminId;
    }

  public function model(array $row)
{

    $mobile = isset($row['mobile']) ? trim((string)$row['mobile']) : null;


    if (is_numeric($mobile) && strpos($mobile, 'E') !== false) {
        $mobile = number_format($mobile, 0, '', '');
    }

    $mobile = (string) $mobile;
    $exists = Guest::where('mobile', $mobile)->first();

    if ($exists) {
        $this->duplicateCount++;
        $this->duplicateData[] = [
            'name'   => $row['name'] ?? null,
            'mobile' => $mobile,
            'email'  => $row['email'] ?? null,
        ];
        return null;
    }

    $this->successCount++;

    return new Guest([
        'role_id'  => 2,
        'admin_id' => $this->adminId,
        'name'     => $row['name'] ?? null,
        'mobile'   => $mobile,
        'email'    => $row['email'] ?? null,
    ]);
}

}
