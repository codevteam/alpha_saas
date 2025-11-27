<?php

namespace App\Services;


use Illuminate\Http\UploadedFile;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;
use Intervention\Image\ImageManagerStatic as Image;
use App\Models\TempFile;


class UploadService
{
    protected $allowed = ['image/jpeg', 'image/png'];
    protected $maxSize = 2 * 1024 * 1024; // 2MB


    public function uploadTemp(UploadedFile $file)
    {
// basic size check
        if ($file->getSize() > $this->maxSize) {
            throw new \Exception('File too large');
        }


// real mime detection
        $finfo = finfo_open(FILEINFO_MIME_TYPE);
        $mime = finfo_file($finfo, $file->getRealPath());
        finfo_close($finfo);


        if (!in_array($mime, $this->allowed)) {
            throw new \Exception('Invalid mime type');
        }


// compute hash
        $hash = hash_file('sha256', $file->getRealPath());


// uuid
        $uuid = (string)Str::uuid();


// optimize and resize
        $image = Image::make($file->getRealPath());
        $image->orientate();
        $image->resize(600, null, function ($constraint) {
            $constraint->aspectRatio();
            $constraint->upsize();
        });


        $ext = $mime === 'image/png' ? 'png' : 'jpg';
        $filename = $uuid . '.' . $ext;
        $disk = 'temp';
        $path = $filename;


// save to disk (as string)
        $encoded = $image->encode($ext, 80);
        Storage::disk($disk)->put($path, (string)$encoded);


// store DB record
    }
}
