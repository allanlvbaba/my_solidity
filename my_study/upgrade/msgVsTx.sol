// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

contract Caller {
    function testMsg() public view returns(address) {
        return msg.sender;
  }

    function testTx() public view returns(address) {
       return msg.sender;
    }
}


contract Callee {

    // 0x9a2E12340354d2532b4247da3704D2A5d73Bd189
    // 0x9a2E12340354d2532b4247da3704D2A5d73Bd189
    Caller caller;
    constructor() {
        caller = new Caller();
    }

    function testMsg() public view returns(address) {
        return caller.testMsg();
  }

    function testTx() public view returns(address) {
       return caller.testTx();
    }
}