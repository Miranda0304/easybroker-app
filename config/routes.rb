Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      get "easy_broker/collaborations", to: "easy_broker#collaborations"

      post "easy_broker/add_contact", to: "easy_broker#add_contact"
    end
  end
end
