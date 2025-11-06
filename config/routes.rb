Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      # Kullanıcı, ölçek, anket, katılımcı ve cevap kaynakları
      resources :users
      resources :scales
      resources :surveys
      resources :participants
      resources :responses

      # Basit test endpoint (mevcut)
      get "hello", to: "base#hello_world"

      # ✅ Yeni login endpoint (Cucumber + Cypress testinde kullanılıyor)
      post "login", to: "sessions#create"
    end
  end
end
