// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0 <0.9.0;
// pragma solidity ^0.8.12; // Ensure version supports string.concat()


contract Hello3Dot0{
//    //1. 基本类型
//     string public hello = "hello 3.0!";

//     int public account = -1 * 2 *255;
//     uint public a2 = 1 *2 **256 -1;

//     bool public  falg = false;
//     bool public flag2 = true;

//     address public addr = 0x71C7656EC7ab88b098defB751B7401B5f6d8976F;

//     bytes32 public b2 = hex"1000";

//     enum Status{
//         Active,
//         Inactive
//     }

//     //2.引用类型
//     int[] public arr;
//     string[] public arr2;
//     bool[] public arr3;

//     address[] public arr4;
//     bytes10[] public arr5;

//     string public str = "hello world"; 

//     struct Person{
//         uint8 age;
//         bool sex;
//         string name;
//     }

//     Person public zood = Person(18, false, "zood");

//     Person public persion = Person({age:18, sex:false, name: "zood"});

    // 3.函数
    string private hello = "hello";

    function sayHello(string memory name) public view returns (string memory) {
        // 函数体
        return string.concat(hello, name);
    }

    function sayHello2(string memory name) private  view returns (string memory) {
        return string.concat(hello, name);
    }

    function cancat(string memory base, string memory name) public pure returns (string memory) {
        return string.concat(base, name);
    }

    function setHello(string memory str) public {
        hello = str;
    }
} 