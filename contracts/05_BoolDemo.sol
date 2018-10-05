pragma solidity ^0.4.24;

// 布尔值、布尔运算、比较运算

contract BoolDemo {
    // 声明布尔变量
    bool public isActive = true;
    bool public isPaused = false;

    // 获取当前状态
    function getStatus() public returns (bool) {
        return isActive;
    }

    // 激活
    function activate() public {
        isActive = true;
    }

    // 暂停
    function pause() public {
        isActive = false;
    }

    // 切换状态
    function toggle() public {
        isActive = !isActive;
    }

    // 布尔运算
    function boolOperations() public returns (bool) {
        bool a = true;
        bool b = false;

        bool andResult = a && b;   // false（且）
        bool orResult = a || b;    // true（或）
        bool notResult = !a;       // false（非）

        // 组合运算
        bool combined = (a && !b) || true;  // true

        return combined;
    }

    // 比较运算 返回bool
    function compare(uint a, uint b) public returns (bool) {
        return a == b;
    }

    function compareGreater(uint a, uint b) public returns (bool) {
        return a > b;
    }

    function compareLess(uint a, uint b) public returns (bool) {
        return a < b;
    }

    // 示例
    // 验证用户是否满足条件,返回
    function validateUser(uint age, uint balance) public returns (bool) {
        bool isAdult = age >= 18;
        bool hasBalance = balance > 0;
        
        // 必须同时满足
        return isAdult && hasBalance;
    }

    // 权限检查
    address public authorizedUser = 0x1234567890123456789012345678901234567890;

    function isAuthorized(address user) public returns (bool) {
        return user == authorizedUser;
    }

    function restrictedAction() public returns (string) {
        require(isAuthorized(msg.sender), "Not authorized");
        return "Action executed";
    }
}
