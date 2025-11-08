// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

// 暂未实际操作,需要小狐狸, 待操作

contract MyContract {
    event Received(address sender, uint amount);

    receive() external payable {
        emit Received(msg.sender, msg.value);
    }

    event FallbackCalled(address sender, uint amount, bytes data);

    fallback() external payable {
        emit FallbackCalled(msg.sender, msg.value, msg.data);
    }
}

