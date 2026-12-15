class Borrowing < ApplicationRecord
  belongs_to :book
  belongs_to :member

  validates :borrowed_on, :due_on, presence: true
  validate :due_on_after_borrowed_on

  scope :active, -> { where(returned_on: nil) }

  def returned?
    returned_on.present?
  end

  private

  def due_on_after_borrowed_on
    return if borrowed_on.blank? || due_on.blank?

    errors.add(:due_on, "must be after borrowed_on") if due_on < borrowed_on
  end
end
