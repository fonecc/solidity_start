pragma solidity ^0.4.24;

//地址声明、余额查询、转账方法

contract AddressDemo {
    // 变量声明
    address public owner;                    // 普通地址
    address public nullAddress = 0x0;        // 零地址，黑洞，没人拥有私钥的
    address public anyAddress = address(1);  // 任意有效地址

    // 构造函数
    function AddressDemo() public {
        owner = msg.sender;
    }

    // 余额

    // 获取本合约余额
    function getContractBalance() public  returns (uint) {
        return address(this).balance;
    }

    // 获取任意地址余额
    function getBalance(address acc) public  returns (uint) {
        return acc.balance;
    }

    // 获取发送者余额
    function getSenderBalance() public  returns (uint) {
        return msg.sender.balance;
    }

    // 转账方法

    // 方法1：transfer（推荐，失败自动回滚）
    // 发送 ETH 给指定地址
    function transferTo(address recipient) public payable {
        require(msg.value > 0, "Must send ETH");
        recipient.transfer(msg.value);
    }

    // 方法2：send（需手动检查返回值）
    // 返回 bool 表示成功或失败
    function sendTo(address recipient) public payable returns (bool) {
        return recipient.send(msg.value);
    }

    // 地址比较

    function isOwner() public  returns (bool) {
        return msg.sender == owner;
    }

    function compareAddresses(address a, address b) public  returns (bool) {
        return a == b;
    }

    // 实际应用 案例距离
    // 存款到合约
    function deposit() public payable {
        // msg.value 是发送的 ETH 数量（wei）
        // 合约自动接收
    }

    // 提取所有余额，
    function withdrawAll() public {
        require(msg.sender == owner, "Only owner ");
        uint amount = address(this).balance;
        owner.transfer(amount);
    }

    // 提取指定金额（仅所有者）
    function withdraw(uint amount) public {
        require(msg.sender == owner, "Only owner ");
        require(amount <= address(this).balance, "no balance");
        owner.transfer(amount);
    }

    // 查询合约够不够余额支付
    function canPay(uint amount) public  returns (bool) {
        return address(this).balance >= amount;
    }
}
