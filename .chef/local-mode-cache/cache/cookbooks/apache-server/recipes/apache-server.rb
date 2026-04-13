#
# Cookbook:: apache-server
# Recipe:: apache-server
#
# Copyright:: 2026, The Authors, All Rights Reserved.
#
package "httpd" do
  action :install
end

file "/var/www/html/index.html" do
  content "This is automation via chef manager"
  action :create
end

service "httpd" do
  action [:enable, :start]
end
