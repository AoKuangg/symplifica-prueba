<template>
  <div class="max-w-xl">
    <div class="mb-6">
      <h2 class="text-xl font-bold text-gray-800">Nuevo Empleado</h2>
      <p class="text-sm text-gray-500 mt-0.5">Completa el formulario para registrar un empleado</p>
    </div>

    <div class="bg-white rounded-xl border border-gray-200 p-6">
      <div class="grid grid-cols-2 gap-4">

        <div class="col-span-2">
          <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Nombre completo</label>
          <input
            v-model="form.nombre"
            placeholder="Ej: Juan Perez"
            class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div>
          <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Cargo</label>
          <input
            v-model="form.cargo"
            placeholder="Ej: Desarrollador"
            class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div>
          <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Salario</label>
          <input
            v-model="form.salario"
            placeholder="Ej: 3000000"
            type="number"
            class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

        <div class="col-span-2">
          <label class="block text-xs font-semibold text-gray-500 uppercase tracking-wide mb-1">Ciudad</label>
          <input
            v-model="form.ciudad"
            placeholder="Ej: Bucaramanga"
            class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
          />
        </div>

      </div>

      <div class="mt-6 flex items-center gap-3">
        <button
          @click="submit"
          :disabled="loading"
          class="bg-blue-600 text-white px-5 py-2 rounded-lg text-sm font-medium hover:bg-blue-700 transition-colors disabled:opacity-50"
        >
          {{ loading ? 'Creando...' : 'Crear Empleado' }}
        </button>
        <router-link to="/" class="text-sm text-gray-500 hover:text-gray-700">Cancelar</router-link>
      </div>

      <div v-if="successMsg" class="mt-4 bg-green-50 border border-green-200 text-green-700 p-3 rounded-lg text-sm">
        {{ successMsg }}
      </div>
      <div v-if="errorMsg" class="mt-4 bg-red-50 border border-red-200 text-red-600 p-3 rounded-lg text-sm">
        {{ errorMsg }}
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { createEmployee } from '../api/employees'

const router     = useRouter()
const loading    = ref(false)
const successMsg = ref(null)
const errorMsg   = ref(null)
const form       = ref({ nombre: '', cargo: '', salario: '', ciudad: '' })

async function submit() {
  try {
    loading.value = true
    await createEmployee(form.value)
    successMsg.value = 'Empleado creado exitosamente'
    setTimeout(() => router.push('/'), 1000)
  } catch {
    errorMsg.value = 'Error al crear el empleado'
  } finally {
    loading.value = false
  }
}
</script>