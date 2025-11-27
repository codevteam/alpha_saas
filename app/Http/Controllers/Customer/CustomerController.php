<?php

namespace App\Http\Controllers\Customer;

use App\Http\Controllers\Controller;
use App\Http\Requests\Customer\CustomerAddRequest;
use App\Http\Requests\Customer\CustomerDestroyRequest;
use App\Http\Requests\Customer\CustomerEditRequest;
use App\Http\Requests\Customer\CustomerInsertRequest;
use App\Http\Requests\Customer\CustomerListRequest;
use App\Http\Requests\Customer\CustomerUpdateRequest;
use App\Models\Customer;
use App\Rules\validatePhone;
use Illuminate\Http\JsonResponse;
use Inertia\Inertia;
use Inertia\Response;
use Laravel\Fortify\Features;

class CustomerController extends Controller
{
    public function index(): Response
    {
        return Inertia::render('customer/CustomerList');
    }

    public function list(CustomerListRequest $request): JsonResponse
    {
        $customer = Customer
            ::where('workspace_id', auth()->user()->workspace_id)
            ->select('id', 'name', 'phone', 'notes', 'allow_send_notification', 'profile_image', \DB::raw("CONCAT(name, ' ', phone) as title"))
            ->get();

        return response()->json($customer);
    }

    public function store(CustomerInsertRequest $request): JsonResponse
    {

        $data = $request->validate([
            'name' => 'required|string|max:255',
            'phone' => ['required', new ValidatePhone()],
            'notes' => 'nullable|string',
            'allow_send_notification' => 'nullable|numeric',
        ]);

        $customer = Customer::create($data);
        $customer->workspace_id = auth()->user()->workspace_id;
        $customer->save();

        return response()->json([
            'success' => true,
            'message' => 'اطلاعات مشتری با موفقیت ثبت شد.',
            'booking' => $customer,
        ]);
    }

    public function update(CustomerUpdateRequest $request, $id): JsonResponse
    {
        $data = $request->validate([
            'name' => 'string|max:255',
        ]);

        $customer = Customer::findOrFail($id);
        $customer->update($data);

        return response()->json([
            'success' => true,
            'message' => 'اطلاعات مشتری با موفقیت ویرایش شد.',
        ]);
    }

    public function destroy($id): JsonResponse
    {
        $customer = Customer::findOrFail($id);
        $customer->delete();

        return response()->json([
            'success' => true,
            'message' => 'اطلاعات مشتری حذف شد.',
        ]);
    }
}
