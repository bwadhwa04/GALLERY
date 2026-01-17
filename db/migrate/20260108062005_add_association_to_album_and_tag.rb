class AddAssociationToAlbumAndTag < ActiveRecord::Migration[8.1]
  def change
    create_join_table :albums, :tags
  end
end
