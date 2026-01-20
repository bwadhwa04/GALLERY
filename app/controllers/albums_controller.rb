class AlbumsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_album_with_images, only: [ :show, :edit ]
  before_action :find_album, only: [ :destroy, :update ]

  def index
    @albums = current_user.albums.with_attached_images
    if params[:query].present?
      @albums = @albums.search_album(params[:query])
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
      redirect_to album_path(@album)
    else
      redirect_to root_path, alert: "There was an error!"
    end
  end

  def show; end

  def edit; end

  def update
    if params[:album][:images].present? # ------------> To Add new images to the Album
      @album.images.attach(params[:album][:images])
    end
    if @album.update(album_params) # -----------------> To Update the User
      redirect_to @album
    else
      redirect_to root_path
    end
  end

  def destroy
    if params[:image_id].present? # ------------> To destroy image from an album
      image = @album.images.find(params[:image_id])
      image.purge
      redirect_to edit_album_path(@album)
    else # ----------------------------> To destroy an album
      if @album.destroy
        redirect_to root_path
      else
        puts "an error has occured!!"
      end
    end
  end

  def attach_profile_image # ----------------> To add profile image to user profile
    current_user.profile_image.attach(params[:profile_image])
    redirect_to root_path
  end

  private

  def find_album
    @album = current_user.albums.find_by(id: params[:id])
  end

  def find_album_with_images
    @album = current_user.albums.with_attached_images.find(params[:id])
  end

  def album_params
    params.require(:album).permit(:title, :description, tags_attributes: [ :id, :tag_name, :_destroy ])
  end
end
