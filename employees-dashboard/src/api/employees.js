import axios from 'axios'
import { useAuth } from '../store/auth'

const api = axios.create({ baseURL: 'http://localhost:8080/api' })

api.interceptors.request.use(config => {
  const { getToken } = useAuth()
  const token = getToken()
  if (token) config.headers.Authorization = `Bearer ${token}`
  return config
})

export const getEmployees   = ()     => api.get('/employees')
export const createEmployee = (data) => api.post('/employees', data)