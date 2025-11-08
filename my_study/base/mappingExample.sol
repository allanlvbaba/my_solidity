// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MappingExample {
    // 函数外声明
    mapping(address account => uint amount ) public myMapping;

    function setMapping(address _key, uint _value) public {

        myMapping[_key] = _value;
    }

} 