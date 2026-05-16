import axios from 'axios'

const api = axios.create({ baseURL: 'http://localhost:8080/api/auth' })

export const login    = (data) => api.post('/login', data)
export const register = (data) => api.post('/register', data)