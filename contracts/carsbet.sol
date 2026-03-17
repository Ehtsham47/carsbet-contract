// SPDX-License-Identifier: MIT
pragma solidity 0.8.19;

contract carsbet {
    address public owner;
    string private message;

    event MessageUpdated(string oldMessage, string newMessage);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
        message = "carsbet";
    }

    function getMessage() external view returns (string memory) {
        return message;
    }

    function setMessage(string calldata newMessage) external onlyOwner {
        emit MessageUpdated(message, newMessage);
        message = newMessage;
    }
}
