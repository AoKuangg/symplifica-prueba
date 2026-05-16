class CreateBenefits < ActiveRecord::Migration[8.1]
  def change
    create_table :benefits do |t|
      t.integer :employee_id
      t.string :benefit_name
      t.decimal :amount

      t.timestamps
    end
  end
end
