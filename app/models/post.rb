class Post < ApplicationRecord
  validates :title, presence: true
  validates :body, presence: true

  # published_at is stored as datetime timestamp (string format: "2025-12-19 18:30:00")
  scope :published, -> { 
    # published_at is stored as datetime, compare with current time
    now = Time.current
    where('published_at IS NULL OR published_at <= ?', now)
  }
  scope :scheduled, -> { 
    # published_at is stored as datetime, compare with current time
    now = Time.current
    where('published_at IS NOT NULL AND published_at > ?', now)
  }

  def published?
    return true if published_at.nil?
    # Compare datetime timestamps
    published_at <= Time.current
  end
end

