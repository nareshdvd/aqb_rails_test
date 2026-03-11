class Post < ApplicationRecord
  belongs_to :user
  enum status: {
    draft: "draft",
    published: "published"
  }
  validates_presence_of :title, :status, :user_id
end
