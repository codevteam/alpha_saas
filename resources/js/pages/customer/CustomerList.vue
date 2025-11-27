<script setup lang="ts">
import { useAppearance } from '@/composables/useAppearance';
import AppLayout from '@/layouts/AppLayout.vue';
import CustomerLayout from '@/layouts/customer/Layout.vue';
import { edit } from '@/routes/appearance';
import { type BreadcrumbItem } from '@/types';
import { Head } from '@inertiajs/vue3';
import { TabulatorFull as Tabulator } from 'tabulator-tables';
import { onMounted, reactive, ref, provide } from 'vue';
import TabulatorTabs from '@/components/TabulatorTabs.vue';
import {
    Dialog,
    DialogClose,
    DialogContent,
    DialogDescription,
    DialogFooter,
    DialogHeader,
    DialogTitle
} from '@/components/ui/dialog';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import axios from 'axios';
import { toast } from 'vue-sonner';
import dayjs from 'dayjs';

const { appearance } = useAppearance();
const breadcrumbItems: BreadcrumbItem[] = [
    { title: 'customer', href: edit().url }
];

const table = ref<HTMLElement | null>(null);
const tabulator = ref<any>(null);

provide('tabulator', tabulator);

const showDialog = ref(false)
const isEditing = ref(false)
const newCustomer = {
    id: null,
    name: '',
    phone: '',
    notes: '',
    allow_send_notification: null,
}
const selectedCustomer = reactive({
    id: null as number | null,
    name: '',
    phone: '',
    notes: '',
    allow_send_notification: null as number | null,
})

function handleNewClick() {
    Object.assign(selectedCustomer, newCustomer)

    isEditing.value = false
    showDialog.value = true
}

function handleEditClick(info: any) {
    Object.assign(selectedCustomer, {
        id: info.id,
        name: info.name,
        phone: info.phone,
        notes: info.notes,
        allow_send_notification: info.allow_send_notification,
    })

    isEditing.value = true
    showDialog.value = true
}

// ---- CRUD actions ----
async function saveEvent() {
    try {
        const payload = {
            id: selectedCustomer.id,
            name: selectedCustomer.name,
            phone: selectedCustomer.phone,
            notes: selectedCustomer.notes,
            allow_send_notification: selectedCustomer.allow_send_notification,
        }
        /*{ ...selectedCustomer }*/
        if (!isEditing.value) {
            const res = await axios.post('/api/customers', payload)
            toast.success(res.data.message || 'اطلاعات مشتری ثبت شد')
        } else {
            const res = await axios.put(`/api/customers/${payload.id}`, payload)
            toast.success(res.data.message || 'ویرایش انجام شد')
        }
        showDialog.value = false
        isEditing.value = false
        await loadData()
    } catch (e: any) {
        toast.error(e.response?.data?.message || 'خطا در ذخیره اطلاعات مشتری')
    }
}

async function deleteEvent() {
    if (!selectedCustomer.id) return
    try {
        const res = await axios.delete(`/api/customers/${selectedCustomer.id}`)
        toast.success(res.data.message || 'اطلاعات مشتری حذف شد')
        showDialog.value = false
        await loadData()
    } catch (e) {
        toast.error('خطا در حذف اطلاعات مشتری')
    }
}

async function loadData() {
    if (!tabulator.value) return;
    try {
        await tabulator.value.setData('/api/customers');
    } catch (e) {
        console.error('خطا در بارگذاری مجدد داده‌ها:', e);
        toast.error('بارگذاری مجدد داده‌ها ناموفق بود');
    }
}

// Tabulator
function getRealTheme(appearance: string) {
    if (appearance === 'system') {
        return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
    }
    return appearance;
}

const theme = getRealTheme(appearance.value);
if (theme === 'dark') {
    import('tabulator-tables/dist/css/tabulator_midnight.min.css');
} else {
    import('tabulator-tables/dist/css/tabulator.min.css');
}

onMounted(() => {
    tabulator.value = new Tabulator(table.value, {
        ajaxURL: '/api/customers',
        ajaxConfig: {
            method: 'GET'
        },
        reactiveData: true,
        layout: 'fitColumns',
        responsiveLayout: 'collapse',
        pagination: 'local',
        paginationSize: 10,
        height: '100%',
        columns: [
            { title: '#', formatter: 'rownum', hozAlign: 'center', sorter: false, width: 60 },
            {
                title: 'تصویر',
                field: 'profile_image',
                width: 100,
                hozAlign: 'center',
                formatter: (cell) => {
                    const url = cell.getValue();
                    if (!url) {
                        return "<div style='width:70px;height:70px;border-radius:50%;background:#ccc;display:flex;align-items:center;justify-content:center;'>?</div>"
                    }
                    return `<img src="${url}" style="width:70px;height:70px;border-radius:50%;object-fit:cover;" />`
                },
                sorter: false
            },
            { title: 'نام', field: 'name', headerFilter: 'input', sorter: 'string' },
            { title: 'شماره تماس', field: 'phone', headerFilter: 'input', sorter: 'string' },
            { title: 'یادداشت', field: 'notes', headerFilter: 'input', sorter: 'string' },
            {
                title: 'اجازه ارسال نوتیفیکیشن',
                field: 'allow_send_notification',
                hozAlign: 'center',
                formatter: 'tickCross', // چک‌باکس تصویری
                editor: true, // قابل تغییر توسط کاربر
                sorter: false,
                cellEdited: function(cell) {
                    const rowData = cell.getRow().getData();
                    const newValue = cell.getValue();
                    console.log("Checkbox changed:", rowData.id, newValue);
                    // اینجا می‌تونی درخواست به سرور بزنی برای آپدیت:
                    // fetch(`http://rezerv.test/api/customers/${rowData.id}`, {
                    //   method: "PUT",
                    //   headers: { "Content-Type": "application/json" },
                    //   body: JSON.stringify({ allow_send_notification: newValue }),
                    // });
                }
            },
            {
                title: "تنظیمات",
                hozAlign: "center",
                formatter: () => "<button class='btn-edit' style='cursor: pointer'>ویرایش</button>",
                width: 120,
                sorter: false,
                cellClick: function (e, cell) {
                    const rowData = cell.getRow().getData();
                    handleEditClick(rowData);
                }
            },
        ]
    });
});
</script>

<template>
    <AppLayout :breadcrumbs="breadcrumbItems">
        <Head title="customer" />

        <CustomerLayout>
            <div class="space-y-4 h-[90vh] flex flex-col">
                <TabulatorTabs
                    @click:add-new="handleNewClick"
                />
                <div ref="table" class="flex-1 tabulator-wrapper w-full overflow-hidden"></div>
            </div>

            <!-- Dialog -->
            <Dialog v-model:open="showDialog">
                <DialogContent>
                    <DialogHeader>
                        <DialogTitle>
                            {{ isEditing ? 'ویرایش اطلاعات مشتری' : 'افزودن مشتری جدید' }}
                        </DialogTitle>
                        <DialogDescription>
                            لطفاً اطلاعات مشتری را وارد کنید.
                        </DialogDescription>
                    </DialogHeader>

                    <div class="grid gap-3">
                        <Label for="service_name">نام مشتری</Label>
                        <Input
                            id="name"
                            v-model="selectedCustomer.name"
                            placeholder="مثلاً محمد محمدی"
                        />

                        <Label for="service_name">شماره مشتری</Label>
                        <Input
                            id="phone"
                            v-model="selectedCustomer.phone"
                            placeholder="09000000000"
                        />

                        <Label for="service_name">توضیحات</Label>
                        <Input
                            id="notes"
                            v-model="selectedCustomer.notes"
                            placeholder="..."
                        />

                        <Label for="service_name">اجازه ارسال پیام</Label>
                        <Input
                            type="checkbox"
                            id="notes"
                            v-model="selectedCustomer.allow_send_notification"
                            value="1"
                        />
                    </div>

                    <DialogFooter class="gap-2 mt-4">
                        <DialogClose as-child>
                            <Button variant="secondary">بستن</Button>
                        </DialogClose>

                        <Button @click="saveEvent">
                            {{ isEditing ? 'ذخیره تغییرات' : 'افزودن' }}
                        </Button>

                        <Button
                            v-if="isEditing"
                            variant="destructive"
                            @click.prevent="deleteEvent"
                        >
                            حذف
                        </Button>
                    </DialogFooter>
                </DialogContent>
            </Dialog>
        </CustomerLayout>
    </AppLayout>
</template>

<style scoped>
.tabulator-wrapper {
    height: 100%;
    direction: rtl;
}

.tabulator {
    height: 100% !important;
    width: 100% !important;
    direction: rtl;
    text-align: right;
}

.tabulator .tabulator-header .tabulator-col {
    text-align: center;
}

.tabulator .tabulator-cell {
    text-align: center;
}
</style>
