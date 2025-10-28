class Puppet {
  # Network configuration class
  
  # Define network interface parameters
  $interface = 'eth0'
  $ip_address = '192.168.1.10'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet/network_interface.erb'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    require => Package['puppet-agent'],
    notify  => Exec['restart-networking'],
  }
  
  # Set up DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet/resolv_conf.epp'),
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
  
  # Execute network restart after changes
  exec { 'restart-networking':
    command     => '/sbin/ifdown ${interface} && /sbin/ifup ${interface}',
    refreshonly => true,
  }
  
  # Install required packages
  package { 'net-tools':
    ensure => installed,
  }
  
  # Manage hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${hostname}\n",
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
  }
}