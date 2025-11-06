module Api
  module V1
    class SurveysController < ApplicationController
      def index
        render json: Survey.all
      end

      def show
        survey = Survey.find_by(id: params[:id])
        survey ? render(json: survey) : render(json: { error: "Survey not found" }, status: :not_found)
      end

      def create
        survey = Survey.new(survey_params)
        if survey.save
          render json: survey, status: :created
        else
          render json: { errors: survey.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        survey = Survey.find_by(id: params[:id])
        if survey&.update(survey_params)
          render json: survey
        else
          render json: { error: "Update failed" }, status: :unprocessable_entity
        end
      end

      def destroy
        survey = Survey.find_by(id: params[:id])
        if survey&.destroy
          render json: { message: "Survey deleted" }
        else
          render json: { error: "Survey not found" }, status: :not_found
        end
      end

      private

      def survey_params
        params.require(:survey).permit(:title, :scale_id)
      end
    end
  end
end
