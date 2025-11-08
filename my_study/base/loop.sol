pragma solidity ^0.8.0;

contract forLoopExample{
    function basicFor() public pure returns(uint) {
        uint sum = 0;
        for(uint i = 0; i < 10; i++) {
            sum += i;
        }
        return sum;
    }

    function basicWhile() public pure returns(uint) {
        uint sum = 0;
        for(uint i = 0; i < 10; i++) {
            sum += i;
        }
        return sum;
    }

    function basicDoWhile() public pure returns(uint) {
        uint sum = 0;
        uint i = 0;
        
        do {
            sum += i;
            i++;
        } while(i < 10);
        
        return sum;
    }

    function findFirstEven(uint[] memory numbers) public pure returns(uint) {
        for(uint i = 0; i < numbers.length; i++) {
            if(numbers[i] % 2 == 0) {
                return numbers[i];
            }
        }
        return 0;
    }

    function sumOddNumbers(uint[] memory numbers) public pure returns(uint) {
        uint sum = 0;
        
        for(uint i = 0; i < numbers.length; i++) {
            if(numbers[i] % 2 == 0) {
                continue;
            }
            sum += numbers[i];
        }
        
        return sum;
    }
}