defmodule AshTypescript.Test.CrossControllerCollision.GlobalItems do
  @moduledoc """
  Test typed controller — shares :create and :index action names with RegionItems.
  """
  use AshTypescript.TypedController

  typed_controller do
    module_name AshTypescript.Test.GlobalItemsController
    namespace "global_items"

    get :index do
      run fn conn, _params -> Plug.Conn.send_resp(conn, 200, "GlobalIndex") end
    end

    post :create do
      run fn conn, _params -> Plug.Conn.send_resp(conn, 200, "GlobalCreated") end
      argument :name, :string, allow_nil?: false
    end
  end
end

defmodule AshTypescript.Test.CrossControllerCollision.RegionItems do
  @moduledoc """
  Test typed controller — shares :create and :index action names with GlobalItems.
  """
  use AshTypescript.TypedController

  typed_controller do
    module_name AshTypescript.Test.RegionItemsController
    namespace "region_items"

    get :index do
      argument :region_id, :string, allow_nil?: false
      run fn conn, _params -> Plug.Conn.send_resp(conn, 200, "RegionIndex") end
    end

    post :create do
      argument :region_id, :string, allow_nil?: false
      run fn conn, _params -> Plug.Conn.send_resp(conn, 200, "RegionCreated") end
      argument :name, :string, allow_nil?: false
    end
  end
end

defmodule AshTypescript.Test.CrossControllerCollision.UniqueAction do
  @moduledoc """
  Test typed controller with a unique action name — should keep short name.
  """
  use AshTypescript.TypedController

  typed_controller do
    module_name AshTypescript.Test.UniqueActionController
    namespace "unique"

    get :dashboard do
      run fn conn, _params -> Plug.Conn.send_resp(conn, 200, "Dashboard") end
    end
  end
end
