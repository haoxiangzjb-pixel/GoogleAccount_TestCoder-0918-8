class Puppet:
    """
    Класс для настройки сети с помощью Puppet.
    """
    
    def __init__(self, hostname=None):
        """
        Инициализирует экземпляр Puppet.
        
        :param hostname: Имя хоста для настройки (опционально)
        """
        self.hostname = hostname
        self.network_config = {}
    
    def setup_interface(self, interface_name, ip_address, netmask, gateway=None):
        """
        Настраивает сетевой интерфейс.
        
        :param interface_name: Имя интерфейса (например, 'eth0')
        :param ip_address: IP-адрес для интерфейса
        :param netmask: Маска подсети
        :param gateway: Шлюз по умолчанию (опционально)
        """
        self.network_config[interface_name] = {
            'ip_address': ip_address,
            'netmask': netmask,
            'gateway': gateway
        }
        print(f"Настроен интерфейс {interface_name} с IP {ip_address}/{netmask}")
        if gateway:
            print(f"Шлюз по умолчанию: {gateway}")
    
    def setup_dns(self, dns_servers):
        """
        Настраивает DNS-серверы.
        
        :param dns_servers: Список DNS-серверов
        """
        self.network_config['dns_servers'] = dns_servers
        print(f"Настроены DNS-серверы: {', '.join(dns_servers)}")
    
    def setup_hostname(self, hostname):
        """
        Устанавливает имя хоста.
        
        :param hostname: Имя хоста
        """
        self.hostname = hostname
        print(f"Установлено имя хоста: {hostname}")
    
    def apply_config(self):
        """
        Применяет все настройки сети.
        """
        print("Применение конфигурации сети:")
        for interface, config in self.network_config.items():
            if interface != 'dns_servers':
                print(f"  Интерфейс {interface}:")
                print(f"    IP: {config['ip_address']}")
                print(f"    Маска: {config['netmask']}")
                if config['gateway']:
                    print(f"    Шлюз: {config['gateway']}")
        
        if 'dns_servers' in self.network_config:
            print(f"  DNS-серверы: {', '.join(self.network_config['dns_servers'])}")
        
        if self.hostname:
            print(f"  Имя хоста: {self.hostname}")
        
        print("Конфигурация сети применена успешно!")


# Пример использования класса
if __name__ == "__main__":
    # Создание экземпляра Puppet
    puppet = Puppet()
    
    # Настройка сетевого интерфейса
    puppet.setup_interface('eth0', '192.168.1.100', '255.255.255.0', '192.168.1.1')
    
    # Настройка DNS
    puppet.setup_dns(['8.8.8.8', '8.8.4.4'])
    
    # Установка имени хоста
    puppet.setup_hostname('myserver.local')
    
    # Применение конфигурации
    puppet.apply_config()