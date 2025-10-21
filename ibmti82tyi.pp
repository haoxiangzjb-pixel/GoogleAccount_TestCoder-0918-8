# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $network_interface = $vars ? {
    'network_interface' => $vars['network_interface'],
    default             => 'eth0',
  }
  
  $ip_address = $vars ? {
    'ip_address' => $vars['ip_address'],
    default      => '192.168.1.100',
  }
  
  $netmask = $vars ? {
    'netmask' => $vars['netmask'],
    default   => '255.255.255.0',
  }
  
  $gateway = $vars ? {
    'gateway' => $vars['gateway'],
    default   => '192.168.1.1',
  }
  
  $dns_servers = $vars ? {
    'dns_servers' => $vars['dns_servers'],
    default       => ['8.8.8.8', '8.8.4.4'],
  }

  # Configure network interface
  file { "/etc/network/interfaces.d/${network_interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install network manager package if needed
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => File["/etc/network/interfaces.d/${network_interface}"],
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv_conf.epp', {
      'dns_servers' => $dns_servers,
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Define resource for individual network interface
define puppet_network_config::interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns_servers = [],
) {
  file { "/etc/network/interfaces.d/${title}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}