class Album < ApplicationRecord
  belongs_to :user
  has_and_belongs_to_many :tags
  has_many_attached :images
  validates_presence_of :title
  accepts_nested_attributes_for :tags, allow_destroy: true
  scope :search_album, ->(query) { left_joins(:tags).where("albums.title ILIKE :q OR tags.tag_name ILIKE :q", q: "%#{query}%").distinct }
  before_validation :associate_existing_tags, on: [ :create, :update ]

  private

  def associate_existing_tags
    self.tags.each do |tag|
      next if tag.persisted?

      existing = Tag.find_or_create_by(tag_name: tag.tag_name)
      self.tags.delete(tag)
      self.tags << existing
    end
  end
end
