class Divan < Formula
  include Language::Python::Virtualenv

  desc "Search and write markdown knowledge-base repos from one command"
  homepage "https://github.com/tnunamak/divan"
  url "https://files.pythonhosted.org/packages/08/f2/2439d61d6e98abdb3765412979357ab8fffd29c0c289a42d3aabeb41621b/divan_cli-0.2.3.tar.gz"
  sha256 "801f2a749b614945b3640cd9e5b29b18522695d150f961a0a72c9ebabb7018f0"
  license "Apache-2.0"

  depends_on "python@3.13"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"divan", "--help"
    assert_match "divan", shell_output("#{bin}/divan skill")
  end
end
