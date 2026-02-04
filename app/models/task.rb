# app/models/task.rb
class Task < ApplicationRecord
  # RELACIONES: Define que cada tarea debe estar vinculada a una categoría.
  # Rails buscará una columna 'category_id' en la tabla 'tasks'.
  belongs_to :category

  # VALIDACIONES DE PRESENCIA Y LONGITUD:
  # presence: true -> El campo no puede estar vacío ni ser nulo.
  # length: Define límites de caracteres para proteger la integridad del diseño y la DB.
  validates :title, presence: true,
                    length: { minimum: 3, maximum: 50 },
                    uniqueness: { scope: :category_id, message: "Ya existe una tarea con ese nombre en esta categoria"}
  # VALIDACIÓN DE UNICIDAD (Nivel Avanzado):
  # uniqueness: Evita nombres duplicados.
  # scope: :category_id -> La unicidad solo se aplica DENTRO de la misma categoría.
  # Esto permite tener "Lavar" en Hogar y "Lavar" en Trabajo al mismo tiempo.

  # VALIDACIÓN DE DESCRIPCIÓN:
  # allow_blank: true -> Si el usuario no escribe nada, Rails lo permite.
  # Pero si escribe algo, debe cumplir con el máximo de 500 caracteres.
  validates :description, length: { maximum: 500 }, allow_blank: true

  # SCOPES (Consultas predefinidas):
  # Es un atajo para ordenar los registros. 'recent' se puede llamar desde el 
  # controlador: Task.recent.all
  # -> { ... } es un "lambda" (una función pequeña que se ejecuta al llamar al scope).
  scope :recent, -> { order(created_at: :desc) }

end