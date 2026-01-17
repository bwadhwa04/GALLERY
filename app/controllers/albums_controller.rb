class AlbumsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_album_with_images, only: [ :show, :edit ]
  before_action :find_album, only: [ :destroy, :update, :remove_tag ]

  def index
    @albums = current_user.albums.with_attached_images

    if params[:query].present?
      @albums = @albums.left_joins(:tags).where("albums.title ILIKE :q OR tags.tag_name ILIKE :q", q: "%#{params[:query]}%").distinct
    end
  end

  def new
    @album = current_user.albums.build
    @album.tags.build
  end

  def create
    @album = current_user.albums.build(album_params)
    @album.images.attach(params[:album][:images])

    if @album.save!
      attach_tags(@album)
      redirect_to album_path(@album)
    else
      redirect_to root_path, alert: "There was an error!"
    end
  end

  def show; end

  def edit; end

  def update
    if params[:album][:images].present?
      @album.images.attach(params[:album][:images])
    end
    if @album.update(album_params)
      attach_tags(@album)
      redirect_to @album
    else
      redirect_to root_path
    end
  end

  def destroy
    if params[:image_id].present?
      image = @album.images.find(params[:image_id])
      image.purge

      redirect_to edit_album_path(@album)
    else
      if @album.destroy
        redirect_to root_path
      else
        puts "an error has occured!!"
      end
    end
  end

  def remove_tag
    if params[:tag_id].present?
      tag = @album.tags.find(params[:tag_id])
      tag.destroy

      redirect_to edit_album_path(@album)
    else
      redirect_to root_path
    end
  end

  def add_images
  end

  private

  def find_album
    @album = Album.find_by(id: params[:id])
  end

  def find_album_with_images
    @album = current_user.albums.with_attached_images.find(params[:id])
  end

  def album_params
    params.require(:album).permit(:title, :description)
  end

  def attach_tags(album)
    return if params[:album][:tag_names].blank?

    tag_names = JSON.parse(params[:album][:tag_names])
    tag_names.each do |name|
      tag = Tag.find_or_create_by(tag_name: name)
      album.tags << tag unless album.tags.include?(tag)
    end
  end
end
