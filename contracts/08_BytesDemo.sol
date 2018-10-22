pragma solidity ^0.4.24;

// 固定长度 bytesN、动态长度 bytes

contract BytesDemo {
    // 固定长度字节 
    bytes1 public oneByte = 0x01;       // 1 字节
    bytes2 public twoBytes = 0x0102;    // 2 字节
    bytes4 public fourBytes = 0x01020304; // 4 字节
    bytes8 public eightBytes = 0x0102030405060708; // 8 字节
    bytes32 public thirtyTwoBytes = 0x0102030405060708091011121314151617181920212223242526272829303132; // 32 字节

    // 字符串转 bytes32
    bytes32 public hashFromString = "hello";  // bytes32 自动填充

    // 动态长度字节 
    bytes public dynamicBytes = "test";

    // 获取字节长度 
    function getDynamicLength() public  returns (uint) {
        return dynamicBytes.length;
    }

    function getHashLength() public  returns (uint) {
        return bytes(hashFromString).length;
    }

    // 按索引访问字节 
    function getFirstByte() public  returns (bytes1) {
        return dynamicBytes[0];  // 't' 的 ASCII 码是 0x74
    }

    function getSecondByte() public  returns (bytes1) {
        return dynamicBytes[1];  // 'e' 是 0x65
    }

    // 修改字节 
    function setFirstByte(bytes1 b) public {
        dynamicBytes[0] = b;
    }

    // 字节运算 
    function demoBytesOps() public  returns (bytes32 result) {
        bytes32 a = 0x0102;
        bytes32 b = 0x0103;
        
        // 字节数组合并
        result = bytes32(uint256(a) * 256 + uint256(b));
    }

    // bytes vs string 
    // bytes 可以按索引访问每个字节
    // string 不支持直接索引访问
    // 怎么使用？：需要按字节操作时用 bytes，否则用 string

    // 获取字节数组的哈希
    function getBytesHash() public  returns (bytes32) {
        return keccak256(dynamicBytes);
    }

    // 追加字节
    function appendByte(bytes1 b) public {
        dynamicBytes.push(b);
    }
}
