// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventDemo {
    // 定义事件
    event ValueChanged(address indexed author, uint256 oldValue, uint256 newValue, string reason);
    event UserRegistered(address indexed user, string name, uint256 timestamp);
    event LogMessage(string message, uint256 indexed value);
    
    // 状态变量
    uint256 public value;
    mapping(address => string) public userNames;
    
    // 构造函数
    constructor(uint256 initialValue) {
        value = initialValue;
        emit ValueChanged(msg.sender, 0, initialValue, "Initial value set");
    }
    
    // 修改值的函数，触发ValueChanged事件
    function setValue(uint256 _newValue, string memory _reason) public {
        uint256 oldValue = value;
        value = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue, _reason);
    }
    
    // 注册用户的函数，触发UserRegistered事件
    function registerUser(string memory _name) public {
        userNames[msg.sender] = _name;
        
        // 触发UserRegistered事件
        emit UserRegistered(msg.sender, _name, block.timestamp);
    }
    
    // 记录消息的函数，触发LogMessage事件
    function logSomething(string memory _message, uint256 _value) public {
        // 触发LogMessage事件
        emit LogMessage(_message, _value);
    }
    
    // 获取当前值
    function getValue() public view returns (uint256) {
        return value;
    }
    
    // 获取用户名称
    function getUserName(address _user) public view returns (string memory) {
        return userNames[_user];
    }
}