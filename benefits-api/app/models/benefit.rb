class Benefit < ApplicationRecord
  validates :employee_id,  presence: true
  validates :benefit_name, presence: true
  validates :amount,       presence: true
end