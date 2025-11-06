module Api
  module V1
    class ParticipantsController < ApplicationController
      def index
        render json: Participant.all
      end

      def show
        participant = Participant.find_by(id: params[:id])
        participant ? render(json: participant) : render(json: { error: "Participant not found" }, status: :not_found)
      end

      def create
        participant = Participant.new(participant_params)
        if participant.save
          render json: participant, status: :created
        else
          render json: { errors: participant.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        participant = Participant.find_by(id: params[:id])
        if participant&.update(participant_params)
          render json: participant
        else
          render json: { error: "Update failed" }, status: :unprocessable_entity
        end
      end

      def destroy
        participant = Participant.find_by(id: params[:id])
        if participant&.destroy
          render json: { message: "Participant deleted" }
        else
          render json: { error: "Participant not found" }, status: :not_found
        end
      end

      private

      def participant_params
        params.require(:participant).permit(:name, :age)
      end
    end
  end
end
