pragma solidity ^0.4.24;

// 字符串类型 string
// 字符串声明、赋值、比较、拼接

contract StringDemo {
    //  字符串声明 Alice Bob
    string public name = "Alice";
    string public empty = "";
    string public greeting = "Hello";

    //  设置字符串 
    function setName(string newName) public {
        name = newName;
    }

    function setGreeting(string newGreeting) public {
        greeting = newGreeting;
    }

    //  获取字符串长度 
    function getNameLength() public  returns (uint) {
        return bytes(name).length;
    }

    function getGreetingLength() public  returns (uint) {
        return bytes(greeting).length;
    }

    //  字符串比较 
    // Solidity 不支持直接比较字符串是否相等，一般情况使用 keccak256 哈希比较
    function stringsEqual(string a, string b) public  returns (bool) {
        return keccak256(abi.encodePacked(a)) == keccak256(abi.encodePacked(b));
    }

    function isBob() public  returns (bool) {
        return stringsEqual(name, "Bob");
    }

    //  字符串拼接 
    // 两个字符串拼接
    function concat(string _a, string _b) public  returns (string) {
        bytes memory a = bytes(_a);
        bytes memory b = bytes(_b);
        bytes memory result = new bytes(a.length + b.length);
        
        for (uint i = 0; i < a.length; i++) {
            result[i] = a[i];
        }
        for (uint j = 0; j < b.length; j++) {
            result[a.length + j] = b[j];
        }
        
        return string(result);
    }

    // 使用拼接方法
    function greet() public  returns (string) {
        return concat(greeting, ", ");
    }

    function sayHello() public  returns (string) {
        return concat(concat(greeting, ", "), name);
    }

    //  实际应用 

    // 存储用户名
    function register(string memory userName) public {
        name = userName;
    }

    // 比如检查是否已注册
    function isRegistered() public  returns (bool) {
        return bytes(name).length > 0;
    }

    // 获取欢迎消息
    function getWelcomeMessage() public  returns (string) {
        if (bytes(name).length == 0) {
            return "Hello, Guest!";
        }
        return concat(concat(greeting, ", "), concat(name, "!"));
    }
}
