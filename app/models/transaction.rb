class Transaction < ApplicationRecord
  belongs_to :vendor

  validates :description, presence: true
  validates :happened_on, presence: true
end
