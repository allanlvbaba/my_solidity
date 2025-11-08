pragma solidity ^0.8.0;

contract ArrayContract {
    // uint256 public a = 10;

    // uint256[] public arr;

    // uint256[] public arr2 = [1,2,3];

    // uint256[] public arr3 = new uint256[](5);

    // //静态数组
    // uint256[3] public staticArr;

    // function readStaticArr() external view returns ( uint256[3] memory data, uint256 len) {
    //     data = staticArr;
    //     len = staticArr.length;
    // }

    // 特殊数组类型： bytes 和 string
    bytes public bs = "abc\x22\x22"; // 通过十六进制字符串初始化
    bytes public _data = new bytes(10); // 创建一个长度为 10 的字节数组

    string str0;
    string str1 = "TinyXiong\u718A"; // 使用Unicode编码值

    function readBytesByIndex(uint256 i) public view returns(bytes1){
        return bs[i];
    }

    function readBytesIndexByBytes1(bytes1 d) public view returns(int256){

        for ( uint256 i = 0; i < bs.length; i++ ) {
            if(bs[i] == d){
                return int256(i);
            }
        }

        return -1;
    }

    //切片, 支持calldata, 不支持memory
    function slice(bytes calldata data, uint256 start, uint256 end) public pure returns (bytes memory) {
        return data[start:end];
    }


}
