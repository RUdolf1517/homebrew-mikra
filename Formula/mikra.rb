class Mikra < Formula
  desc "Type text to speak through a virtual microphone"
  homepage "https://github.com/RUdolf1517/Mikra"
  url "https://github.com/RUdolf1517/Mikra/releases/download/v0.5.0/mikra-v0.5.0-macos-arm64.tar.gz"
  version "0.5.0"
  sha256 "879781921a54cec03ac8aca94b51b59cb04a9ba0d5bda59514e0db43c500892b"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    libexec.install "mikra"
    pkgshare.install "data/en.txt", "data/ru.txt", "data/phrases.txt"
    pkgshare.install "packaging/config.conf" => "config.conf.example"
    doc.install "README.md", "data/ATTRIBUTION.md"

    (bin/"mikra").write <<~SH
      #!/bin/sh
      case "${XDG_DATA_HOME:-}" in
        /*) mikra_data_home="$XDG_DATA_HOME" ;;
        *) mikra_data_home="$HOME/.local/share" ;;
      esac
      if [ ! -d "$mikra_data_home/mikra" ]; then
        export XDG_DATA_HOME="#{share}"
      fi
      exec "#{libexec}/mikra" "$@"
    SH
    chmod 0755, bin/"mikra"
  end

  def caveats
    <<~EOS
      For virtual microphone output, install the BlackHole 2ch driver:
        brew install --cask blackhole-2ch

      Download the default voices (Yuri and Daniel):
        mikra voices install

      Run `mikra check` to verify audio, then start `mikra`.
      Press Ctrl+Option+Space to open the input panel.
      Press Cmd+, (or run `mikra settings`) to open config.conf in your editor.
      Press F3 to monitor the virtual microphone.

      For Hebrew, install the dictionary and the Carmit voice:
        mikra languages install he
        mikra voices install Carmit

      Start a line with >ru, >en or >he to speak in that language.
      Network translation is off by default; to allow it, run:
        mikra translate enable

      Synthesized speech is cached; run `mikra cache` to inspect it.
      To send a quiet click for each typed character into the virtual microphone while you type:
        mikra typing enable
      Run `mikra typing test` to hear it, `mikra typing disable` to turn it off.

      The example configuration is at:
        #{pkgshare}/config.conf.example
    EOS
  end

  test do
    assert_equal "mikra #{version}", shell_output("#{bin}/mikra --version").strip
    assert_match "Mikra #{version}", shell_output("#{bin}/mikra --info")

    ENV["XDG_CONFIG_HOME"] = (testpath/"config").to_s
    ENV["XDG_DATA_HOME"] = (testpath/"data").to_s
    ENV["XDG_CACHE_HOME"] = (testpath/"cache").to_s
    config_dir = testpath/"config/mikra"
    config_dir.mkpath
    (config_dir/"config.conf").write("audio_device = Mikra test unavailable device\n")
    check = "#{bin}/mikra check 2>&1"
    output = shell_output(check, 1)
    assert_match "Data directory:  #{pkgshare}", output
    assert_match "Cache directory: #{testpath}/cache/mikra", output
    assert_match "Cache directory: #{testpath}/cache/mikra", shell_output("#{bin}/mikra cache")
    assert_match "Network translation: disabled", shell_output("#{bin}/mikra translate")
    assert_match "Typing indicator: disabled", shell_output("#{bin}/mikra typing")

    user_data = testpath/"data/mikra"
    user_data.mkpath
    %w[en.txt ru.txt phrases.txt].each { |name| cp pkgshare/name, user_data }
    assert_match "Data directory:  #{user_data}", shell_output(check, 1)
  end
end
