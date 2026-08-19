// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
contract ComplicatedBank {
    mapping(address => uint256) balances;
    address[] accounts;
    address public owner;
    uint256 rate = 3;
    constructor() {
        owner = msg.sender;
    }
    modifier onlyOwner() {
        require(msg.sender == owner, "You are not owner.");
        _;
    }

    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) public {
        require(
            balances[msg.sender] >= amount,
            "Insuffient money to withdraw!!!"
        );
        // balances[msg.sender] -= amount;
        balances[msg.sender] = balances[msg.sender] - amount;
        (bool success, ) = msg.sender.call{value: amount}("");
        require(success, "withdraw failed!!");
        }

    function getSystemBalance() public view onlyOwner returns (uint256) {
        return address(this).balance;
    }
    function calculateInterest(address _user) public view onlyOwner returns(uint) {
        uint interest = balances[_user] *rate/100;
        return interest;

    }
}
