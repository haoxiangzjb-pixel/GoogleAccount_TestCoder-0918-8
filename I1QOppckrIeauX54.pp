# Puppet class for network configuration
class network_config (
  String $interface = 'eth0',
  String $ip_address = '192.168.1.10',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
) {
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('network/interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Configure static IP
  exec { "configure_ip_${interface}":
    command     => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif      => "/bin/expr '${ip_address}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$' >/dev/null",
    refreshonly => true,
  }

  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('network/resolv_conf.epp', {
      'dns_servers' => $dns_servers,
    }),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Configure default gateway
  file { '/etc/network/interfaces.d/gateway':
    ensure  => file,
    content => "up route add default gw ${gateway}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      File['/etc/network/interfaces.d/${interface}'],
      File['/etc/resolv.conf'],
    ],
  }
}