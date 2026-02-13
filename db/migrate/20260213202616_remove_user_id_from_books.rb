class RemoveUserIdFromBooks < ActiveRecord::Migration[8.1]
  def change
    remove_reference :books, :user, foreign_key: true
  end
end