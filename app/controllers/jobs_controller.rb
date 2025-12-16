class JobsController < ApplicationController
	def show
    job = UploadJob.find(params[:id])
    render json: job
  end
end
