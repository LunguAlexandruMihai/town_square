class Event < ApplicationRecord
  belongs_to :group
  belongs_to :author, class_name: "User", optional: true

  validates :title, presence: true
  validates :description, presence: true
  validates :date, presence: true

  validate :date_must_be_valid_date
  validate :date_must_not_be_in_the_past

  before_create :set_author
  before_create :set_author_name

  private

  def set_author
    self.author ||= Current.user
  end

  def set_author_name
    self.author_name = author.full_name if author
  end

  def date_must_be_valid_date
    return if date.blank?

    Date.parse(date.to_s)
  rescue ArgumentError
    errors.add(:date, "is not a valid date")
  end

  def date_must_not_be_in_the_past
    return if date.blank?
    
    if date < Date.today
      errors.add(:date, "cannot be in the past")
    end
  end
end
