<script setup lang="ts">
import { Head } from '@inertiajs/vue3';

import HeadingSmall from '@/components/HeadingSmall.vue';
import { type BreadcrumbItem } from '@/types';

import AppLayout from '@/layouts/AppLayout.vue';
import SettingsLayout from '@/layouts/settings/Layout.vue';
import { edit } from '@/routes/appearance';
import LanguageTabs from '@/components/LanguageTabs.vue';

const breadcrumbItems: BreadcrumbItem[] = [
    {
        title: 'Language settings',
        href: edit().url,
    },
];
</script>

<template>
    <AppLayout :breadcrumbs="breadcrumbItems">
        <Head title="Appearance settings" />

        <SettingsLayout>
            <div class="space-y-6">
                <HeadingSmall
                    title="Language settings"
                    description="Choose your account's language"
                />
                <LanguageTabs />
            </div>
        </SettingsLayout>
    </AppLayout>
</template>
