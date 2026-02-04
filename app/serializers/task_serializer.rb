class TaskSerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :completed, :category_id

  belongs_to :category
end
