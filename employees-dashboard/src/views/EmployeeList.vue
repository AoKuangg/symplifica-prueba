<template>
  <div>
    <div class="flex items-center justify-between mb-6">
      <div>
        <h2 class="text-xl font-bold text-gray-800">Empleados</h2>
        <p class="text-sm text-gray-500 mt-0.5">Listado general del personal registrado</p>
      </div>
      <router-link
        to="/create"
        class="bg-blue-600 text-white text-sm px-4 py-2 rounded-lg hover:bg-blue-700 transition-colors font-medium flex items-center gap-2"
      >
        <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M12 5v14M5 12h14"/></svg>
        Nuevo Empleado
      </router-link>
    </div>

    <!-- Stats -->
    <div class="grid grid-cols-3 gap-4 mb-8">
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs text-gray-500 uppercase tracking-wide mb-1">Total empleados</p>
        <p class="text-2xl font-bold text-gray-800">{{ employees.length }}</p>
      </div>
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs text-gray-500 uppercase tracking-wide mb-1">Ciudades</p>
        <p class="text-2xl font-bold text-gray-800">{{ ciudades }}</p>
      </div>
      <div class="bg-white rounded-xl border border-gray-200 p-4">
        <p class="text-xs text-gray-500 uppercase tracking-wide mb-1">Salario promedio</p>
        <p class="text-2xl font-bold text-gray-800">${{ salarioPromedio }}</p>
      </div>
    </div>

    <div v-if="loading" class="text-center py-16 text-gray-400">Cargando empleados...</div>
    <div v-else-if="error" class="bg-red-50 text-red-600 p-4 rounded-lg text-sm">{{ error }}</div>

    <div v-else class="bg-white rounded-xl border border-gray-200 overflow-hidden">
      <table class="w-full text-sm">
        <thead>
          <tr class="bg-gray-50 border-b border-gray-200">
            <th class="text-left px-5 py-3 text-xs font-semibold text-gray-500 uppercase tracking-wide">Empleado</th>
            <th class="text-left px-5 py-3 text-xs font-semibold text-gray-500 uppercase tracking-wide">Cargo</th>
            <th class="text-left px-5 py-3 text-xs font-semibold text-gray-500 uppercase tracking-wide">Ciudad</th>
            <th class="text-left px-5 py-3 text-xs font-semibold text-gray-500 uppercase tracking-wide">Salario</th>
            <th class="px-5 py-3"></th>
          </tr>
        </thead>
        <tbody>
          <tr
            v-for="emp in employees"
            :key="emp.id"
            class="border-b border-gray-100 hover:bg-gray-50 transition-colors"
          >
            <td class="px-5 py-3">
              <div class="flex items-center gap-3">
                <div class="w-8 h-8 rounded-full bg-blue-100 flex items-center justify-center text-blue-700 font-bold text-xs">
                  {{ emp.nombre.charAt(0).toUpperCase() }}
                </div>
                <span class="font-medium text-gray-800">{{ emp.nombre }}</span>
              </div>
            </td>
            <td class="px-5 py-3 text-gray-600">{{ emp.cargo }}</td>
            <td class="px-5 py-3">
              <span class="bg-gray-100 text-gray-600 text-xs px-2 py-1 rounded-full">{{ emp.ciudad }}</span>
            </td>
            <td class="px-5 py-3 font-medium text-gray-800">${{ Number(emp.salario).toLocaleString() }}</td>
            <td class="px-5 py-3 text-right">
              <router-link
                :to="`/employees/${emp.id}?city=${emp.ciudad}`"
                class="text-blue-600 hover:text-blue-800 text-xs font-medium"
              >
                Ver detalle →
              </router-link>
            </td>
          </tr>
          <tr v-if="employees.length === 0">
            <td colspan="5" class="px-5 py-10 text-center text-gray-400">No hay empleados registrados.</td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { getEmployees } from '../api/employees'

const employees = ref([])
const loading   = ref(true)
const error     = ref(null)

const ciudades       = computed(() => new Set(employees.value.map(e => e.ciudad)).size)
const salarioPromedio = computed(() => {
  if (!employees.value.length) return 0
  const avg = employees.value.reduce((s, e) => s + Number(e.salario), 0) / employees.value.length
  return Math.round(avg).toLocaleString()
})

onMounted(async () => {
  try {
    const { data } = await getEmployees()
    employees.value = data
  } catch {
    error.value = 'Error al cargar empleados'
  } finally {
    loading.value = false
  }
})
</script>