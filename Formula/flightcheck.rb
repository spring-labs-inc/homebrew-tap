class Flightcheck < Formula
  include Language::Python::Virtualenv

  desc "Guide bounded AI-assisted repository changes from request to landing"
  homepage "https://github.com/spring-labs-inc/FlightCheck"
  url "https://github.com/spring-labs-inc/FlightCheck/releases/download/v0.2.0/flightcheck-0.2.0-py3-none-any.whl",
      using: :nounzip
  version "0.2.0"
  sha256 "4ed198aee9722e2b05395245d0b305fa05f3e8a9821821dea12b398327e3ff95"
  license "FSL-1.1-MIT"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "python@3.13"
  uses_from_macos "git"

  def install
    ENV["PIP_NO_INDEX"] = "1"
    venv = virtualenv_create(libexec, "python3.13", system_site_packages: false)
    venv.pip_install_and_link buildpath/"flightcheck-0.2.0-py3-none-any.whl", build_isolation: false
    notice = (libexec/"lib").glob("python*/site-packages/flightcheck-*.dist-info/licenses/LICENSE").first
    odie "The reviewed distribution's license notice is missing" unless notice
    cp notice, prefix/"LICENSE"
  end

  test do
    assert_match "flightcheck #{version}", shell_output("#{bin}/flightcheck --version")
    project = testpath/"project"
    project.mkpath
    system "git", "init", "--quiet", project
    output = shell_output("#{bin}/flightcheck inspect #{project} --json")
    assert_kind_of Hash, JSON.parse(output)
    refute_path_exists project/".flightcheck"
  end
end
