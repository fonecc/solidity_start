pragma solidity ^0.4.24;

// constant 关键字、编译时确定、不占存储槽

contract Constants {
    //  常量 
    // constant 变量必须在声明时赋值
    // 值在编译时确定，不额外在链上开辟存储，不能修改
    // Gas 成本更低

    uint public constant MIN_VALUE = 1;
    uint public constant MAX_VALUE = 100;

    //  普通状态变量（对比） 
    uint public age = 28;  // 普通状态变量，占用存储槽

    //  常量使用示例 

    // 验证值是否在范围内
    function validate(uint value) public returns (bool) {
        return value >= MIN_VALUE && value <= MAX_VALUE;
    }

}
