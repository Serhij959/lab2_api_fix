class Post < ApplicationRecord
  belongs_to :author

  validates :title, :body, presence: true

  def self.ransackable_attributes(_auth_object = nil)
    %w[id title body author_id created_at updated_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[author]
  end
end