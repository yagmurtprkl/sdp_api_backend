module Api
  module V1
    class ScalesController < ApplicationController
      def index
        render json: Scale.all
      end

      def show
        scale = Scale.find_by(id: params[:id])
        scale ? render(json: scale) : render(json: { error: "Scale not found" }, status: :not_found)
      end

      def create
        scale = Scale.new(scale_params)
        if scale.save
          render json: scale, status: :created
        else
          render json: { errors: scale.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        scale = Scale.find_by(id: params[:id])
        if scale&.update(scale_params)
          render json: scale
        else
          render json: { error: "Update failed" }, status: :unprocessable_entity
        end
      end

      def destroy
        scale = Scale.find_by(id: params[:id])
        if scale&.destroy
          render json: { message: "Scale deleted" }
        else
          render json: { error: "Scale not found" }, status: :not_found
        end
      end

      private

      def scale_params
        params.require(:scale).permit(:name, :description)
      end
    end
  end
end
