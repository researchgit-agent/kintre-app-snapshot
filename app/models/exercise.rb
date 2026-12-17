class Exercise < ApplicationRecord
  has_many :workout_logs, dependent: :restrict_with_error

  BODY_PARTS = %w[胸 背中 肩 腕 脚 腹 その他].freeze
  EQUIPMENT_TYPES = %w[ダンベル バーベル スミスマシン].freeze

  serialize :equipment_types, coder: JSON

  validates :name, presence: true, uniqueness: true
  validates :body_part, presence: true, inclusion: { in: BODY_PARTS }

  def equipment_options?
    equipment_types.present? && equipment_types.size > 1
  end
end
