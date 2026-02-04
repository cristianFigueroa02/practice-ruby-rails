class Category < ApplicationRecord
    has_many :tasks, dependent: :destroy

    validates :name, presence: true, uniqueness:{ case_sensitive: false }, length: { minimum: 3 }
    validates :color, presence: true
    validates :budget, numericality: { greater_than_or_equal_to: 0}
end
