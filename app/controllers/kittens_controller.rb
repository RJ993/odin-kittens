class KittensController < ApplicationController
  def index
    @kittens = Kitten.all

    respond_to do |format|
        format.html # index.html.erb
        format.xml  { render xml: @kittens }
        format.json { render json: @kittens }
      end
  end

  def show
    @kitten = Kitten.find(params[:id])

    respond_to do |format|
        format.html # show.html.erb
        format.xml  { render xml: @kitten }
        format.json { render json: @kitten }
      end
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)

    if @kitten.save
      flash[:notice] = "Kitten successfully put into this world"
      redirect_to @kitten
    else
      flash[:notice] = "Kitten compromised"
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @kitten = Kitten.find(params[:id])
  end

  def update
    @kitten = Kitten.find(params[:id])

    if @kitten.update(kitten_params)
      flash[:notice] = "Kitten successfully changed"
      redirect_to @kitten
    else
      flash[:notice] = "Kitten changes compromised"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @kitten = Kitten.find(params[:id])
    @kitten.destroy

    flash[:notice] = "You are a heartless thug..."
    redirect_to root_path, status: :see_other
  end

  private

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end
end
