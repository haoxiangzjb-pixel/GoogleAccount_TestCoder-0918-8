// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录数值更改
    event ValueChanged(
        address indexed changer,
        uint256 oldValue,
        uint256 newValue,
        string message
    );
    
    // 定义另一个事件，用于记录账户余额变化
    event BalanceUpdated(
        address indexed account,
        uint256 newBalance,
        uint256 timestamp
    );
    
    uint256 public value;
    mapping(address => uint256) public balances;
    
    constructor() {
        value = 0;
    }
    
    // 函数用于设置新值并触发ValueChanged事件
    function setValue(uint256 _newValue, string memory _message) public {
        uint256 oldValue = value;
        value = _newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, _newValue, _message);
    }
    
    // 函数用于更新账户余额并触发BalanceUpdated事件
    function updateBalance(address _account, uint256 _amount) public {
        balances[_account] = _amount;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(_account, _amount, block.timestamp);
    }
    
    // 函数用于增加余额
    function addBalance(address _account, uint256 _amount) public {
        uint256 newBalance = balances[_account] + _amount;
        balances[_account] = newBalance;
        
        // 触发BalanceUpdated事件
        emit BalanceUpdated(_account, newBalance, block.timestamp);
    }
}