import { createRouter, createWebHistory } from 'vue-router'
import { useAuth } from '../store/auth'
import EmployeeList   from '../views/EmployeeList.vue'
import EmployeeDetail from '../views/EmployeeDetail.vue'
import CreateEmployee from '../views/CreateEmployee.vue'
import Login          from '../views/Login.vue'
import Register       from '../views/Register.vue'

const routes = [
  { path: '/login',    component: Login,          meta: { public: true } },
  { path: '/register', component: Register,        meta: { public: true } },
  { path: '/',         component: EmployeeList },
  { path: '/employees/:id', component: EmployeeDetail, props: true },
  { path: '/create',   component: CreateEmployee }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

router.beforeEach((to) => {
  const { isAuthenticated } = useAuth()
  if (!to.meta.public && !isAuthenticated()) {
    return '/login'
  }
})

export default router