# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = $facts['networking']['primary']
  $ipaddress = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_gateway']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => template('puppet_network_config/resolv.conf.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Hosts file management
  file { '/etc/hosts':
    ensure  => file,
    content => template('puppet_network_config/hosts.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Define a network interface resource type
define puppet_network_config::interface(
  $ipaddress,
  $netmask,
  $gateway = undef,
  $dns_servers = [],
  $ensure = 'present'
) {
  # Interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => $ensure,
    content => template('puppet_network_config/custom_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }
}