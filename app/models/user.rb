class User < ApplicationRecord
  has_many :posts
  validates_presence_of :email, :full_name
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  accepts_nested_attributes_for :posts
end
