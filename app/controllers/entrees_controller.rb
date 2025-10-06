class EntreesController < ApplicationController
  before_action :set_entree, only: [:show, :edit, :update, :destroy]

  def index
    @entrees = Entree.all
  end

  def show
  end

  def new
    @entree = Entree.new
  end

  def create
    @entree = Entree.new(entree_params)
    if @entree.save
      redirect_to @entree, notice: "Nouvelle entrée ajoutée !"
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @entree.update(entree_params)
      redirect_to @entree, notice: "Entrée mise à jour !"
    else
      render :edit
    end
  end

  def destroy
    @entree.destroy
    redirect_to entrees_path, notice: "Entrée supprimée."
  end

  private

  def set_entree
    @entree = Entree.find(params[:id])
  end

  def entree_params
    params.require(:entree).permit(:titre, :contenu, :humeur)
  end
end
