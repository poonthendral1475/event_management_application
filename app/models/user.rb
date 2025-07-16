class User < ApplicationRecord
  has_many :events, dependent: :destroy
  has_many :event_attendees, dependent: :destroy
  has_many :attending_events, through: :event_attendees, source: :event

  validates :name, presence: true, length: { maximum: 50 }
  validates :email, presence: true, uniqueness: true, length: { maximum: 255 },
            format: { with: URI::MailTo::EMAIL_REGEXP }

end
