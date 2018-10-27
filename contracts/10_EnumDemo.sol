pragma solidity ^0.4.24;

// 定义枚举、使用枚举、枚举与整数转换

contract EnumDemo {
    // 定义枚举 
    // 枚举用于定义有限选项的自定义类型

    enum Status {
        Pending,    // 0
        Active,      // 1
        Paused,     // 2
        Closed,     // 3
        Cancelled   // 4
    }

    enum Color {
        Red,    // 0
        Green,  // 1
        Blue    // 2
    }

    enum Size {
        Small,  // 0
        Medium, // 1
        Large   // 2
    }

    //  使用枚举 
    Status public currentStatus = Status.Pending;
    Color public favoriteColor = Color.Green;
    Size public itemSize = Size.Medium;

    //  获取枚举值 返回的是枚举类型
    function getStatus() public returns (Status) {
        return currentStatus;
    }

    function getColor() public returns (Color) {
        return favoriteColor;
    }

    //  设置枚举值 
    function activate() public {
        currentStatus = Status.Active;
    }

    function pause() public {
        currentStatus = Status.Paused;
    }

    function close() public {
        currentStatus = Status.Closed;
    }

    function cancel() public {
        currentStatus = Status.Cancelled;
    }

    //  枚举转换为整数 ，返回下标
    function getStatusCode() public returns (uint) {
        return uint(currentStatus);
    }

    function getColorCode() public returns (uint) {
        return uint(favoriteColor);
    }

    //  整数转换为枚举 ，下标范围内可以转？
    function setStatus(uint code) public {
        require(code <= uint(Status.Cancelled), "Invalid status code");
        currentStatus = Status(code);
    }

    function setColor(uint code) public {
        require(code <= uint(Color.Blue), "Invalid color code");
        favoriteColor = Color(code);
    }

    //  判断枚举值 
    function isActive() public returns (bool) {
        return currentStatus == Status.Active;
    }

    function isPending() public returns (bool) {
        return currentStatus == Status.Pending;
    }

    function isClosed() public returns (bool) {
        return uint(currentStatus) >= uint(Status.Closed);
    }

    //  实用示例，案例举例

    // 获取状态描述，判断后返回string描述
    function getStatusText() public returns (string) {
        if (currentStatus == Status.Pending) return "Pending";
        if (currentStatus == Status.Active) return "Active";
        if (currentStatus == Status.Paused) return "Paused";
        if (currentStatus == Status.Closed) return "Closed";
        return "Cancelled";
    }

    // 获取颜色描述,判断枚举后，返回string描述
    function getColorText() public returns (string) {
        if (favoriteColor == Color.Red) return "Red";
        if (favoriteColor == Color.Green) return "Green";
        return "Blue";
    }
}
