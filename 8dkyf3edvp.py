import random
import string
import subprocess
import os


class Puppet:
    """
    A class for network configuration management.
    """
    
    def __init__(self):
        self.interfaces = {}
        self.configured = False
    
    def setup_interface(self, interface_name, ip_address, netmask="255.255.255.0", gateway=None):
        """
        Configure a network interface with the given IP and netmask.
        
        Args:
            interface_name (str): Name of the network interface (e.g., eth0, wlan0)
            ip_address (str): IP address to assign to the interface
            netmask (str): Subnet mask (default: 255.255.255.0)
            gateway (str, optional): Default gateway
        """
        try:
            # Assign IP address to the interface
            cmd = f"ip addr add {ip_address}/{self.netmask_to_cidr(netmask)} dev {interface_name}"
            subprocess.run(cmd, shell=True, check=True)
            
            # Bring the interface up
            cmd = f"ip link set {interface_name} up"
            subprocess.run(cmd, shell=True, check=True)
            
            # Set gateway if provided
            if gateway:
                cmd = f"ip route add default via {gateway} dev {interface_name}"
                subprocess.run(cmd, shell=True, check=True)
            
            self.interfaces[interface_name] = {
                'ip': ip_address,
                'netmask': netmask,
                'gateway': gateway
            }
            
            print(f"Interface {interface_name} configured successfully with IP {ip_address}")
            self.configured = True
            
        except subprocess.CalledProcessError as e:
            print(f"Error configuring interface {interface_name}: {e}")
    
    def remove_interface_config(self, interface_name):
        """
        Remove configuration for a network interface.
        
        Args:
            interface_name (str): Name of the network interface
        """
        if interface_name in self.interfaces:
            try:
                # Remove IP address
                ip_info = self.interfaces[interface_name]
                cmd = f"ip addr del {ip_info['ip']}/{self.netmask_to_cidr(ip_info['netmask'])} dev {interface_name}"
                subprocess.run(cmd, shell=True, check=True)
                
                # Bring the interface down
                cmd = f"ip link set {interface_name} down"
                subprocess.run(cmd, shell=True, check=True)
                
                del self.interfaces[interface_name]
                print(f"Configuration removed for interface {interface_name}")
                
            except subprocess.CalledProcessError as e:
                print(f"Error removing configuration for interface {interface_name}: {e}")
    
    def netmask_to_cidr(self, netmask):
        """
        Convert a netmask to CIDR notation.
        
        Args:
            netmask (str): Netmask in dotted decimal notation (e.g., 255.255.255.0)
            
        Returns:
            int: CIDR notation (e.g., 24)
        """
        return sum(bin(int(x)).count('1') for x in netmask.split('.'))
    
    def get_interface_status(self, interface_name):
        """
        Get the status of a network interface.
        
        Args:
            interface_name (str): Name of the network interface
            
        Returns:
            str: Status of the interface
        """
        try:
            cmd = f"ip link show {interface_name}"
            result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
            if result.returncode == 0:
                return result.stdout
            else:
                return f"Interface {interface_name} not found"
        except Exception as e:
            return f"Error getting interface status: {e}"
    
    def save_config(self, config_file_path=None):
        """
        Save the current network configuration to a file.
        
        Args:
            config_file_path (str, optional): Path to save the configuration file.
                                            If not provided, a random filename will be generated.
        
        Returns:
            str: Path of the saved configuration file
        """
        if not self.configured:
            print("No configuration to save")
            return None
        
        if not config_file_path:
            # Generate a random filename
            random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
            config_file_path = f"/workspace/network_config_{random_name}.txt"
        
        try:
            with open(config_file_path, 'w') as f:
                f.write("# Network Configuration\n")
                f.write(f"Timestamp: {self.get_timestamp()}\n\n")
                
                for interface, config in self.interfaces.items():
                    f.write(f"[Interface: {interface}]\n")
                    f.write(f"IP Address: {config['ip']}\n")
                    f.write(f"Netmask: {config['netmask']}\n")
                    if config['gateway']:
                        f.write(f"Gateway: {config['gateway']}\n")
                    f.write("\n")
            
            print(f"Configuration saved to {config_file_path}")
            return config_file_path
            
        except Exception as e:
            print(f"Error saving configuration: {e}")
            return None
    
    def get_timestamp(self):
        """
        Get current timestamp as a string.
        
        Returns:
            str: Current timestamp
        """
        import datetime
        return datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")


# Example usage:
if __name__ == "__main__":
    # Create an instance of Puppet
    puppet = Puppet()
    
    # Example: Configure an interface (note: this requires root privileges in real usage)
    # puppet.setup_interface("eth0", "192.168.1.100", "255.255.255.0", "192.168.1.1")
    
    # Save configuration to a file with a random name
    config_path = puppet.save_config()
    print(f"Config file created at: {config_path}")