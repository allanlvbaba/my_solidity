// SPDX-License-Identifier: MIT
pragma solidity ^0.8;

//1.地址使用
contract AddressExample{
    // 1.基本用法
    // 声明一个地址变量
    address public myAddress;

    // 获取当前调用者的地址
    address public caller = msg.sender;

    // 地址类型之间的比较
    function compareAddress(address addr1, address addr2) public pure returns (bool) {
        return addr1 == addr2;
    }

    // 地址类型的转换
    function toBytes(address addr) public pure returns (bytes memory) {
        return abi.encodePacked(addr);
    }
        
    //2. 成员变量和方法
    // 获取地址的余额
    function getBalance(address addr) public view returns (uint256) {
        return addr.balance;
    }

    // 向地址转账
    function sendEther(address payable recipient) public payable {
        recipient.transfer(msg.value);
    }

    // 调用地址的代码（低级别调用）
    function callContract(address addr, bytes memory data) public returns (bool, bytes memory) {
        (bool success, bytes memory result) = addr.call(data);
        return (success, result);
    }
}

//2.接口定义
// 定义一个简单的接口
interface IERC20 {
    function transfer(address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

// 使用接口
contract MyContract is IERC20{
    function transfer(address to, uint256 amount) external returns (bool){
        return false;
    }

    function balanceOf(address account) external view  returns (uint256){
        return 1;
    }
}


// 3.综合案例
// 定义一个简单的银行接口
interface IBank {
    function deposit() external payable;
    function withdraw(uint256 amount) external;
    function getBalance() external view returns (uint256);
}

// 实现银行接口的合约
contract Bank is IBank {
    mapping(address => uint256) public balances;

    function deposit() external payable override {
        require(msg.value > 0, "the deposit amount must be greater than 0");
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 amount) external override {
        require(balances[msg.sender] >= amount, "no enough balace");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }

    function getBalance() external view override returns (uint256) {
        return balances[msg.sender];
    }
}

// 使用银行接口的合约
contract BankUser {
    function depositToBank(address bankAddress) external payable {
        IBank bank = IBank(bankAddress);
        bank.deposit{value: msg.value}();
    }

    function withdrawFromBank(address bankAddress, uint256 amount) external {
        IBank bank = IBank(bankAddress);
        bank.withdraw(amount);
    }

    // receive
    receive() external payable {}

    // fallback
    fallback() external payable {}


    function getBankBalance(address bankAddress) external view returns (uint256) {
        IBank bank = IBank(bankAddress);
        return bank.getBalance();
    }
}