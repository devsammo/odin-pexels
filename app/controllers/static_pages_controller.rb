class StaticPagesController < ApplicationController
  def index
    if request.post? && params[:collection_id].present?
      client = Pexels::Client.new(Rails.application.credentials.pexels.api_key)
      @photos = client.collections.find(params[:collection_id]).media
    else
      @photos = nil
    end
  end
end
