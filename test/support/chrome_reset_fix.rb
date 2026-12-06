# 新しい Chrome(158 で確認)では、CDP の Storage.clearDataForOrigin に origin "*" を渡すと
# "invalid argument: * is not a valid URL" のエラーになる。
# Capybara 3.40.0 の ChromeDriver#reset! は、テストの後片付けでこの呼び出しをするため、
# 画面の確認がすべて通っても、テストがエラーで終わる。
# origin が "*" のときだけ、Cookie を Network.clearBrowserCookies で消す呼び出しに置き換える。
# このときの localStorage の消去は省かれるが、アプリは localStorage を使っていない(ログイン状態は Cookie)。
# Capybara 側で直ったら、このファイルは消してよい。
require "capybara/selenium/driver"

module ChromeResetWildcardOriginFix
  private

  def execute_cdp(cmd, params = {})
    return super unless cmd == "Storage.clearDataForOrigin" && params[:origin] == "*"

    super("Network.clearBrowserCookies")
  end
end

Capybara::Selenium::Driver::ChromeDriver.prepend(ChromeResetWildcardOriginFix)
