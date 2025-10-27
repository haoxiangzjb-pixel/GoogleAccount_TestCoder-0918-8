# Puppet class for network configuration
class puppet_network_config {
  # Define network configuration parameters
  $network_interfaces = [
    {
      name => 'eth0',
      ip   => '192.168.1.10',
      netmask => '255.255.255.0',
      gateway => '192.168.1.1',
    }
  ]

  # Configure network interfaces
  define network_interface (
    String $name,
    String $ip,
    String $netmask,
    String $gateway,
  ) {
    # Create network interface configuration file
    file { "/etc/network/interfaces.d/${name}":
      ensure  => file,
      content => template('puppet_network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['network-manager'],
      notify  => Service['networking'],
    }
  }

  # Apply network configurations
  $network_interfaces.each |$interface| {
    network_interface { $interface['name']:
      name    => $interface['name'],
      ip      => $interface['ip'],
      netmask => $interface['netmask'],
      gateway => $interface['gateway'],
    }
  }

  # Install network management package
  package { 'network-manager':
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Manage DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => "nameserver 8.8.8.8\nnameserver 8.8.4.4\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}

# Alternative implementation with more advanced features
class puppet_network_config_advanced {
  # Parameters for the class
  $dns_servers = ['8.8.8.8', '8.8.4.4']
  $interfaces = {}

  # Manage network interfaces based on hash of interfaces
  create_resources('network_interface_advanced', $interfaces)

  # Manage DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp', {
      'dns_servers' => $dns_servers
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Ensure network service is properly configured
  service { 'networking':
    ensure  => true,
    enable  => true,
    restart => 'systemctl restart networking',
  }
}

# Define resource type for network interfaces
define network_interface_advanced (
  String $ip_address,
  String $netmask = '255.255.255.0',
  Optional[String] $gateway = undef,
  Boolean $manage_route = true,
) {
  # Interface configuration file
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => epp('puppet_network_config/interface_advanced.epp', {
      'name'       => $name,
      'ip_address' => $ip_address,
      'netmask'    => $netmask,
      'gateway'    => $gateway,
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Add route if gateway is specified
  if $manage_route and $gateway {
    exec { "add_route_${name}":
      command => "/sbin/ip route add default via ${gateway} dev ${name}",
      onlyif  => "/sbin/ip route | grep -q 'default via ${gateway}'",
    }
  }
}