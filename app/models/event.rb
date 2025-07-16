class Event < ApplicationRecord
  belongs_to :user
  belongs_to :category

  has_many :event_tags, dependent: :destroy
  has_many :tags, through: :event_tags

  has_many :event_attendees, dependent: :destroy
  has_many :attendees, through: :event_attendees, source: :user

  validates :title, presence: true, length: { maximum: 150 }
  validates :description, presence: true, length: { maximum: 1000 }
  validates :scheduled_at, presence: true
  validate  :date_must_be_in_future

  before_validation :set_default_date, on: :create

  scope :upcoming, -> { where('scheduled_at > ?', Time.current).order(scheduled_at: :asc) }
  scope :past,     -> { where('scheduled_at <= ?', Time.current).order(scheduled_at: :desc) }

  private

  def set_default_date
    self.scheduled_at ||= 7.days.from_now
  end

  def date_must_be_in_future
    if scheduled_at.present? && scheduled_at <= Time.current
      errors.add(:scheduled_at, "must be in the future")
    end
  end
end