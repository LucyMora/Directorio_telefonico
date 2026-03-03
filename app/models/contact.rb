class Contact < ApplicationRecord
  has_many :phones, dependent: :destroy
  accepts_nested_attributes_for :phones, allow_destroy: true

  def age
    return unless dob
    today = Date.today
    age = today.year - dob.year
    age -= 1 if today < dob + age.years
    age
  end
end
