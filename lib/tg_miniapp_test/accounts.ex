defmodule TgMiniappTest.Accounts do
  use Ash.Domain, otp_app: :tg_miniapp_test, extensions: [AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource TgMiniappTest.Accounts.Token
    resource TgMiniappTest.Accounts.User
  end
end
