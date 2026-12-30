require 'rails_helper'

RSpec.describe 'StaticPage', type: :request do
  it 'トップページが開ける' do
    get root_path
    expect(response).to have_http_status(200)
  end
end
