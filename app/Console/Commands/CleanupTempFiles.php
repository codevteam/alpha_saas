<?php

namespace App\Console\Commands;


use Illuminate\Console\Command;
use App\Models\TempFile;
use Illuminate\Support\Facades\Storage;


class CleanupTempFiles extends Command
{
    protected $signature = 'temp:cleanup {hours=2}';
    protected $description = 'Delete temp files older than N hours';


    public function handle()
    {
        $hours = (int)$this->argument('hours');
        $cut = now()->subHours($hours);
        $files = TempFile::where('used', false)->where('created_at', '<', $cut)->get();
        foreach ($files as $f) {
            Storage::disk($f->disk)->delete($f->path);
            $f->delete();
        }
        $this->info('Done');
    }
}
