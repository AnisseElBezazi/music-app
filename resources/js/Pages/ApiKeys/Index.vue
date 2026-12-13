<template>
    <AppLayout title="Clés API">
        <template #header>
            <div class="flex justify-between items-center">
                <h2 class="font-semibold text-xl text-gray-800 leading-tight">
                    Clés API
                </h2>
                <Link
                    :href="route('api-keys.create')"
                    class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded"
                >
                    Créer une clé
                </Link>
            </div>
        </template>

        <div class="py-12">
            <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
                <div
                    v-if="$page.props.newApiKey"
                    class="bg-green-100 border border-green-400 text-green-800 rounded p-4 mb-6"
                >
                    <p class="font-bold">Voici ta nouvelle clé API :</p>
                    <p class="font-mono break-all my-2">{{ $page.props.newApiKey }}</p>
                    <p class="text-sm">Copie-la maintenant, elle ne sera plus jamais affichée.</p>
                </div>

                <div class="bg-white overflow-hidden shadow-xl sm:rounded-lg p-6">
                    <p v-if="apiKeys.length === 0">
                        Aucune clé API pour le moment.
                    </p>

                    <div
                        v-for="apiKey in apiKeys"
                        :key="apiKey.uuid"
                        class="flex justify-between items-center py-3 border-b last:border-b-0"
                    >
                        <div>
                            <div class="font-bold">{{ apiKey.name }}</div>
                            <small class="text-gray-500">
                                Créée le {{ new Date(apiKey.created_at).toLocaleDateString() }}
                            </small>
                        </div>
                        <div>
                            <Link
                                :href="route('api-keys.edit', { api_key: apiKey.uuid })"
                                class="bg-green-500 hover:bg-green-700 text-white font-bold py-2 px-4 rounded mr-2"
                            >
                                Modifier
                            </Link>
                            <Link
                                :href="route('api-keys.destroy', { api_key: apiKey.uuid })"
                                class="bg-red-500 hover:bg-red-700 text-white font-bold py-2 px-4 rounded"
                                as="button"
                                method="delete"
                                preserve-scroll
                            >
                                Supprimer
                            </Link>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </AppLayout>
</template>

<script>
    import AppLayout from '@/Layouts/AppLayout.vue';

    export default {
        name: 'Index',
        components: {
            AppLayout,
        },
        props: {
            apiKeys: Array,
        },
    }
</script>
