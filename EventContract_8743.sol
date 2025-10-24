// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventContract {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event UserRegistered(address indexed user, string name);
    event TransferOccurred(address indexed from, address indexed to, uint256 amount);

    uint256 public value;
    mapping(address => string) public userNames;

    constructor() {
        value = 0;
    }

    // 触发ValueChanged事件的函数
    function setValue(uint256 newValue) public {
        uint256 oldValue = value;
        value = newValue;
        emit ValueChanged(msg.sender, oldValue, newValue);
    }

    // 触发UserRegistered事件的函数
    function registerUser(string memory name) public {
        userNames[msg.sender] = name;
        emit UserRegistered(msg.sender, name);
    }

    // 触发TransferOccurred事件的函数
    function transfer(uint256 amount, address to) public {
        emit TransferOccurred(msg.sender, to, amount);
    }
}