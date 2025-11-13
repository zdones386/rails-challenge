class Api::V1::CatsController < ApplicationController
    before_action :set_cat, only: [:show, :update, :destroy]

    def index
        cats = Cat.all
        render json: cats
    end

    def show
        render json: @cat
    end

    def create
        cat = Cat.new(cat_params)
        if cat.save
            render json: cat, status: :created
        else
            render json: { errors: cat.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def update
        if @cat.update(cat_params)
            render json: @cat
        else
            render json: { errors: @cat.errors.full_messages }, status: :unprocessable_entity
        end
    end

    def destroy
        @cat.destroy
        head :no_content
    end
    
    private

    def set_cat
        @cat = Cat.find(params[:id])
    rescue AvtiveRecord::RecordNotFound
        render json: { error: "Cat not found" }, status: :not_found
    end

    def cat_params
        params.require(:cat).permit(:name, :age, :breed)
    end
end
