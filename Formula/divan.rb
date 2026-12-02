class Divan < Formula
  include Language::Python::Virtualenv

  desc "Search and write markdown knowledge-base repos from one command"
  homepage "https://github.com/tnunamak/divan"
  url "https://files.pythonhosted.org/packages/0e/62/21751d2ad2beeb238e76a3c2682fefe9fabb5e7160cbc5823da6421f1483/divan_cli-0.2.0.tar.gz"
  sha256 "8522dc281317c997180e7e6bd7786f8f7ebbe5532cc786328fa4e1525a127894"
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
