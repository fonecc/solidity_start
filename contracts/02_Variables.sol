pragma solidity ^0.4.24;

// 学习：状态变量、局部变量、整数类型

contract Variables {
    //  状态变量 
    // 存储在区块链上，持久化，比较耗Gas

    // 无符号整数（默认 uint256）
    uint public count = 0;
    uint256 public bigNumber = 100;

    // 带位宽的整数
    uint8 public small = 255;     // 0 ~ 2^8-1
    uint16 public medium = 65535; // 0 ~ 2^16-1

    // 有符号整数
    int public temperature = -10;
    int8 public smallInt = -128;  // -2^7 ~ 2^7-1

    // 布尔
    bool public isActive = true;

    // 地址
    address public owner;

    // 构造函数（与合约同名）
    function Variables() public {
        owner = msg.sender;
    }

    //  局部变量 
    // 仅在函数执行时存在，之后就不存在了

    // 整数运算示例
    function mathDemo() public  returns (uint) {
        uint a = 10;
        uint b = 3;

        uint c = a + b;    // 加法：13
        uint d = a - b;    // 减法：7
        uint e = a * b;    // 乘法：30
        uint f = a / b;    // 除法：3（整数除法，向下取整）
        uint g = a % b;    // 取余：1

        return c;  // 返回 13
    }

    // 比较运算
    function compareDemo() public  returns (bool) {
        uint a = 10;
        uint b = 20;

        bool gt = a > b;    // false
        bool lt = a < b;    // true
        bool eq = a == b;   // false
        bool ne = a != b;   // true

        return gt;
    }

    // 修改状态变量，消耗Gas
    function increment() public {
        count++;
    }
	// 修改状态变量，消耗Gas
    function decrement() public {
        count--;
    }
	// 修改状态变量，消耗Gas
    function setCount(uint newCount) public {
        count = newCount;
    }
	//读取状态变量，不消耗Gas
	
}
