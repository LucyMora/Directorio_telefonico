class Phone < ApplicationRecord
  belongs_to :contact

  validates :phone_type, inclusion: { in: ['landline', 'mobile'] }
  validates :number, presence: true

  validate :valid_number_format

  def valid_number_format
    if phone_type == "landline"
      unless number.match?(/\A(2|4|5)\d{3}-\d{4}\z/)
        errors.add(:number, "Formato inválido para teléfono fijo")
      end
    elsif phone_type == "mobile"
      unless number.match?(/\A(6|7|8)\d{3}-\d{4}\z/)
        errors.add(:number, "Formato inválido para móvil")
      end
    end
  end
end
