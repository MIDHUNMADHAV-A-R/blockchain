// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SimpleBank {
    mapping(address => uint256) private balances;

    // Deposit Ether into the bank
    function deposit() public payable {
        require(msg.value > 0, "Deposit must be greater than 0");
        balances[msg.sender] += msg.value;
    }

    // Withdraw Ether from the bank
    function withdraw(uint256 _amount) public {
        require(_amount <= balances[msg.sender], "Insufficient balance");
        balances[msg.sender] -= _amount;
        payable(msg.sender).transfer(_amount);
    }

    // Check your balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}

