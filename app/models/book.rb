class Book < ApplicationRecord
  belongs_to :author
  has_many :borrowings, dependent: :restrict_with_error
  has_many :members, through: :borrowings

  validates :title, presence: true
  validates :isbn, presence: true, uniqueness: true
  validates :published_year, numericality: { only_integer: true, less_than_or_equal_to: -> { Date.current.year } }, allow_nil: true
end
