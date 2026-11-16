namespace :bootsnap do
  desc "Delete bootsnap cache files that have not been written for a while"
  task :prune_cache do
    on roles(:app) do
      cache_path = fetch :bootsnap_cache_path
      if test("[ -d #{cache_path} ]")
        execute :find, cache_path, "-type", "f", "-mtime", "+#{fetch :bootsnap_cache_max_age_days}", "-delete"
      end
    end
  end
end
