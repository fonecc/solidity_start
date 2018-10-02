pragma solidity ^0.4.24;

// 函数定义、参数、返回值、可见性、构造函数

contract Functions {



    // 无参数、无返回值
    function doNothing() public  {
        // 无参数、无返回值
    }

    // 带参数和返回值
    function add(uint a, uint b) public  returns (uint) {
        return a + b;
    }

    function multiply(uint a, uint b) public  returns (uint) {
        return a * b;
    }

    // 多哥返回值 
    function divMod(uint a, uint b) public  returns (uint quotient, uint remainder) {
        quotient = a / b;
        remainder = a % b;
    }

    // 调用多返回值函数，然后直接返回多个uint 的返回值
    function testDivMod() public  returns (uint, uint) {
        return divMod(10, 3);  // 返回 (3, 1)
    }

    //可见性修饰符
	//私有变量
    uint private privateData = 100;
	//内部变量
    uint internal internalData = 200;

    // public 代表任何人/合约可调用
    function publicFunc() public  returns (uint) {
        return publicFunc() + privateFunc() + internalFunc();
    }

    // private：仅本合约内部调用
    function privateFunc() private  returns (uint) {
        return privateData * 2;
    }

    // internal：本合约及继承合约可调用
    function internalFunc() internal  returns (uint) {
        return internalData + 10;
    }

    // external：仅外部调用（不能内部调用） this.contract.func() 除外
    function externalFunc() external  returns (uint) {
        return privateData - 1;
    }

    

    // 构造函数

    // 构造函数与合约名字同名
    function Functions() public {
        owner = msg.sender;
        creationTime = now;
    }
}
