require 'swagger_helper'

RSpec.describe 'Authors API', type: :request do
  path '/authors' do
    get 'Retrieves all authors' do
      tags 'Authors'
      produces 'application/json'

      response '200', 'authors found' do
        run_test!
      end
    end

    post 'Creates an author' do
      tags 'Authors'
      consumes 'application/json'

      parameter name: :author, in: :body, schema: {
        type: :object,
        properties: {
          author: {
            type: :object,
            properties: {
              name: { type: :string }
            },
            required: ['name']
          }
        }
      }

      response '201', 'author created' do
        let(:author) { { author: { name: 'Swagger Author' } } }

        run_test!
      end
    end
  end

  path '/authors/{id}' do
    parameter name: :id, in: :path, type: :integer

    delete 'Deletes an author' do
      tags 'Authors'

      response '204', 'author deleted' do
        let(:id) { Author.create!(name: 'Delete Author').id }

        run_test!
      end
    end
  end
end