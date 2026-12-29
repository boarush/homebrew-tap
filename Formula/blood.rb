class Blood < Formula
  desc "Compiler and toolchain for the Blood programming language"
  homepage "https://blood-lang.org/"
  license "MIT"
  revision 1

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-macos-arm64.tar.gz"
    sha256 "d057a989731a975d68da322a5cee546b72dff5a0553ae9a7df0bf3cdbe2bf028"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_arm do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-linux-arm64.tar.gz"
      sha256 "5dfb7513c951b806aa32caf6c2bfedefd07e509571634624f5f27062ad219870"
    end
    on_intel do
      url "https://github.com/anomalyco/blood/releases/download/v0.0.26/blood-0.0.26-linux-x86_64.tar.gz"
      sha256 "48d8559540831112ae35d5699db990eec5176566eee8e3ac29505fd34e62c1e6"
    end

    depends_on "llvm"
  end

  def install
    # The compiler expects its sealed standard library beside the executable.
    libexec.install Dir["*"]

    %w[blood blood-dev].each do |tool|
      if OS.linux?
        (bin/tool).write_env_script libexec/tool, PATH: "#{Formula["llvm"].opt_bin}:$PATH"
      else
        bin.install_symlink libexec/tool
      end
    end

    generate_completions_from_executable bin/"blood-dev", "--completions"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/blood --version")
    system bin/"blood", "new", "hello"
    cd "hello" do
      system bin/"blood", "test"
      assert_equal "hello from hello", shell_output("#{bin}/blood run").strip
    end
  end
end
