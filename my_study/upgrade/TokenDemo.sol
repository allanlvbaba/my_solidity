// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

// 父合约
contract Ownable {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    function test() public pure virtual returns (uint256){
            return 1;
    }

    // 获取当前合约地址
    // 0x2855F9fdC4aDb2825a7fb03bE5d3eC3c8fEcE934  执行结果
    // 0x2855F9fdC4aDb2825a7fb03bE5d3eC3c8fEcE934  当前子合约地址 
    function getAddress() public view returns (address) {
        return address(this);
    }
}

// 子合约
contract MyContract is Ownable {
    function changeOwner(address newOwner) public onlyOwner {
        owner = newOwner;
    }

    //重写父类方法
    function test() public pure override returns (uint256){
        return 2;
    }
}