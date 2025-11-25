class Quiz < ApplicationRecord
  has_many :questions

  validates :name, presence: true, uniqueness: true
end