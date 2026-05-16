<template>
  <div>
    <div class="mb-6 flex items-center gap-3">
      <router-link to="/" class="text-sm text-gray-500 hover:text-gray-700 flex items-center gap-1">
        <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24"><path d="M19 12H5M12 5l-7 7 7 7"/></svg>
        Volver
      </router-link>
      <span class="text-gray-300">/</span>
      <span class="text-sm text-gray-700 font-medium">Empleado #{{ id }}</span>
    </div>

    <div v-if="loading" class="text-center py-16 text-gray-400">Cargando informacion...</div>

    <div v-else class="grid grid-cols-2 gap-6">

      <!-- Beneficios -->
      <div class="bg-white rounded-xl border border-gray-200 p-6">
        <div class="flex items-center justify-between mb-5">
          <h3 class="font-semibold text-gray-800">Beneficios</h3>
          <span class="bg-blue-50 text-blue-700 text-xs font-medium px-2 py-1 rounded-full">
            {{ data.benefits.length }} registros
          </span>
        </div>

        <div v-if="data.benefits.length === 0" class="text-sm text-gray-400 mb-5">
          Sin beneficios registrados.
        </div>

        <div v-else class="flex flex-col gap-2 mb-6">
          <div
            v-for="b in data.benefits"
            :key="b.id"
            class="flex items-center justify-between bg-gray-50 rounded-lg px-4 py-2.5 text-sm"
          >
            <span class="text-gray-700">{{ b.benefit_name }}</span>
            <span class="font-semibold text-gray-900">${{ Number(b.amount).toLocaleString() }}</span>
          </div>
        </div>

        <div class="border-t border-gray-100 pt-5">
          <p class="text-xs font-semibold text-gray-500 uppercase tracking-wide mb-3">Agregar beneficio</p>
          <div class="flex flex-col gap-2">
            <input
              v-model="form.benefit_name"
              placeholder="Nombre del beneficio"
              class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
            <input
              v-model="form.amount"
              placeholder="Monto"
              type="number"
              class="w-full border border-gray-300 rounded-lg px-3 py-2 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
            <button
              @click="addBenefit"
              class="w-full bg-blue-600 text-white py-2 rounded-lg text-sm font-medium hover:bg-blue-700 transition-colors"
            >
              Guardar
            </button>
            <div v-if="successMsg" class="bg-green-50 border border-green-200 text-green-700 p-2 rounded-lg text-xs text-center">
              {{ successMsg }}
            </div>
          </div>
        </div>
      </div>

      <!-- Ubicacion -->
      <div class="bg-white rounded-xl border border-gray-200 p-6">
        <h3 class="font-semibold text-gray-800 mb-5">Ubicacion geografica</h3>

        <div v-if="data.location" class="flex flex-col gap-4">
          <div class="bg-blue-50 border border-blue-100 rounded-lg p-4">
            <p class="text-xs text-blue-600 font-medium mb-1">Lugar encontrado</p>
            <p class="text-sm text-blue-900">{{ data.location.display_name }}</p>
          </div>

          <div class="grid grid-cols-2 gap-3">
            <div class="bg-gray-50 rounded-lg p-4 text-center">
              <p class="text-xs text-gray-500 mb-1">Latitud</p>
              <p class="text-sm font-semibold text-gray-800">{{ data.location.lat }}</p>
            </div>
            <div class="bg-gray-50 rounded-lg p-4 text-center">
              <p class="text-xs text-gray-500 mb-1">Longitud</p>
              <p class="text-sm font-semibold text-gray-800">{{ data.location.lon }}</p>
            </div>
          </div>

          <a
            :href="`https://www.openstreetmap.org/?mlat=${data.location.lat}&mlon=${data.location.lon}&zoom=12`"
            target="_blank"
            class="w-full border border-gray-300 text-gray-700 py-2 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors text-center block"
          >
            Ver en OpenStreetMap →
          </a>
        </div>

        <div v-else class="text-sm text-gray-400">
          No se encontro ubicacion para esta ciudad.
        </div>
      </div>

    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getBenefits, createBenefit } from '../api/benefits'

const props = defineProps({ id: String })
const route = useRoute()
const city  = route.query.city

const data       = ref({ benefits: [], location: null })
const loading    = ref(true)
const successMsg = ref(null)
const form       = ref({ benefit_name: '', amount: '' })

onMounted(async () => {
  try {
    const { data: res } = await getBenefits(props.id, city)
    data.value = res
  } finally {
    loading.value = false
  }
})

async function addBenefit() {
  await createBenefit(props.id, {
    benefit: { employee_id: props.id, ...form.value }
  })
  successMsg.value = 'Beneficio agregado'
  form.value = { benefit_name: '', amount: '' }
  const { data: res } = await getBenefits(props.id, city)
  data.value = res
}
</script>