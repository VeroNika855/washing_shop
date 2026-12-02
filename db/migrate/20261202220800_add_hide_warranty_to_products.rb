class AddHideWarrantyToProducts < ActiveRecord::Migration[7.2]
  def change
    add_column :products, :hide_warranty, :boolean, null: false, default: false
  end
end