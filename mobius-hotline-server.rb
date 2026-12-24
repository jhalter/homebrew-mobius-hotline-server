class MobiusHotlineServer < Formula
  desc "Server for the Hotline chat, news, and file sharing protocol"
  homepage "https://github.com/jhalter/mobius"
  url "https://github.com/jhalter/mobius/archive/refs/tags/v0.25.0.tar.gz"
  sha256 "758d1763db6209829d7d4d480bf9848720a0e70b677d99c9760b02904396cbba"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w -X main.version=#{version}"), "./cmd/mobius-hotline-server"

    # Default config template, copied into var by post_install on first install.
    pkgshare.install "cmd/mobius-hotline-server/mobius/config"
  end

  post_install_steps do
    unless_path_exists "mobius/config", base: :var do
      copy "config", "mobius/config", source_base: :pkgshare, target_base: :var, recursive: true
    end
  end

  def caveats
    <<~EOS
      The server config directory is:
        #{var}/mobius/config
      It is created on first install and is left untouched by upgrades.
    EOS
  end

  service do
    run [opt_bin/"mobius-hotline-server", "-config", var/"mobius/config"]
    keep_alive true
    log_path var/"log/mobius-hotline-server.log"
    error_log_path var/"log/mobius-hotline-server.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobius-hotline-server -version")
  end
end
