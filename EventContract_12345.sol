// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录账户余额变更
    event BalanceChanged(
        address indexed account,
        uint256 oldBalance,
        uint256 newBalance,
        string reason
    );
    
    // 定义一个事件，用于记录转账操作
    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );
    
    // 合约状态变量
    mapping(address => uint256) public balances;
    
    // 合约构造函数
    constructor() {
        balances[msg.sender] = 1000;
        // 在部署时触发余额变更事件
        emit BalanceChanged(msg.sender, 0, 1000, "Initial deposit");
    }
    
    // 存款函数
    function deposit(uint256 amount) public payable {
        uint256 oldBalance = balances[msg.sender];
        balances[msg.sender] += amount;
        uint256 newBalance = balances[msg.sender];
        
        // 触发余额变更事件
        emit BalanceChanged(msg.sender, oldBalance, newBalance, "Deposit");
    }
    
    // 转账函数
    function transfer(address to, uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        uint256 senderOldBalance = balances[msg.sender];
        uint256 recipientOldBalance = balances[to];
        
        balances[msg.sender] -= amount;
        balances[to] += amount;
        
        // 触发转账事件
        emit Transfer(msg.sender, to, amount);
        
        // 触发发送方余额变更事件
        emit BalanceChanged(msg.sender, senderOldBalance, balances[msg.sender], "Transfer out");
        
        // 触发接收方余额变更事件
        emit BalanceChanged(to, recipientOldBalance, balances[to], "Transfer in");
    }
    
    // 查询余额函数
    function getBalance(address account) public view returns (uint256) {
        return balances[account];
    }
}