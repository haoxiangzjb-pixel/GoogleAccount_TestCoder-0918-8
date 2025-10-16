# A sample Chef recipe to install a package
package 'curl' do
  action :install
end

# Example with conditional logic
package 'vim' do
  action :install
  not_if { platform?('windows') }
end