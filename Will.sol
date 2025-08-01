// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;  
contract will{
    uint startTime; 
    uint tenYears; 
    uint lastVisited; 
    address owner; 
    address payable recipient; 
    constructor(address payable _recipient){
        startTime = block.timestamp;
        tenYears = 60;
        lastVisited = startTime;
        owner = msg.sender;
        recipient = payable(_recipient);
    }
    modifier onlyOwener() {
        require(msg.sender == owner);
        _;


    }
    modifier onlyRecipient() {
        require(msg.sender == recipient);
        _;
    }
    function visit() public onlyOwener{
        lastVisited = block.timestamp; 

    }
    function claim() external  onlyRecipient{
        require(block.timestamp >= startTime + tenYears);
        payable (recipient).transfer(address(this).balance);
    }
        
    
}