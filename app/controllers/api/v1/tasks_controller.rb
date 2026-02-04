module Api
  module V1
    class TasksController < ApplicationController

      before_action :set_task, only: [:update, :destroy]

      def index
        # 1. Empezamos con la base: tareas ordenadas y con categorías cargadas (evita N+1)
        @tasks = Task.recent.includes(:category)

        # 2. Filtro por Categoría
        # .present? verifica que el parámetro no sea nil ni esté vacío
        if params[:category_id].present?
          @tasks = @tasks.where(category_id: params[:category_id])
        end

        # 3. Filtro por Búsqueda de Texto
        if params[:search].present?
          # Usamos LIKE para búsquedas parciales. 
          # El % indica que puede haber cualquier texto antes o después.
          @tasks = @tasks.where("title LIKE ?", "%#{params[:search]}%")
        end
 
        # 4. Al final, renderizamos lo que haya quedado en @tasks
        render json: @tasks
      end

      def create
        @task = Task.new(task_params)
        if @task.save
          render json: @task, status: :created
        else
          render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update

        if @task.update(task_params)
          render json: @task, include: :category, status: :ok

        else
          render json: { errors: @task.errors.full_messages}, status: :unprocessable_entity
        end
      end

      def destroy
          @task.destroy
          head :no_content
      end

      private

      def set_task
        @task = Task.find( params[:id] )
      end

      def task_params
        params.require(:task).permit(:title, :description, :completed, :category_id)
      end
    end
  end
end