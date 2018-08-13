pragma solidity ^0.4.24;

contract HelloWorld {
    // 状态变量：存储在区块链上
    string public greeting = "Hello, World!";

    // 获取问候语
    // - returns(string)：返回字符串
    function getGreeting() public view returns (string) {
        return greeting;
    }
}
