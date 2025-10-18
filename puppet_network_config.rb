# Puppet class for network configuration
class puppet_network_config {
  # Define network interfaces configuration
  define network_interface(
    String $ip_address,
    String $netmask = '255.255.255.0',
    String $gateway = undef,
    String $interface_name,
    Boolean $enable = true
  ) {
    # Create network interface configuration file
    file { "/etc/network/interfaces.d/${interface_name}":
      ensure  => $enable ? { true => file, false => absent },
      content => template('puppet_network_config/interface.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      require => Package['puppet'],
    }
    
    # Template content for the interface
    file { "/etc/network/templates/${interface_name}.erb":
      ensure  => file,
      content => inline_template("
        auto <%= @interface_name %>
        iface <%= @interface_name %> inet static
        address <%= @ip_address %>
        netmask <%= @netmask %>
        <% if @gateway -%>
        gateway <%= @gateway %>
        <% end -%>
      "),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Define DNS configuration
  define dns_config(
    Array[String] $dns_servers,
    String $domain = 'localdomain'
  ) {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => template('puppet_network_config/resolv.erb'),
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
  }

  # Define hostname configuration
  define hostname_config(
    String $hostname,
    String $domain = 'localdomain'
  ) {
    file { '/etc/hostname':
      ensure  => file,
      content => "${hostname}\n",
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
    }
    
    # Update hosts file
    host { $hostname:
      ip => $facts['networking']['ip'],
    }
  }

  # Example usage of the defined types
  network_interface { 'eth0-config':
    ip_address    => '192.168.1.100',
    netmask       => '255.255.255.0',
    gateway       => '192.168.1.1',
    interface_name => 'eth0',
  }

  dns_config { 'dns-servers':
    dns_servers => ['8.8.8.8', '8.8.4.4'],
    domain      => 'example.com',
  }

  hostname_config { 'server-hostname':
    hostname => 'puppet-client',
    domain   => 'example.com',
  }
}