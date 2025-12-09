<script setup lang="ts">
import Heading from '@/components/Heading.vue';
import { Button } from '@/components/ui/button';
import { Separator } from '@/components/ui/separator';
import { toUrl, urlIsActive } from '@/lib/utils';
import { type NavItem } from '@/types';
import { Link } from '@inertiajs/vue3';
import {
    index
} from '@/routes/bookings';

/*const sidebarNavItems: NavItem[] = [
    {
        title: 'index',
        href: index(),
    },
];*/
/*const sidebarNavItems: string[] = [
    'اصلاح',
    'آرایش',
    'گریم',
    'رنگ و مش'
];*/

/*const currentPath = typeof window !== undefined ? window.location.pathname : '';*/
</script>

<template>
    <div class="px-4 py-6">
        <div class="flex flex-col lg:flex-row lg:space-x-12">
<!--            <aside class="w-full max-w-xl lg:w-48">
                <div
                    id="external-events"
                    class="flex flex-col space-y-1 space-x-0"
                >
                    <Button
                        v-for="(srv, i) in sidebarNavItems"
                        :key="i"
                        variant="secondary"
                        class="fc-event cursor-move text-center rounded p-1 mb-1"
                    >
                        {{ srv }}
                    </Button>
                </div>
            </aside>-->

<!--            <Separator class="my-6 lg:hidden" />-->

            <div class="flex w-full">
                <section class="w-full space-y-12">
                    <slot />
                </section>
            </div>
        </div>
    </div>
</template>
