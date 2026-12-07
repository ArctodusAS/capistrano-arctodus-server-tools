desc 'Copy a log file from server to local machine'
task :fetch_server_log do
  on roles(:app) do
    color = SSHKit::Color.new($stdout)
    file_name = ENV['LOG'] || choose_server_log_file
    local_path = fetch(:local_log_dir).join(file_name)

    confirm_server_data_copy("#{color.colorize(file_name, :blue)} will be copied from #{color.colorize(fetch(:stage), :red)} and written to #{color.colorize(local_path.to_s, :blue)}.")

    download! server_log_dir.join(file_name).to_s, local_path.to_s

    if local_path.extname == '.gz' && !ENV['KEEP_GZ']
      system('gunzip', '-f', local_path.to_s, exception: true)
      local_path = local_path.sub_ext('')
    end

    info "Log written to #{local_path}"
  end
end
