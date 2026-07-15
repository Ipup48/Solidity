// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
contract HelloWorld{
    string public message;

    constructor(string memory initMessage){
        message = initMessage;

        
        //message = "wuttichai 123";
        //setMessage("wuttichai 0000");
    }

    function getMessage() public view returns (string memory){
        return message;
    }

    function setMessage(string memory newMessage) public {
        message = newMessage;
    }
}