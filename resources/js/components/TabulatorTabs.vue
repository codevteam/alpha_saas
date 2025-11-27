<script setup lang="ts">
import { computed, inject, nextTick, reactive, ref } from 'vue';
import { Download, LucideUserPlus, Printer, FileJson, Filter, FilterX } from 'lucide-vue-next';
import type { TabulatorFull as TabulatorType } from 'tabulator-tables';
import type { Ref } from 'vue';
import { Button } from '@/components/ui/button';

const emit = defineEmits(
    ['click:addNew']
)
const tabulator = inject<Ref<TabulatorType | null>>('tabulator');

const filtersVisible = ref(false);

function toggleFilters(show: boolean) {
    filtersVisible.value = show;
    const headers = document.querySelectorAll('.tabulator-header-filter');
    headers.forEach((header) => {
        (header as HTMLElement).style.display = show ? 'block' : 'none';
    });
}

function downloadCSV() {
    if (tabulator?.value) {
        tabulator.value.download('csv', 'data.csv');
    }
}

function addNew() {
    emit('click:addNew')
}

const printTable = () => {
    if (tabulator?.value) {
        tabulator.value.print(false, {
            columnGroups: false,
            rowGroups: false,
            columnCalcs: false,
        });
    }
};

const exportJSON = () => {
    if (tabulator?.value) {
        const json = tabulator.value.getData();
        const blob = new Blob([JSON.stringify(json, null, 2)], {
            type: 'application/json',
        });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = 'table-data.json';
        a.click();
        URL.revokeObjectURL(url);
    }
};

const leftTabs = [
    { label: 'csv', Icon: Download, func: downloadCSV },
    { label: 'print', Icon: Printer, func: printTable },
    { label: 'json', Icon: FileJson, func: exportJSON },
] as const;

const midTabs = [
    { label: 'افزودن جدید', Icon: LucideUserPlus, func: addNew },
] as const;

const right_tabs = [
    { label: 'filter', Icon: Filter, func: toggleFilters, param: true },
    { label: 'filterx', Icon: FilterX, func: toggleFilters, param: false },
] as const;

const filteredRightTabs = computed(() =>
    right_tabs.filter(tab => tab.param !== filtersVisible.value)
)

nextTick(() => {
    toggleFilters(false);
});
</script>

<template>
    <div
        class="flex justify-between items-center rounded-lg bg-neutral-100 p-1 dark:bg-neutral-800"
    >
        <!-- دکمه‌های سمت چپ -->
        <div class="inline-flex gap-1">
            <button
                v-for="{ label, Icon, func } in leftTabs"
                :key="label"
                @click="func()"
                :class="[
                    'flex items-center rounded-md px-3.5 py-1.5 transition-colors',
                    'text-neutral-500 hover:bg-neutral-200/60 hover:text-black dark:text-neutral-400 dark:hover:bg-neutral-700/60',
                ]"
            >
                <component :is="Icon" class="-ml-1 h-4 w-4" />
                <span class="ml-1.5 text-sm">{{ label }}</span>
            </button>
        </div>

        <div class="inline-flex gap-1">
            <button
                v-for="{ label, Icon, func } in midTabs"
                :key="label"
                @click="func()"
                :class="[
                    'flex items-center rounded-md px-3.5 py-1.5 transition-colors',
                    'text-neutral-500 hover:bg-neutral-200/60 hover:text-black dark:text-neutral-400 dark:hover:bg-neutral-700/60',
                ]"
            >
                <component :is="Icon" class="-ml-1 h-4 w-4" />
                <span class="ml-1.5 text-sm">{{ label }}</span>
            </button>
        </div>

        <!-- دکمه‌های سمت راست -->
        <div class="inline-flex gap-1">
            <button
                v-for="{ label, Icon, func, param } in filteredRightTabs"
                :key="label"
                @click="func(param)"
                :class="[
                    'flex items-center rounded-md px-3.5 py-1.5 transition-colors',
                    'text-neutral-500 hover:bg-neutral-200/60 hover:text-black dark:text-neutral-400 dark:hover:bg-neutral-700/60',
                ]"
            >
                <component :is="Icon" class="-ml-1 h-4 w-4" />
                <span class="ml-1.5 text-sm">{{ label }}</span>
            </button>
        </div>
    </div>
</template>
