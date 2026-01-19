defmodule TgMiniappTestWeb.ProfileLive do
  use TgMiniappTestWeb, :live_view

  on_mount {TgMiniappTestWeb.LiveUserAuth, :live_user_required}

  def render(assigns) do
    ~H"""
    <div class="max-w-md mx-auto mt-10 p-6 bg-base-100 rounded-lg shadow-xl">
      <h1 class="text-2xl font-bold mb-6 text-center">User Profile</h1>

      <div class="avatar placeholder flex justify-center mb-6">
        <div class="bg-neutral text-neutral-content rounded-full w-24">
          <img src={@current_user.picture} />
        </div>
      </div>

      <div class="space-y-4">
        <div>
          <label class="label">
            <span class="label-text font-bold">First Name</span>
          </label>
          <div class="p-3 bg-base-200 rounded-lg">
            {@current_user.first_name || "N/A"}
          </div>
        </div>

        <div>
          <label class="label">
            <span class="label-text font-bold">Last Name</span>
          </label>
          <div class="p-3 bg-base-200 rounded-lg">
            {@current_user.last_name || "N/A"}
          </div>
        </div>

        <div>
          <label class="label">
            <span class="label-text font-bold">Username</span>
          </label>
          <div class="p-3 bg-base-200 rounded-lg">
            @{@current_user.username || "N/A"}
          </div>
        </div>

        <div>
          <label class="label">
            <span class="label-text font-bold">Telegram ID</span>
          </label>
          <div class="p-3 bg-base-200 rounded-lg">
            {@current_user.telegram_id || "N/A"}
          </div>
        </div>

        <div>
          <label class="label">
            <span class="label-text font-bold">Database ID</span>
          </label>
          <div class="p-3 bg-base-200 rounded-lg text-xs break-all">
            {@current_user.id}
          </div>
        </div>
      </div>

      <div class="mt-8 text-center">
        <.link href="/sign-out" class="btn btn-error btn-outline">Sign Out</.link>
      </div>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
