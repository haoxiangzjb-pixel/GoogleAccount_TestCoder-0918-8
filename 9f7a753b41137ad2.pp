# A Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $::networking['interfaces'][0],
  $ip_address = '192.168.1.10',
  $netmask = '255.255.255.0',
  $gateway = '192.168.1.1',
  $dns_servers = ['8.8.8.8', '8.8.4.4']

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

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Define a network interface resource type
define puppet_network_config::interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns_servers = [],
) {
  # Create the interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    notify  => Service['networking'],
  }
}