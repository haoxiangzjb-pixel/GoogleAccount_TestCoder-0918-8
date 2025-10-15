# This is a Chef recipe to install a package
# Recipe: install_package

package 'curl' do
  action :install
end

# You can customize this recipe to install other packages as needed
# For example, to install multiple packages:
#
# %w[git vim nano].each do |pkg|
#   package pkg do
#     action :install
#   end
# end