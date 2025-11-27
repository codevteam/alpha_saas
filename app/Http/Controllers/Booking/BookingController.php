<?php

namespace App\Http\Controllers\Booking;

use App\Http\Controllers\Controller;
use App\Http\Requests\Booking\BookingAddRequest;
use App\Http\Requests\Booking\BookingDestroyRequest;
use App\Http\Requests\Booking\BookingEditRequest;
use App\Http\Requests\Booking\BookingInsertRequest;
use App\Http\Requests\Booking\BookingListRequest;
use App\Http\Requests\Booking\BookingUpdateRequest;
use App\Models\Booking;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\RedirectResponse;
use Inertia\Inertia;
use Inertia\Response;
use Laravel\Fortify\Features;

class BookingController extends Controller
{

    public function index(): Response
    {
        return Inertia::render('booking/BookingList');
    }

    public function list(BookingListRequest $request): JsonResponse
    {
        $bookings = Booking
            ::where('workspace_id', auth()->user()->workspace_id)
            ->select('id', 'service_name', 'start_time', 'end_time', 'customer_id')
            ->get();

        return response()->json($bookings);
    }

    public function store(BookingAddRequest $request): JsonResponse
    {

        $data = $request->validate([
            'service_name' => 'required|string|max:255',
            'customer_id' => 'integer|exists:customers,id',
            'start_time' => 'required|date',
            'end_time' => 'required|date|after_or_equal:start_time',
        ]);

        $booking = Booking::create($data);
        $booking->workspace_id = auth()->user()->workspace_id;
        $booking->staff_id = auth()->user()->id;
        $booking->save();

        return response()->json([
            'success' => true,
            'message' => 'رویداد با موفقیت ثبت شد.',
            'booking' => $booking,
        ]);
    }

    public function update(BookingUpdateRequest $request, $id): JsonResponse
    {
        $data = $request->validate([
            'service_name' => 'string|max:255',
            'customer_id' => 'integer|exists:customers,id',
            'start_time' => 'date',
            'end_time' => 'date|after_or_equal:start_time',
        ]);

        $booking = Booking::findOrFail($id);
        $booking->update($data);

        return response()->json([
            'success' => true,
            'message' => 'رویداد با موفقیت ویرایش شد.',
        ]);
    }

    public function destroy($id): JsonResponse
    {
        $booking = Booking::findOrFail($id);
        $booking->delete();

        return response()->json([
            'success' => true,
            'message' => 'رویداد حذف شد.',
        ]);
    }

}
