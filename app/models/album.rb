class Album < ApplicationRecord
  belongs_to :user
  has_and_belongs_to_many :tags

  has_many_attached :images
  validates_presence_of :title
end
