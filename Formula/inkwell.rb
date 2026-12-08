class Inkwell < Formula
  desc "Morning newspaper about yesterday's agent work and commits"
  homepage "https://github.com/randyellis-wealthberry/inkwell"
  url "https://github.com/randyellis-wealthberry/inkwell/archive/refs/tags/v2.0.0.tar.gz"
  sha256 "268ef7a7821e1023d1231d8261ad8682d272cc1c4e26b323c24bca7c225d68f5"
  license "MIT"

  depends_on "node"

  def install
    # The CLI finds Model.js and lib/ beside bin/, so keep the package shape.
    libexec.install "bin", "lib", "Model.js", "package.json", "README.md", "LICENSE"
    bin.install_symlink libexec/"bin/inkwell.js" => "inkwell"
  end

  def caveats
    <<~EOS
      Set the paper each morning at 5, and set yesterday's edition now:

        inkwell install
        inkwell build
        inkwell open

      Pick another hour with: inkwell install --hour 7
      Stop the schedule with:  inkwell uninstall
    EOS
  end

  test do
    assert_match "Inkwell", shell_output("#{bin}/inkwell help")
    assert_match "editions", shell_output("#{bin}/inkwell status")
  end
end
