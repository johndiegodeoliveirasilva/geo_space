require 'swagger_helper'

RSpec.describe 'Health Check API', type: :request do
  path '/health' do
    get 'Verifica se a API está viva' do
      tags 'Health'
      produces 'application/json'

      response '200', 'API está no ar' do
        run_test! do |response|
          expect(JSON.parse(response.body)['status']).to eq('ok')
        end
      end
    end
  end
end
