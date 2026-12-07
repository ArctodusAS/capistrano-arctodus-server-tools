# Arctodus server tools

Zero downtime deploys with Puma, Rbenv, SystemD and Capistrano.  
DB sync server->local with pg_dump/pg_restore.

Gemfile:
```ruby
gem 'capistrano-arctodus-server-tools', git: "git@github.com:ArctodusAS/capistrano-arctodus-server-tools.git", require: false
```

Capfile:
```ruby
require 'capistrano/arctodus_server_tools'
install_plugin Capistrano::ArctodusServerTools::Plugin
```

**Bootsnap cache pruning**

Bootsnap keys its cache on absolute file paths, so every release leaves behind a dead set of entries for the app code. Each deploy deletes cache files older than `bootsnap_cache_max_age_days` (default 30) from `bootsnap_cache_path` (default `shared/tmp/cache/bootsnap`).

**Fetching server logs**

`cap production fetch_server_log` lists the server log files (`ls -lhtr`) and downloads the chosen one to `local_log_dir` (default: the current directory). Gzipped logs are unzipped locally.

- `NO_FILTER=1` also lists delayed_job and Skylight logs
- `LOG=production.log.4.gz` skips the prompt
- `KEEP_GZ=1` keeps gzipped logs compressed

**Development / contributing**

Temporarily set a local path in the Gemfile
```ruby
gem 'capistrano-arctodus-server-tools', path: '/code/gems/capistrano-arctodus-server-tools', require: false
```
Make changes on new branch and open Github PR
