<template>
  <div v-if="isPublicRoute" class="min-h-screen bg-gray-100">
    <router-view />
  </div>

  <div v-else class="min-h-screen bg-gray-100 flex">

    <!-- Sidebar -->
    <aside class="w-60 bg-gray-900 text-white flex flex-col fixed h-full z-10">
      <div class="px-6 py-5 border-b border-gray-700">
        <p class="text-xs text-gray-400 uppercase tracking-widest mb-1">Symplifica</p>
        <h1 class="text-lg font-bold text-white">HR Dashboard</h1>
      </div>
      <nav class="flex-1 px-4 py-6 flex flex-col gap-1">
        <router-link
          to="/"
          class="flex items-center gap-3 px-3 py-2 rounded-lg text-sm text-gray-300 hover:bg-gray-700 hover:text-white transition-colors"
          active-class="bg-blue-600 text-white hover:bg-blue-600"
        >
          <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
          Empleados
        </router-link>
      </nav>
      <div class="px-6 py-4 border-t border-gray-700">
        <p class="text-xs text-gray-500">v1.0.0</p>
      </div>
    </aside>

    <!-- Contenido principal -->
    <div class="ml-60 flex-1 flex flex-col min-h-screen">
      <header class="bg-white border-b border-gray-200 px-8 py-4 flex items-center justify-between">
        <p class="text-sm text-gray-500">Panel de administracion de empleados</p>

        <div class="relative">
          <button
            @click="toggleDropdown"
            class="w-8 h-8 rounded-full bg-blue-600 flex items-center justify-center text-white text-xs font-bold hover:bg-blue-700 transition-colors"
          >
            {{ usernameInitial }}
          </button>

          <div
            v-if="dropdownOpen"
            class="absolute right-0 mt-2 w-40 bg-white border border-gray-200 rounded-lg shadow-lg z-50"
          >
            <div class="px-4 py-2 border-b border-gray-100">
              <p class="text-xs text-gray-500">Sesion activa</p>
              <p class="text-sm font-medium text-gray-800">{{ username }}</p>
            </div>
            <button
              @click="logout"
              class="w-full text-left px-4 py-2 text-sm text-red-600 hover:bg-red-50 transition-colors rounded-b-lg"
            >
              Cerrar sesion
            </button>
          </div>
        </div>
      </header>
      <main class="flex-1 px-8 py-8">
        <router-view />
      </main>
    </div>

  </div>
</template>

<script setup>
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useAuth } from './store/auth'

const router       = useRouter()
const route        = useRoute()
const { clearToken, getToken } = useAuth()
const dropdownOpen = ref(false)

const isPublicRoute = computed(() => route.meta.public)

function toggleDropdown() {
  dropdownOpen.value = !dropdownOpen.value
}

function logout() {
  clearToken()
  router.push('/login')
}

function closeOnClickOutside(e) {
  if (!e.target.closest('.relative')) {
    dropdownOpen.value = false
  }
}

onMounted(() => document.addEventListener('click', closeOnClickOutside))
onUnmounted(() => document.removeEventListener('click', closeOnClickOutside))

const username = computed(() => {
  const token = getToken()
  if (!token) return 'Usuario'
  try {
    const payload = JSON.parse(atob(token.split('.')[1]))
    return payload.sub || 'Usuario'
  } catch {
    return 'Usuario'
  }
})

const usernameInitial = computed(() => username.value.charAt(0).toUpperCase())
</script>