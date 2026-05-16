module Api
  module V1
    class BenefitsController < ApplicationController

      def index
        benefits = Benefit.where(employee_id: params[:employee_id])
        render json: benefits
      end

      def show
        benefits = Benefit.where(employee_id: params[:employee_id])
        city     = params[:city]
        location = nil
        
        if city.present?
          begin
            location = NominatimService.search(city)
          rescue => e
            Rails.logger.error "Nominatim error: #{e.message}"
          end
        end

        render json: {
          benefits: benefits,
          location: location
        }
      end

      def create
        benefit = Benefit.new(benefit_params)
        if benefit.save
          render json: benefit, status: :created
        else
          render json: benefit.errors, status: :unprocessable_entity
        end
      end

      private

      def benefit_params
        params.require(:benefit).permit(:employee_id, :benefit_name, :amount)
      end
    end
  end
end