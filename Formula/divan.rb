class Divan < Formula
  include Language::Python::Virtualenv

  desc "Search and write markdown knowledge-base repos from one command"
  homepage "https://github.com/tnunamak/divan"
  url "https://files.pythonhosted.org/packages/08/59/4f77da8db0c8ee00bc2c62365bd2e59455555835b2dba93d5b94de930ab4/divan_cli-0.2.2.tar.gz"
  sha256 "98ce2ee0b4e2a22feb81422980d606a2dfcc05138b2f09fb4efba444fb70712b"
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
