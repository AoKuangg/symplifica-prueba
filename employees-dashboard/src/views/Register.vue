<template>
  <div class="min-h-screen bg-gray-100 flex items-center justify-center">
    <div class="bg-white rounded-xl border border-gray-200 p-8 w-full max-w-sm">

      <div class="mb-6 text-center">
        <h1 class="text-xl font-bold text-gray-800">Symplifica</h1>
        <p class="text-sm text-gray-500 mt-1">Crea tu cuenta</p>
      </div>

      <div class="flex flex-col gap-4">
        <div>
          <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Usuario</label>
          <input
            v-model="form.username"
            placeholder="Elige un usuario"
            class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div>
          <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Contrasena</label>
          <input
            v-model="form.password"
            type="password"
            placeholder="Elige una contrasena"
            class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <button
          @click="submit"
          :disabled="loading"
          class="w-full bg-blue-600 text-white py-2 rounded-lg text-sm font-medium hover:bg-blue-700 transition-colors disabled:opacity-50"
        >
          {{ loading ? 'Creando cuenta...' : 'Crear cuenta' }}
        </button>

        <div v-if="errorMsg" class="bg-red-50 border border-red-200 text-red-600 p-3 rounded-lg text-xs text-center">
          {{ errorMsg }}
        </div>

        <p class="text-center text-sm text-gray-500">
          Ya tienes cuenta?
          <router-link to="/login" class="text-blue-600 hover:underline">Inicia sesion</router-link>
        </p>
      </div>

    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { register } from '../api/auth'
import { useAuth } from '../store/auth'

const router   = useRouter()
const { setToken } = useAuth()
const loading  = ref(false)
const errorMsg = ref(null)
const form     = ref({ username: '', password: '' })

async function submit() {
  try {
    loading.value  = true
    errorMsg.value = null
    const { data } = await register(form.value)
    setToken(data.token)
    router.push('/')
  } catch (e) {
    errorMsg.value = e.response?.status === 409
      ? 'Ese usuario ya existe'
      : 'Error al crear la cuenta'
  } finally {
    loading.value = false
  }
}
</script>