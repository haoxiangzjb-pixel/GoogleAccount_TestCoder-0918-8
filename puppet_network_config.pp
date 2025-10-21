# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface = 'eth0'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Exec['restart-network'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Set hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${::hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure DNS
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Restart network service
  exec { 'restart-network':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # Configure static IP using network manager
  exec { "configure-ip-${interface}":
    command => "/usr/bin/nmcli con mod '${interface}' ipv4.addresses ${ip_address}/${netmask} && /usr/bin/nmcli con mod '${interface}' ipv4.gateway ${gateway} && /usr/bin/nmcli con mod '${interface}' ipv4.dns '${dns_servers.join(',')}' && /usr/bin/nmcli con up '${interface}'",
    onlyif  => "/usr/bin/nmcli con show '${interface}'",
  }
}

# Define a network interface resource
define network_interface(
  String $ip_address,
  String $netmask = '255.255.255.0',
  Boolean $enable_dhcp = false,
) {
  if $enable_dhcp {
    $method = 'dhcp'
    $address_config = ''
  } else {
    $method = 'static'
    $address_config = "${ip_address}/${netmask}"
  }

  # Create network interface configuration
  file { "/etc/network/interfaces.d/${name}":
    ensure  => file,
    content => template('puppet_network_config/interface_def.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}