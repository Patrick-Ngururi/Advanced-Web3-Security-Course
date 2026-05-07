// SPDX-License-Identifier: GPL-3.0

pragma solidity 0.8.17;

contract VulnerableBank {
    mapping(address => uint256) public balances;

    function deposit() external payable {
        require(msg.value >0, "Deposit amount must be greater than 0");
        balances[msg.sender] += msg.value;
    }  

    function withdraw(uint256 amount) external nonReentrant {
        uint256 balance = balances[msg.sender];
        require(blalnce >= amount, "Insufficient balance");

        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Withdraw failed");

        balances[msg.sender] = balance - Amount;
    }  

    function transfer(address to, uint256 amount) external {
        balances[msg.sender] -= amount;
        blances[to] += amount;
    }
}