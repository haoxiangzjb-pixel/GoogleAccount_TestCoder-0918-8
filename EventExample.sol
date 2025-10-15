// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录用户存入资金
    event Deposit(address indexed user, uint256 amount, uint256 timestamp);
    
    // 定义另一个事件，用于记录用户提取资金
    event Withdrawal(address indexed user, uint256 amount, uint256 timestamp);
    
    // 定义一个带多个参数的事件
    event Transfer(address indexed from, address indexed to, uint256 value, string message);
    
    // 合约余额
    uint256 public contractBalance;
    
    // 存款函数，触发Deposit事件
    function deposit() public payable {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        
        contractBalance += msg.value;
        
        // 触发Deposit事件
        emit Deposit(msg.sender, msg.value, block.timestamp);
    }
    
    // 提款函数，触发Withdrawal事件
    function withdraw(uint256 _amount) public {
        require(_amount > 0, "Withdrawal amount must be greater than 0");
        require(contractBalance >= _amount, "Insufficient balance");
        
        contractBalance -= _amount;
        
        // 触发Withdrawal事件
        emit Withdrawal(msg.sender, _amount, block.timestamp);
        
        // 将资金发送给调用者
        payable(msg.sender).transfer(_amount);
    }
    
    // 转账函数，触发Transfer事件
    function transferTo(address _to, uint256 _value, string memory _message) public {
        require(_to != address(0), "Invalid recipient address");
        require(contractBalance >= _value, "Insufficient balance");
        
        contractBalance -= _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value, _message);
    }
    
    // 获取合约余额
    function getBalance() public view returns (uint256) {
        return contractBalance;
    }
}