// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

contract ABI{
    //1.編碼
    // 0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000005616c6c616e000000000000000000000000000000000000000000000000000000
    // 0x616c6c616e0000000000000000000000000000000000000000000000000000000000000012
    function encode(string memory text,uint256 number) public pure returns(bytes memory,bytes memory){
        return (
            abi.encode(text,number),
            abi.encodePacked(text,number)
        );
    }

    //2.解碼
    function decode(bytes memory encodedata) public pure returns(string memory text,uint256 number){
        return abi.decode(encodedata,(string,uint256));
    }

    //3.获取当前函数的签名
    function getSign() public pure returns(bytes4){
        return msg.sig;
    }

    //计算函数选择器
    function getSelector(string memory func) public pure returns(bytes4){
        return bytes4(keccak256(bytes(func)));
    }

    // 函数转换
   // 0xa9059cbb000000000000000000000000f27374c91bf602603ac5c9dacc19be431e3501cb0000000000000000000000000000000000000000000000000000000000000064
    // function transfer(address addr, uint256 amount) public pure returns (bytes memory){
    //     return msg.data;
    // } 

    //5. 调用函数生成msg.data 
    // 0xa84b6098000000000000000000000000f27374c91bf602603ac5c9dacc19be431e3501cb0000000000000000000000000000000000000000000000000000000000000064
    function encodeFuncationCall() public pure returns(bytes memory){
        return abi.encodeWithSignature("transfer(addr,amount)",0xF27374C91BF602603AC5C9DaCC19BE431E3501cb,100);
    }

    //6.哈希运算
    function hashFunction(string memory input) public pure returns(bytes32,bytes32,bytes32){
        bytes memory data = abi.encodePacked(input);
        return (
            keccak256(data),
            sha256(data),
            ripemd160(data)
        );
    }

    //7.数学运算
    function mathFunc(uint256 x,uint256 y, uint256 k) public pure returns(uint256,uint256){
        return (
            addmod(x, y, k),
            mulmod(x, y, k)
        );
    }

    //8.椭圆曲线恢复公钥
    function recoverPubKey(bytes32 hash,uint8 v,bytes32 r,bytes32 s) public pure returns(address){
        bytes32 prefix = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32"));
        bytes32 prefixedHash = keccak256(abi.encodePacked(prefix,hash));
        return ecrecover(prefixedHash,v,r,s);
    }

    //9.应用场景
    //9.1 随机数生成
    function getRandomNumber() public view returns (uint) {
        return uint(keccak256(abi.encodePacked(block.timestamp, msg.sender))) % 100;
    }

    //9.2 支付合約
    function getBalance() public view returns (uint) {
        return address(this).balance;
    }

    //9.3  安全身份验证（避免 tx.origin）
    address public owner;
    constructor() { owner = msg.sender; }
    function isOwner() public view returns (bool) {
        return msg.sender == owner;
    }
}
