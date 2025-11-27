<?php
namespace App\Http\Controllers\Api;


use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Services\UploadService;


class UploadController extends Controller
{
    protected $service;
    public function __construct(UploadService $service)
    {
        $this->service = $service;
    }


    public function uploadTemp(Request $request)
    {
        $request->validate(['file' => 'required|file']);
        try {
            $res = $this->service->uploadTemp($request->file('file'));
            return response()->json(['success' => true, 'data' => $res]);
        } catch (\Exception $e) {
            return response()->json(['success' => false, 'message' => $e->getMessage()], 422);
        }
    }


// serve signed temp file
    public function serveTemp(Request $request, $uuid)
    {
        $t = $request->query('t');
        $token = $request->query('token');


        if (!$t || !$token) return response('Forbidden', 403);


// time limit 300 seconds
        if (abs(now()->timestamp - (int)$t) > 300) return response('Expired', 403);


        $expected = hash_hmac('sha256', $uuid . '|' . $t, config('app.key'));
        if (!hash_equals($expected, $token)) return response('Forbidden', 403);


        $temp = \App\Models\TempFile::where('uuid', $uuid)->firstOrFail();
        $disk = $temp->disk;
        $path = $temp->path;


        if (!\Storage::disk($disk)->exists($path)) return response('Not found', 404);


        $mime = $temp->mime;
        $stream = \Storage::disk($disk)->readStream($path);


        return response()->stream(function () use ($stream) {
            fpassthru($stream);
        }, 200, [
            'Content-Type' => $mime,
            'Content-Length' => $temp->size,
            'Cache-Control' => 'no-cache, no-store, must-revalidate',
        ]);
    }
}
