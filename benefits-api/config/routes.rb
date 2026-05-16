Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      get  'employees/:employee_id/benefits', to: 'benefits#index'
      get  'employees/:employee_id/benefits/show', to: 'benefits#show'
      post 'employees/:employee_id/benefits', to: 'benefits#create'
    end
  end
end