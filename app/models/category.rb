class Category < ApplicationRecord
  has_many :events, dependent: :destroy

  validates :name, presence: true, uniqueness: true, length: { maximum: 100 }
end