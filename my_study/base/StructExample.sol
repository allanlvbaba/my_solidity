// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract StructExample{
    struct Person{
        uint8 age;
        string name;
        // mapping (string => string) record;
        Hobbie[] hobbies;
    }

    struct Hobbie {
        string label;
        string values; //爱好程度
    }

    Person[] public persons;

    // 结构体配合map
    mapping(address => Person) public personMap;


    function addPerson(Person calldata p) public{
        persons.push(p);
    }

    function setPersonMap(Person calldata p, address addr) public {
        personMap[addr] = p;
    }
}