// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    event NewUserRegistered(address indexed user, string name);

    // 存储变量
    mapping(address => uint256) public balances;
    mapping(address => string) public userNames;

    // 触发事件的函数
    function sendTokens(address _to, uint256 _amount) public {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        balances[_to] += _amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _amount);
    }

    function logSomething(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }

    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        
        // 触发NewUserRegistered事件
        emit NewUserRegistered(msg.sender, _name);
    }

    // 用于设置初始余额的函数（仅用于测试）
    function setBalance(uint256 _amount) public {
        balances[msg.sender] = _amount;
    }
}