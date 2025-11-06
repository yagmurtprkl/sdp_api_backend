module Api
  module V1
    class ResponsesController < ApplicationController
      def index
        render json: Response.all
      end

      def show
        response = Response.find_by(id: params[:id])
        response ? render(json: response) : render(json: { error: "Response not found" }, status: :not_found)
      end

      def create
        response = Response.new(response_params)
        if response.save
          render json: response, status: :created
        else
          render json: { errors: response.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        response = Response.find_by(id: params[:id])
        if response&.update(response_params)
          render json: response
        else
          render json: { error: "Update failed" }, status: :unprocessable_entity
        end
      end

      def destroy
        response = Response.find_by(id: params[:id])
        if response&.destroy
          render json: { message: "Response deleted" }
        else
          render json: { error: "Response not found" }, status: :not_found
        end
      end

      private

      def response_params
        params.require(:response).permit(:participant_id, :survey_id, :score)
      end
    end
  end
end
