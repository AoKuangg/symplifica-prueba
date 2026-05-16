require 'rails_helper'

RSpec.describe Benefit, type: :model do
  it 'es valido con todos los atributos' do
    benefit = Benefit.new(
      employee_id:  1,
      benefit_name: 'Salud',
      amount:       150000
    )
    expect(benefit).to be_valid
  end

  it 'no es valido sin employee_id' do
    benefit = Benefit.new(benefit_name: 'Salud', amount: 150000)
    expect(benefit).not_to be_valid
  end

  it 'no es valido sin benefit_name' do
    benefit = Benefit.new(employee_id: 1, amount: 150000)
    expect(benefit).not_to be_valid
  end

  it 'no es valido sin amount' do
    benefit = Benefit.new(employee_id: 1, benefit_name: 'Salud')
    expect(benefit).not_to be_valid
  end
end