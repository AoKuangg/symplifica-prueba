import axios from 'axios'
import { useAuth } from '../store/auth'

const api = axios.create({ baseURL: 'http://localhost:3000/api/v1' })

api.interceptors.request.use(config => {
  const { getToken } = useAuth()
  const token = getToken()
  if (token) config.headers.Authorization = `Bearer ${token}`
  return config
})

export const getBenefits   = (employeeId, city) =>
  api.get(`/employees/${employeeId}/benefits/show`, { params: { city } })

export const createBenefit = (employeeId, data) =>
  api.post(`/employees/${employeeId}/benefits`, data)