class User < ApplicationRecord
  has_secure_password

  has_many :sessions, dependent: :destroy
  has_many :events, foreign_key: :author_id, dependent: :nullify

  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: /\A(.+)@(.+)\z/, message: "Email invalid" }

  def full_name
    [first_name, last_name].join(" ")
  end
end
