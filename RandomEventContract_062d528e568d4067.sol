// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;

    constructor(uint256 initialValue) {
        value = initialValue;
        // 触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
        emit LogMessage("Contract initialized", block.timestamp);
    }

    function updateValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        // 触发事件
        emit ValueChanged(msg.sender, oldValue, newValue);
        emit LogMessage("Value updated", block.timestamp);
    }

    function transfer(address to, uint256 amount) public {
        // 触发Transfer事件
        emit Transfer(msg.sender, to, amount);
        emit LogMessage("Transfer executed", block.timestamp);
    }
}