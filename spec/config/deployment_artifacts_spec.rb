require "rails_helper"

RSpec.describe "Deployment artifacts" do
  describe "Dockerfile" do
    it "exists at the project root" do
      expect(File.exist?(Rails.root.join("Dockerfile"))).to be true
    end

    it "starts FROM a Ruby base image" do
      first_from = File.readlines(Rails.root.join("Dockerfile")).find { |l| l.start_with?("FROM ") }
      expect(first_from).to match(/FROM (docker\.io\/library\/)?ruby:/i)
    end
  end

  describe "config/deploy.yml.example" do
    it "exists as a template students fill in" do
      expect(File.exist?(Rails.root.join("config/deploy.yml.example"))).to be true
    end

    it "references the Kamal proxy / SSL setup" do
      content = File.read(Rails.root.join("config/deploy.yml.example"))
      expect(content).to include("proxy")
      expect(content).to include("registry")
    end
  end

  describe "CI workflow" do
    it "exists at .github/workflows/ci.yml" do
      expect(File.exist?(Rails.root.join(".github/workflows/ci.yml"))).to be true
    end
  end

  describe "deploy workflow" do
    # The student should add a deploy.yml workflow that runs Kamal on main pushes.
    # We check it exists with a hint at what it does.
    it "exists at .github/workflows/deploy.yml after the student wires CD" do
      path = Rails.root.join(".github/workflows/deploy.yml")
      expect(File.exist?(path)).to be(true),
        "Add .github/workflows/deploy.yml that runs `kamal deploy` on push to main."
    end
  end
end
