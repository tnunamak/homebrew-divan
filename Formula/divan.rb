class Divan < Formula
  include Language::Python::Virtualenv

  desc "Search and write markdown knowledge-base repos from one command"
  homepage "https://github.com/tnunamak/divan"
  url "https://files.pythonhosted.org/packages/33/0f/fd9be6aeab85b3fb4880bc33deabeecdb0df60d2182bf8361394e30e9840/divan_cli-0.2.4.tar.gz"
  sha256 "edb2f12b513a385996be14e0cea658c1205c76cc6502164900964d1c60316cab"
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
