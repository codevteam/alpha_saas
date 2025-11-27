<?php
public function __construct(UploadService $u)
{
    $this->u = $u;
}


public function store(Request $request)
{
    $data = $request->validate([
        'name' => 'required|string',
        'phone' => 'nullable|string',
        'profile_image_uuid' => 'nullable|string'
    ]);


    $customer = Customer::create([
        'name' => $data['name'],
        'phone' => $data['phone'] ?? null,
    ]);


    if (!empty($data['profile_image_uuid'])) {
        $path = $this->u->finalizeToCustomer($customer->id, $data['profile_image_uuid']);
        $customer->profile_image = $path;
        $customer->save();
    }


    return response()->json(['success' => true, 'data' => $customer]);
}


public function update(Request $request, $id)
{
    $data = $request->validate([
        'name' => 'required|string',
        'phone' => 'nullable|string',
        'profile_image_uuid' => 'nullable|string'
    ]);


    $customer = Customer::findOrFail($id);
    $customer->name = $data['name'];
    $customer->phone = $data['phone'] ?? null;


    if (!empty($data['profile_image_uuid'])) {
        $path = $this->u->finalizeToCustomer($customer->id, $data['profile_image_uuid']);
// remove old if exists
        if ($customer->profile_image) {
            \Storage::disk('public')->delete($customer->profile_image);
        }
        $customer->profile_image = $path;
    }


    $customer->save();


    return response()->json(['success' => true, 'data' => $customer]);
}
}
