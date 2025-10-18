# A Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = 'eth0',
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']
} {
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Set static IP configuration
  file { '/etc/hostname':
    ensure  => file,
    content => "${::hostname}\n",
  }

  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
  }

  # Install required packages
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }
}

# Define resource for individual network interfaces
define puppet_network_interface(
  String $ipaddress,
  String $netmask = '255.255.255.0',
  Boolean $use_dhcp = false
) {
  if $use_dhcp {
    $config_content = "iface ${name} inet dhcp\n"
  } else {
    $config_content = "iface ${name} inet static\naddress ${ipaddress}\nnetmask ${netmask}\n"
  }

  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => $config_content,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}