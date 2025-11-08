// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

// 合约向外转账的三种方式
// 方式1: 合约转给外部账户   
contract Bank{
    // 合约选择器方式:
    event Calllog(bytes input, bytes output);


    // byallan: 需要新增receive and fallback
    event Received(address sender, uint amount);
    event FallbackCalled(address sender, uint amount, bytes data);
    event Withdrawn(address to, uint amount);

    receive() external payable {
        emit Received(msg.sender, msg.value);
    }

    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value, msg.data);
    }

    //withdrawWithTransfer
    function withdrawWithTransfer() external {
        payable(msg.sender).transfer(1 ether);
    }

    //withdrawWithSend
     function withdrawWithSend() external {
        bool success = payable(msg.sender).send(1 ether);
        require(success, "Send failed.");
    }

    //withdrawWithCall
    function withdrawWithCall(bytes memory input) external {
        (bool success, bytes memory data) = payable(msg.sender).call{value: 1 ether}(input);
        require(success, "Call failed.");
        emit Calllog(input, data);
    }
}

// 方式2: 合约转给合约
contract Banker{
    Bank bank;

    constructor(address payable _bank){
        bank  = Bank(_bank);
    }

    // byallan: 必须添加该函数, 否测无法交易
    receive() external payable { }

    //withdrawWithTransfer
    function withdrawWithTransfer() external {
        bank.withdrawWithTransfer();
    }

    //withdrawWithSend
     function withdrawWithSend() external {
        bank.withdrawWithSend();
    }

    //withdrawWithCall
    function withdrawWithCall(bytes memory input) external {
        // bank.withdrawWithCall();
        bank.withdrawWithCall(abi.encodePacked(input));

    }

    //函数选择器
    // 返回结果: 0x0000000000000000000000004b20993bc481177ec7e8f571cecae8a9e22c02db
    // byallan: 结果与返回保持一致,   说明call调用的是  函数选择器  testpay()
    function testpay() external payable returns (address) {
        return 0x4B20993Bc481177ec7E8f571ceCaE8A9e22C02db;
    }

}
 