# Chef recipe to install a package
# This is a simple example that installs the 'curl' package

package 'curl' do
  action :install
end

# You can replace 'curl' with any package name you want to install
# For example, to install git:
#
# package 'git' do
#   action :install
# end

puts "Package installation recipe completed"