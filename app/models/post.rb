class Post < ApplicationRecord
  belongs_to :user

  validates :title, presence: true

  enum :status, %i[active inactive]
end
