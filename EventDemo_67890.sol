// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract VotingEvent {
    // 定义投票事件
    event VoteCast(
        address indexed voter,
        uint256 indexed proposalId,
        uint256 voteWeight,
        string reason
    );
    
    // 定义选举结束事件
    event ElectionEnded(
        uint256 winningProposal,
        uint256 finalVoteCount
    );
    
    // 定义提案结构
    struct Proposal {
        uint256 id;
        string name;
        uint256 voteCount;
        bool active;
    }
    
    // 状态变量
    mapping(address => bool) public hasVoted;
    mapping(uint256 => Proposal) public proposals;
    uint256 public proposalCount;
    address public owner;
    
    // 构造函数
    constructor() {
        owner = msg.sender;
    }
    
    // 添加提案
    function addProposal(string memory name) public {
        require(msg.sender == owner, "Only owner can add proposals");
        proposals[proposalCount] = Proposal({
            id: proposalCount,
            name: name,
            voteCount: 0,
            active: true
        });
        proposalCount++;
    }
    
    // 投票函数
    function vote(uint256 proposalId, string memory reason) public {
        require(proposalId < proposalCount, "Invalid proposal ID");
        require(!hasVoted[msg.sender], "Already voted");
        require(proposals[proposalId].active, "Proposal is not active");
        
        // 记录投票
        hasVoted[msg.sender] = true;
        proposals[proposalId].voteCount += 1;
        
        // 触发投票事件
        emit VoteCast(msg.sender, proposalId, 1, reason);
    }
    
    // 结束选举
    function endElection(uint256 winningProposalId) public {
        require(msg.sender == owner, "Only owner can end election");
        require(winningProposalId < proposalCount, "Invalid proposal ID");
        
        // 触发选举结束事件
        emit ElectionEnded(winningProposalId, proposals[winningProposalId].voteCount);
        
        // 设置所有提案为非活跃状态
        for(uint256 i = 0; i < proposalCount; i++) {
            proposals[i].active = false;
        }
    }
}