# Puppet manifest to install Apache web server

class apache_setup {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    enable  => true,
    require => Package['apache2'],
  }

  # Basic configuration file for Apache
  file { '/etc/apache2/sites-available/default.conf':
    ensure  => file,
    content => "<VirtualHost *:80>\n  DocumentRoot /var/www/html\n  <Directory /var/www/html>\n    Require all granted\n  </Directory>\n</VirtualHost>\n",
    require => Package['apache2'],
    notify  => Service['apache2'],
  }

  # Enable the default site
  exec { 'enable_default_site':
    command     => '/usr/sbin/a2ensite default',
    onlyif      => '/bin/test -f /etc/apache2/sites-available/default.conf && /bin/ls /etc/apache2/sites-enabled/ | /usr/bin/grep -q "default.conf"',
    notify      => Service['apache2'],
    require     => File['/etc/apache2/sites-available/default.conf'],
    provider    => shell,
  }
}

# Apply the class
include apache_setup