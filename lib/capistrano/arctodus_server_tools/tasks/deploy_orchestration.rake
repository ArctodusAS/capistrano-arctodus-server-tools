namespace :deploy do
  desc "Start application servers"
  task :start do
    on roles(:app) do
      invoke "puma:systemd_start"
      invoke "delayed_job:start" if delayed_job_installed?
    end
  end

  desc "Stop application servers"
  task :stop do
    on roles(:app) do
      invoke "puma:systemd_stop"
      invoke "delayed_job:stop" if delayed_job_installed?
    end
  end

  desc "Restart application servers"
  task :restart do
    return if fetch(:_skip_restart) == true
    on roles(:app) do
      invoke "puma:release_dependent_restart"
      invoke "delayed_job:restart" if delayed_job_installed?
    end
  end

  desc "Stop delayed_job before migrations"
  task :stop_delayed_job do
    on roles(:app) do
      invoke "delayed_job:stop" if delayed_job_installed?
    end
  end

  desc "Trigger cron job maintainer"
  task :cron_setup do
    return if fetch(:_skip_restart) == true
    on roles(:app) do
      if delayed_cron_job_installed?
        within release_path do
          with rails_env: fetch(:rails_env) do
            execute :bundle, :exec, :rails, :runner, "Delayed::JobMaintainer.update_jobs"
          end
        end
      end
    end
  end

  desc "Deploy without restarting application servers"
  task :without_restart do
    set :_skip_restart, true
    invoke "deploy"
  end
end
