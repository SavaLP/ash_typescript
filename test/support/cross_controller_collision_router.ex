defmodule AshTypescript.Test.CrossControllerCollisionRouter do
  @moduledoc """
  Test router where different controllers define routes with the same action names.
  This triggers cross-controller collision detection.
  """
  use Phoenix.Router

  scope "/" do
    get "/items", AshTypescript.Test.GlobalItemsController, :index
    post "/items", AshTypescript.Test.GlobalItemsController, :create
    get "/dashboard", AshTypescript.Test.UniqueActionController, :dashboard
  end

  scope "/region/:region_id" do
    get "/items", AshTypescript.Test.RegionItemsController, :index
    post "/items", AshTypescript.Test.RegionItemsController, :create
  end
end
