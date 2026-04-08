class CreateArticleCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :article_categories do |t|
      t.integer :article_id
      t.integer :category_id

      t.index [ :article_id, :category_id ], unique: true
    end
  end
end
