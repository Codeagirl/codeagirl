# Run after: bundle exec jekyll build
require "yaml"

site = "_site"
def assert(condition, message)
  abort("FAIL: #{message}") unless condition
end

def read_page(root, url)
  path = File.join(root, url.sub(%r{^/}, ""), "index.html")
  assert(File.file?(path), "Missing generated page #{url}")
  File.read(path)
end

categories = YAML.safe_load_file("_data/project_categories.yml").to_h { |category| [category["name"], category["url"]] }
home = read_page(site, "/")
all = read_page(site, "/projects/")
featured = read_page(site, "/projects/star/")
archives = categories.transform_values { |url| read_page(site, url) }

projects = Dir["_projects/*.md"]
assert(!projects.empty?, "No project source files found")
projects.each do |source|
  data = YAML.safe_load(File.read(source).split(/^---[ \t]*\r?\n/, 3).fetch(1))
  %w[title summary category].each { |field| assert(data[field].is_a?(String) && !data[field].empty?, "#{source}: #{field} is required") }
  slug = File.basename(source, ".md")
  assert(slug.match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/), "#{source}: use a lowercase hyphenated slug")
  assert(categories.key?(data["category"]), "#{source}: unknown category")
  url = "/projects/#{slug}/"
  detail = read_page(site, url)
  link = "href=\"#{url}\""
  assert(all.include?(link), "All-projects page missing #{url}")
  archives.each do |category, page|
    assert(page.include?(link) == (category == data["category"]), "Incorrect category listing for #{url} in #{category}")
  end
  [home, featured].each do |page|
    assert(page.include?(link) == (data["featured"] == true), "Incorrect featured listing for #{url}")
  end
  photos = []
  photos << { "src" => data["image"], "alt" => data["image_alt"] } if data["image"]
  photos.concat(data["gallery"] || [])
  photos.each do |photo|
    assert(photo["src"].is_a?(String) && photo["src"].start_with?("/images/"), "#{source}: image path must start with /images/")
    assert(photo["alt"].is_a?(String) && !photo["alt"].empty?, "#{source}: missing photo alt text")
    assert(File.file?(File.join(site, photo["src"].sub(%r{^/}, ""))), "#{source}: missing image #{photo["src"]}")
    assert(detail.include?(photo["src"]), "#{source}: image missing from detail page")
  end
end

{
  "/home/" => "/",
  "/projects/Engineering/Li-fi Board/" => "/projects/li-fi-sensor-board/",
  "/projects/material/Candle Holder/" => "/projects/candle-holder/",
  "/projects/material/Dice Tower/" => "/projects/dice-tower/"
}.each do |old, target|
  page = read_page(site, old)
  assert(page.include?("href=\"#{target}\""), "Missing legacy redirect #{old}")
end

puts "PASS: #{projects.size} project pages, archive links, images, and legacy redirects."
