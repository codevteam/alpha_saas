import { onMounted, ref } from 'vue';

type Language = 'fa' | 'en';

const setCookie = (name: string, value: string, days = 365) => {
    if (typeof document === 'undefined') {
        return;
    }

    const maxAge = days * 24 * 60 * 60;

    document.cookie = `${name}=${value};path=/;max-age=${maxAge};SameSite=Lax`;
};

const language = ref<Language>('fa');

export function useLanguage() {
    onMounted(() => {
        const savedLanguage = localStorage.getItem(
            'locale',
        ) as Language | null;

        if (savedLanguage) {
            language.value = savedLanguage;
        }
    });

    function updateLanguage(value: Language) {
        language.value = value;

        // Store in localStorage for client-side persistence...
        localStorage.setItem('locale', value);

        // Store in cookie for SSR...
        setCookie('locale', value);
    }

    return {
        language,
        updateLanguage,
    };
}
