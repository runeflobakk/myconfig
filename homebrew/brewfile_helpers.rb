module ModularBrewfile

  PERSONAL_BREWFILE = File.join(__dir__, "Brewfile.personal")

  def brewfile(brewfile_path, silent: true, allow_missing: false)
    path = File.expand_path(brewfile_path)

    if File.exist?(path)
      puts "Including #{brewfile_path}" unless silent
      instance_eval(File.read(path), path)
    elsif allow_missing
      puts "Skipping #{brewfile_path} because it does not exist" unless silent
    else
      raise "Required #{brewfile_path} not found!"
    end
  end
end
