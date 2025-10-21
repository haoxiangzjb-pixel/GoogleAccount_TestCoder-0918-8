# Chef Recipe to Install a Package
#
# This recipe installs a package using the package resource

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# You can also specify a particular package manager
# For example, to use apt specifically on Ubuntu/Debian:
# package 'curl' do
#   action :install
#   provider :apt_package
# end