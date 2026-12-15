class Member < ApplicationRecord
  has_many :borrowings, dependent: :restrict_with_error
  has_many :books, through: :borrowings

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, format: { with: URI::MailTo::EMAIL_REGEXP }
end
