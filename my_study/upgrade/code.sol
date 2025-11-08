// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract handleError {
    // 简单错误（不带参数）
    error Unauthorized();

    // 带参数的错误
    error InsufficientBalance(uint256 available, uint256 required);

    // 复杂参数的错误
    error TransferFailed(address from, address to, uint256 amount, string reason);


    function requireError(bool condition) external  pure returns(uint256){
        require(condition, "input is not 'true'");
        return 1;
    }

    // assert error
    function assertError(bool condition) public pure returns(uint256){
        assert(condition);
        return 2;
    }

    //revert error
    function revertError(bool condition) public view returns(uint256){
        if(!condition){
        //    revert Unauthorized();
        //    revert InsufficientBalance(100, 200);
            revert TransferFailed(address(this), msg.sender, 100, "20");
        }
        return 3;
    }

}

contract catchTryContract{
    handleError public he;

    constructor(){
        he = new handleError();
    }

        // try catch
    function tryCatch(bool condition) public view returns (string memory){
        try he.revertError(condition) returns (uint256 result) {
            // 调用成功时执行的代码
            // 可以使用返回值 result
            return "success";
        } catch Error(string memory reason) {
            // 当 revert(reasonString) 或 require(false, reasonString) 被调用时
            // 可以访问 reason  
            return string.concat("reason:::",reason);
        } catch Panic(uint errorCode) {
            // 当发生 panic 错误时（如除以零、数组越界等）
            // errorCode 表示错误类型
            return "panic";
        } catch (bytes memory lowLevelData) {
            // 当错误不符合上述任何类型时
            // 包含低级错误数据
            return string.concat("lowLevelData:::", string(lowLevelData));
        }
    }
}


contract Owner {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // 自定义修饰符，仅允许合约所有者调用
    modifier onlyOwner {
        require(msg.sender == owner, "you are not the owner");
        _;
    }

    function changeOwner(address newOwner) public onlyOwner {
        owner = newOwner;
    }
}


// // 综合示例
// contract Bank {
//     mapping(address => uint256) public balances;

//     // 自定义修饰符，检查余额是否足够
//     modifier hasSufficientBalance(uint256 amount) {
//         require(balances[msg.sender] >= amount, "not enough amount");
//         _;
//     }

//     // 存款函数
//     function deposit() public payable {
//         require(msg.value > 0, "deposit amount must greater than zero");
//         balances[msg.sender] += msg.value;
//     }

//     // 取款函数
//     function withdraw(uint256 amount) public hasSufficientBalance(amount) {
//         balances[msg.sender] -= amount;
//         payable(msg.sender).transfer(amount);
//         assert(balances[msg.sender] >= 0); // 确保余额不为负
//     }
// }


