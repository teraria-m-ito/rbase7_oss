# プラグインのルートは config/routes/rbase_*.rb から読む。
# Engine が同じ config/routes.rb を routes_reloader に足すと2回定義されるので外す。
drawn = Dir[Rails.root.join("config/routes/*.rb")].filter_map do |path|
  File.realpath(path)
rescue Errno::ENOENT
  nil
end

Rails.application.routes_reloader.paths.delete_if do |path|
  real = File.realpath(path)
  drawn.include?(real)
rescue Errno::ENOENT
  false
end
