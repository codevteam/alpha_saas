<script setup lang="ts">
import faLocale from '@fullcalendar/core/locales/fa';
import dayGridPlugin from '@fullcalendar/daygrid';
import interactionPlugin, { Draggable } from '@fullcalendar/interaction';
import listPlugin from '@fullcalendar/list';
import timeGridPlugin from '@fullcalendar/timegrid';
import FullCalendar from '@fullcalendar/vue3';
import axios from 'axios';
import dayjs from 'dayjs';
import jalaliday from 'jalaliday';
import { computed, onMounted, reactive, ref, watch } from 'vue';
import { toast } from 'vue-sonner';
import DatePicker from 'vue3-persian-datepicker';

import { Button } from '@/Components/ui/button';
import {
    Dialog,
    DialogClose,
    DialogContent,
    DialogDescription,
    DialogFooter,
    DialogHeader,
    DialogTitle
} from '@/Components/ui/dialog';
import { Input } from '@/Components/ui/input';
import { Label } from '@/Components/ui/label';
import AppLayout from '@/layouts/AppLayout.vue';
import BookingLayout from '@/layouts/booking/Layout.vue';
import Multiselect from '@vueform/multiselect';
import '@vueform/multiselect/themes/default.css';

dayjs.extend(jalaliday);
dayjs.locale('fa');

// ---- data ----
const events = ref<any[]>([]);
const showDialog = ref(false);
const isEditing = ref(false);
const customers = ref<any[]>([]);

const customer_options = computed(() =>
    customers.value.map((c: any) => ({
        // تبدیل value به رشته تا همیشه با selectedEvent هم‌نوع باشه
        value: String(c.id),
        name: c.title,
        image: c.profile_image ?? null,
    }))
)
const searchFilter = (option: any, search: string) =>
    option.name?.toLowerCase().includes(search.toLowerCase());

// selectedEvent به‌صورت reactive نگه‌داشته میشه (رشته‌ها برای ارسال به سرور)
const selectedEvent = reactive({
    id: null as number | null,
    service_name: '',
    customer: [],
    customer_id: '',
    date: '', // تاریخ انتخاب‌شده (فقط روز)
    start_hour: '', // ساعت شروع
    end_hour: '', // ساعت پایان
    start_time: '', // ترکیب‌شده برای ذخیره نهایی
    end_time: ''
});

// ---- calendar options ----
const calendarOptions = reactive({
    plugins: [dayGridPlugin, timeGridPlugin, listPlugin, interactionPlugin],
    initialView: 'timeGridWeek',
    locale: faLocale,
    direction: 'rtl',
    height: '100%',
    editable: true, // ← فعال کردن drag و resize
    droppable: true, // ← دراپ از بیرون (درصورت نیاز)
    eventStartEditable: true,
    eventDurationEditable: true,
    eventResizableFromStart: true,
    headerToolbar: {
        left: 'prev,next today',
        center: 'title',
        right: 'dayGridMonth,timeGridWeek,timeGridDay,listMonth'
    },
    buttonText: {
        today: 'امروز',
        month: 'ماه',
        week: 'هفته',
        day: 'روز',
        list: 'لیست'
    },
    events,
    eventContent(arg) {
        const custImg = arg.event.extendedProps.customer_image;

        const start = arg.event.start
            ? dayjs(arg.event.start).format("HH:mm")
            : "";
        const end = arg.event.end
            ? dayjs(arg.event.end).format("HH:mm")
            : "";

        // container اصلی
        const wrapper = document.createElement("div");
        wrapper.style.display = "flex";
        wrapper.style.flexDirection = "column";
        wrapper.style.gap = "2px";

        // --- ردیف اول: ساعت + عکس مشتری ---
        const row1 = document.createElement("div");
        row1.style.display = "flex";
        row1.style.alignItems = "center";
        row1.style.gap = "6px";

        // متن [09:30 - 10:30]
        const timeEl = document.createElement("div");
        timeEl.innerText = ` ${start} - ${end} `;
        timeEl.style.fontSize = "11px";
        timeEl.style.fontWeight = "500";

        row1.appendChild(timeEl);

        // عکس مشتری (دایره)
        if (custImg) {
            const img = document.createElement("img");
            img.src = custImg;
            img.style.width = "22px";
            img.style.height = "22px";
            img.style.borderRadius = "50%";
            img.style.objectFit = "cover";
            img.style.border = "1px solid #ddd";
            row1.appendChild(img);
        }

        // --- ردیف دوم: عنوان ---
        const row2 = document.createElement("div");
        row2.innerText = arg.event.title;
        row2.style.fontSize = "12px";
        row2.style.fontWeight = "600";

        wrapper.appendChild(row1);
        wrapper.appendChild(row2);

        return { domNodes: [wrapper] };
    },
    dateClick: handleDateClick,
    eventClick: handleEventClick,
    eventDrop: handleEventDrop,
    eventResize: handleEventResize,
    drop: handleExternalDrop
});

// ---- load events ----
async function loadEvents() {
    try {
        const res = await axios.get('/api/bookings');
        events.value = res.data.map((b: any) => ({
            id: b.id,
            title: b.service_name,
            customer_id: b.customer_id,
            customer_image: customers.value.find(c => c.id === b.customer_id)?.profile_image ?? null,
            start: b.start_time,
            end: b.end_time
        }));
    } catch (e) {
        toast.error('خطا در دریافت داده‌ها');
    }
}

// onMounted(loadEvents)
onMounted(async () => {
    await loadCustomers();
    await loadEvents();

    // تعریف drag از بیرون (لیست سرویس‌ها)
    const containerEl = document.getElementById('external-events');
    if (containerEl) {
        new Draggable(containerEl, {
            itemSelector: '.fc-event', // هر آیتم درگ‌پذیر
            eventData: (eventEl) => ({
                title: eventEl.innerText.trim()
            })
        });
    }
});

// ---- event click handlers ----
function handleDateClick(info: any) {
    const start = dayjs(info.dateStr);
    const end = start.add(1, 'hour');

    Object.assign(selectedEvent, {
        id: null,
        service_name: '',
        customer: [],
        customer_id: '',
        // date: start.format('YYYY-MM-DD'),
        date: start.locale('fa').format('YYYY-MM-DD'),
        start_hour: start.format('HH:mm'),
        end_hour: end.format('HH:mm')
        // start_time: start.format('YYYY-MM-DD HH:mm:ss'), // میلادی برای DB
        // end_time: end.format('YYYY-MM-DD HH:mm:ss'),
    });

    isEditing.value = false;
    showDialog.value = true;
}

function handleEventClick(info: any) {
    const start = dayjs(info.event.start);
    const end = dayjs(info.event.end);
    // const opt = options.value.find(o => o.value === String(info.event.customer_id)) || null;

    Object.assign(selectedEvent, {
        id: info.event.id,
        service_name: info.event.title,
        customer: info.event.customer_id ? [info.event.customer_id] : [],
        // date: start.format('YYYY-MM-DD'),
        date: start.locale('fa').format('YYYY-MM-DD'),
        start_hour: start.format('HH:mm'),
        end_hour: end.format('HH:mm')
        // start_time: start.format('YYYY-MM-DD HH:mm:ss'), // میلادی برای DB
        // end_time: end.format('YYYY-MM-DD HH:mm:ss'),
    });

    isEditing.value = true;
    showDialog.value = true;
}

// وقتی کاربر رویدادی را درگ کرده و به زمان جدید می‌برد
async function handleEventDrop(info: any) {
    try {
        const id = info.event.id;
        const newStart = dayjs(info.event.start).format('YYYY-MM-DD HH:mm:ss');
        const newEnd = info.event.end
            ? dayjs(info.event.end).format('YYYY-MM-DD HH:mm:ss')
            : dayjs(info.event.start)
                .add(1, 'hour')
                .format('YYYY-MM-DD HH:mm:ss');

        await axios.put(`/api/bookings/${id}`, {
            start_time: newStart,
            end_time: newEnd
        });

        toast.success('زمان رویداد بروزرسانی شد');
    } catch (e) {
        toast.error('خطا در بروزرسانی زمان رویداد');
        info.revert(); // بازگرداندن به حالت قبل در صورت خطا
    }
}

// وقتی طول رویداد (end_time) تغییر می‌کند
async function handleEventResize(info: any) {
    try {
        const id = info.event.id;
        const newStart = dayjs(info.event.start).format('YYYY-MM-DD HH:mm:ss');
        const newEnd = dayjs(info.event.end).format('YYYY-MM-DD HH:mm:ss');

        await axios.put(`/api/bookings/${id}`, {
            start_time: newStart,
            end_time: newEnd
        });

        toast.success('مدت زمان رویداد بروزرسانی شد');
    } catch (e) {
        toast.error('خطا در بروزرسانی مدت رویداد');
        info.revert();
    }
}

async function handleExternalDrop(info: any) {
    try {
        const title = info.draggedEl.innerText.trim();
        const start = dayjs(info.date);
        const end = start.add(1, 'hour');

        // ساخت ایونت موقت و باز کردن دیالوگ
        Object.assign(selectedEvent, {
            id: null,
            service_name: title,
            customer: [],
            customer_id: '',
            date: start.locale('fa').format('YYYY-MM-DD'),
            start_hour: start.format('HH:mm'),
            end_hour: end.format('HH:mm'),
            start_time: start.format('YYYY-MM-DD HH:mm:ss'),
            end_time: end.format('YYYY-MM-DD HH:mm:ss')
        });

        isEditing.value = false;
        showDialog.value = true;
    } catch (e) {
        toast.error('خطا در ایجاد رویداد جدید');
    } finally {
        await loadEvents();
    }
}

// ---- load Data ----
async function loadCustomers() {
    const payload = {
        term: ''
    };
    const res = await axios.get('/api/customers', payload);
    // const res = await axios.get('/api/customers')
    customers.value = res.data; // [{id, title, profile_image?}]
}

// ---- CRUD actions ----
async function saveEvent() {
    try {
        const payload = {
            id: selectedEvent.id,
            service_name: selectedEvent.service_name,
            customer_id: selectedEvent.customer?.[0],
            start_time: selectedEvent.start_time,
            end_time: selectedEvent.end_time
        };
        /*{ ...selectedEvent }*/
        if (!isEditing.value) {
            const res = await axios.post('/api/bookings', payload);
            toast.success(res.data.message || 'رویداد ثبت شد');
        } else {
            const res = await axios.put(`/api/bookings/${payload.id}`, payload);
            toast.success(res.data.message || 'ویرایش انجام شد');
        }
        showDialog.value = false;
        await loadEvents();
    } catch (e: any) {
        toast.error(e.response?.data?.message || 'خطا در ذخیره رویداد');
    }
}

async function deleteEvent() {
    if (!selectedEvent.id) return;
    try {
        const res = await axios.delete(`/api/bookings/${selectedEvent.id}`);
        toast.success(res.data.message || 'رویداد حذف شد');
        showDialog.value = false;
        await loadEvents();
    } catch (e) {
        toast.error('خطا در حذف رویداد');
    }
}

const sidebarNavItems = [
    'اصلاح',
    'آرایش',
    'گریم',
    'رنگ و مش'
]

const showMenu = ref(false)

function toggleMenu(e: Event) {
    e.stopPropagation()
    showMenu.value = !showMenu.value
}

// فقط وظیفه‌اش: اگر آیتم واقعاً کشیده شد → منو بسته شود
function onItemDragStart(e: PointerEvent) {
    let moved = false
    const startX = e.clientX
    const startY = e.clientY

    const move = (ev: PointerEvent) => {
        if (Math.abs(ev.clientX - startX) > 8 || Math.abs(ev.clientY - startY) > 8) {
            moved = true
            showMenu.value = false
        }
    }

    const up = () => {
        window.removeEventListener('pointermove', move)
        window.removeEventListener('pointerup', up)
    }

    window.addEventListener('pointermove', move)
    window.addEventListener('pointerup', up)
}

watch(
    () => [
        selectedEvent.date,
        selectedEvent.start_hour,
        selectedEvent.end_hour
    ],
    ([date, start, end]) => {
        if (date && start) {
            const startTime = dayjs(date, 'jYYYY-jMM-jDD')
                .calendar('gregory')
                .hour(Number(start.split(':')[0]))
                .minute(Number(start.split(':')[1]))
                .second(0);

            selectedEvent.start_time = startTime.format('YYYY-MM-DD HH:mm:ss');
        }

        if (date && end) {
            const endTime = dayjs(date, 'jYYYY-jMM-jDD')
                .calendar('gregory')
                .hour(Number(end.split(':')[0]))
                .minute(Number(end.split(':')[1]))
                .second(0);

            selectedEvent.end_time = endTime.format('YYYY-MM-DD HH:mm:ss');
        }
    }
);
</script>

<template>
    <AppLayout>
        <BookingLayout>
            <div class="flex h-[90vh] flex-col">
                <FullCalendar :options="calendarOptions" />
            </div>

            <!-- Dialog -->
            <Dialog v-model:open="showDialog">
                <DialogContent>
                    <DialogHeader>
                        <DialogTitle>
                            {{
                                isEditing
                                    ? 'ویرایش رویداد'
                                    : 'افزودن رویداد جدید'
                            }}
                        </DialogTitle>
                        <DialogDescription>
                            لطفاً اطلاعات رویداد را وارد کنید.
                        </DialogDescription>
                    </DialogHeader>

                    <div class="grid gap-3">
                        <Label for="service_name">عنوان رویداد</Label>
                        <Input
                            id="service_name"
                            v-model="selectedEvent.service_name"
                            placeholder="مثلاً جلسه کاری"
                        />

                        <Label for="customer_id">مشتری</Label>
                        <Multiselect
                            v-model="selectedEvent.customer"
                            :options="customer_options"
                            label="name"
                            mode="tags"
                            :max="1"
                            track-by="value"
                            placeholder="انتخاب مشتری..."
                            :searchable="true"
                            :close-on-select="true"
                            :search-filter="searchFilter"
                        >
                            <template v-slot:tag="{ option, handleTagRemove, disabled }">
                                <div
                                    class="multiselect-tag is-user"
                                    :class="{
                                        'is-disabled': disabled,
                                    }"
                                >
                                    <img :src="option.image" />
                                    {{ option.name }}
                                    <span
                                        v-if="!disabled"
                                        class="multiselect-tag-remove"
                                        @mousedown.prevent="
                                            handleTagRemove(option, $event)
                                        "
                                    >
                                        <span
                                            class="multiselect-tag-remove-icon"
                                        ></span>
                                    </span>
                                </div>
                            </template>

                            <template #selected-option="{ option }">
                                <div class="flex items-center gap-2">
                                    <img
                                        v-if="option.image"
                                        :src="option.image"
                                        class="h-6 w-6 rounded-full border"
                                    />
                                    <span>{{ option.name }}</span>
                                </div>
                            </template>

                            <template v-slot:option="{ option }">
                                <div class="flex items-center gap-2 px-2 py-1">
                                    <img
                                        v-if="option.image"
                                        :src="option.image"
                                        class="h-6 w-6 rounded-full border"
                                    />
                                    <span>{{ option.name }}</span>
                                </div>
                            </template>
                        </Multiselect>

                        <Label for="start_time">تاریخ</Label>
                        {{ selectedEvent.date }}
                        <date-picker
                            v-model="selectedEvent.date"
                            type="date"
                            mode="single"
                            :column="1"
                            :editable="false"
                            :modal="true"
                            format="YYYY/MM/DD"
                            display-format="dddd jD jMMMM"
                            :auto-submit="false"
                        />

                        <Label for="start_time">شروع</Label>
                        <date-picker
                            v-model="selectedEvent.start_hour"
                            type="time"
                            mode="single"
                            :editable="false"
                            :modal="true"
                            :auto-submit="false"
                            :hourStep="1"
                            :minuteStep="10"
                        />

                        <Label for="end_time">پایان</Label>
                        <date-picker
                            v-model="selectedEvent.end_hour"
                            type="time"
                            mode="single"
                            :editable="false"
                            :modal="true"
                            :auto-submit="false"
                            :hourStep="1"
                            :minuteStep="10"
                        />
                    </div>

                    <DialogFooter class="mt-4 gap-2">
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

            <div
                id="external-events"
                class="fixed bottom-10 right-4 z-[200] flex flex-col gap-2 select-none"
                v-show="showMenu"
                @mousedown.stop
            >
                <button
                    v-for="(srv, i) in sidebarNavItems"
                    :key="i"
                    class="fc-event p-3 rounded-lg w-60 text-right cursor-move bg-white dark:bg-neutral-800 shadow text-black dark:text-white"
                    @pointerdown="onItemDragStart"
                    :data-event='JSON.stringify({ title: srv })'
                >
                {{ srv }}
                </button>
            </div>

            <!-- FAB button -->
            <button
                class="fixed bottom-4 right-4 w-14 h-14 rounded-full bg-blue-600 text-white text-3xl shadow-lg flex items-center justify-center z-[100]"
                @click.stop="toggleMenu"
                @mousedown.stop
            >
                +
            </button>

            <!-- Menu -->
<!--            <transition name="fade">
                <div
                    v-if="showMenu"
                    id="external-events"
                    class="fixed bottom-20 right-4 z-[200] flex flex-col gap-2 select-none"
                    @mousedown.stop
                >
                <button
                    v-for="(srv, i) in sidebarNavItems"
                    :key="i"
                    class="fc-event p-3 rounded-lg w-44 text-right cursor-move
                   bg-white dark:bg-neutral-800 shadow
                   text-black dark:text-white"
                    @pointerdown="onItemDragStart"
                    :data-event='JSON.stringify({ title: srv })'
                >
                    {{ srv }}
                </button>
                </div>
            </transition>-->

        </BookingLayout>
    </AppLayout>
</template>

<style>
.fc {
    direction: rtl !important;
    text-align: right !important;
}
</style>
