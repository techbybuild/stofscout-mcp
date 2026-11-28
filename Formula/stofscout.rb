class Stofscout < Formula
  desc "Query Dutch robot vacuum prices, specifications, and parts from Stofscout"
  homepage "https://stofscout.nl/developers/cli"
  url "https://stofscout.nl/techbybuild-stofscout-cli-1.0.0.tgz"
  sha256 "bddef09b95d8ddc195bb0f937ac4b3100f702cc43f47990a1cb35096eb3eff48"

  depends_on "node"

  def install
    bin.install "stofscout.mjs" => "stofscout"
  end

  test do
    assert_match "stofscout [--sandbox]", shell_output("#{bin}/stofscout --help")
  end
end
