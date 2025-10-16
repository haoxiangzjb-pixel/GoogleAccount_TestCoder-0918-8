# This Puppet manifest installs the Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    require => Package['apache2'],
  }

  # Basic configuration file for Apache
  file { '/etc/apache2/sites-available/000-default.conf':
    ensure  => file,
    content => '<VirtualHost *:80>
    ServerAdmin webmaster@localhost
    DocumentRoot /var/www/html
    ErrorLog ${APACHE_LOG_DIR}/error.log
    CustomLog ${APACHE_LOG_DIR}/access.log combined
</VirtualHost>',
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Apply the class
include apache_install