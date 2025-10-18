// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed author, uint oldValue, uint newValue);
    event Transfer(address indexed from, address indexed to, uint value);
    event LogMessage(string message, uint timestamp);
    
    uint public value;
    string public name;
    
    constructor(string memory _name) {
        name = _name;
        value = 0;
    }
    
    // 函数：设置值并触发事件
    function setValue(uint _newValue) public {
        uint oldValue = value;
        value = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue);
    }
    
    // 函数：转账并触发事件
    function transferValue(address _to, uint _amount) public {
        require(_amount <= value, "Insufficient balance");
        
        value -= _amount;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _amount);
    }
    
    // 函数：记录消息并触发事件
    function logMessage(string memory _message) public {
        // 触发LogMessage事件
        emit LogMessage(_message, block.timestamp);
    }
    
    // 函数：同时触发多个事件
    function multiEventAction(uint _newValue, address _recipient, string memory _logMsg) public {
        // 触发ValueChanged事件
        uint oldValue = value;
        value = _newValue;
        emit ValueChanged(msg.sender, oldValue, _newValue);
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _recipient, _newValue);
        
        // 触发LogMessage事件
        emit LogMessage(_logMsg, block.timestamp);
    }
}