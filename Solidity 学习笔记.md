## 综合大佬的学习笔记，忘了再翻看

## 一、数据类型

### 基本类型

```solidity
// 整数
uint8   u8   = 255;
uint256 u256 = 2**256 - 1;
int     i256 = -2**255; //可以负数，范围更大

// 布尔
bool flag = true;

// 地址
address owner = 0x1234567890123456789012345678901234567890;

// 字节
bytes1  b1 = 0x01;
bytes32 b32 = "abcd";  // 固定长度字节数组

// 字符串
string name = "Alice";

// 定长数组
uint[5] fixedArray;

// 动态数组
uint[] dynamicArray;
```

### 类型转换

```solidity
uint   a = 1;
uint8  b = uint8(a);    // 显示转换
address addr = address(a);  // 地址转换
bytes32 data = bytes32(a);
```

### 地址类型详解

```solidity
address x = 0x123...;

// 属性
x.balance      // 余额（wei）
x.transfer()   // 转账（失败自动回滚）
x.send()       // 转账（需检查返回值）
x.call()       // 底层调用
x.call.gas()() // 指定 gas
x.call.value()() // 指定 value
```

---

## 二、变量详解

### 状态变量（Storage）

```solidity
contract Example {
    uint public count = 0;           // 默认 internal
    address private owner;           // private
    address public constant CREATOR = 0x...;  // constant
}
```

### 局部变量（Memory）

```solidity
function getSum(uint a, uint b) public returns (uint) {
    uint sum = a + b;  // memory 变量
    return sum;
}
```

### 全局变量

```solidity
msg.sender        // 调用者
msg.value         // 发送金额
msg.data          // 调用数据
block.timestamp    // 时间戳
block.number      // 区块高度
now               // now 等于 block.timestamp
tx.gasprice       // gas 价格
```

---

## 三、函数完整语法

### 可见性

```solidity
function foo() public {}      // 公开：任何账户/合约
function foo() private {}     // 私有：仅本合约
function foo() internal {}    // 内部：本合约及子合约
function foo() external {}    // 外部：仅外部调用
```

### 函数修饰符

```solidity
modifier onlyOwner() {
    require(msg.sender == owner);
    _;  // 函数执行位置
}

function protectedAction() public onlyOwner {
    // 只有 owner 能执行
}
```

### 返回值

```solidity
// 单返回值
function getOne() public  returns (uint) {
    return 1;
}

// 多返回值
function getTwo() public  returns (uint, bool) {
    return (2, true);
}

// 命名返回值
function getThree() public  returns (uint result) {
    result = 3;
}

// 选择性返回
function getFour() public  returns (uint, uint) {
    return (4, 4);
}
```

---

## 四、权限修饰符与控制

### 常用修饰符模式

```solidity
pragma solidity ^0.4.24;

contract AccessControl {
    address public owner;
    bool public paused = false;

    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }

    modifier whenNotPaused() {
        require(!paused);
        _;
    }

    // 构造函数
    function AccessControl() public {
        owner = msg.sender;
    }

    // 可暂停的写入函数
    function setValue(uint _value) public whenNotPaused {
        // ...
    }

    // 仅所有者可调用
    function pause() public onlyOwner {
        paused = true;
    }
}
```

---

## 五、事件（Events）

### 定义与触发

```solidity
// 定义事件
event Transfer(address indexed from, address indexed to, uint value);

// 触发事件
function transfer(address to, uint amount) public {
    // ... 转账逻辑
    emit Transfer(msg.sender, to, amount);  // 不加emit也行
}

```

### indexed 参数

```solidity
event Login(address indexed user, uint timestamp);
//                      ↑
//              可被过滤查找
```

### 前端监听

```javascript
var event = contract.Transfer({from: userAddress});

event.watch(function(error, result) {
    if (!error) {
        console.log("转账:", result.args.from, result.args.to, result.args.value);
    }
});
```

---

## 六、数组与映射

### 数组操作

```solidity
pragma solidity ^0.4.24;

contract ArrayDemo {
    uint[] public numbers;

    function addNumber(uint n) public {
        numbers.push(n);
    }

    function getLength() public  returns (uint) {
        return numbers.length;
    }

    function getByIndex(uint i) public  returns (uint) {
        return numbers[i];
    }

    function removeByIndex(uint i) public {
        delete numbers[i];  // 置零，不删除元素
    }
}
```

### 映射（Mapping）

```solidity
pragma solidity ^0.4.24;

contract MappingDemo {
    mapping(address => uint) public balances;
    mapping(address => mapping(address => bool)) public approvals;

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function transfer(address to, uint amount) public {
        require(balances[msg.sender] >= amount);
        balances[msg.sender] -= amount;
        balances[to] += amount;
    }

    function approve(address spender, bool approved) public {
        approvals[msg.sender][spender] = approved;
    }
}
```

---

## 七、结构体与枚举

### 结构体

```solidity
pragma solidity ^0.4.24;

struct Person {
    string name;
    uint age;
    address wallet;
}

contract StructDemo {
    Person[] public persons;

    function addPerson(string _name, uint _age) public {
        // 方式1：按顺序
        persons.push(Person(_name, _age, msg.sender));

        // 方式2：按键值对
        persons.push(Person({
            name: _name,
            age: _age,
            wallet: msg.sender
        }));
    }
}
```

### 枚举

```solidity
pragma solidity ^0.4.24;

contract EnumDemo {
    enum Status { Pending, Active, Closed, Canceled }
    
    Status public status;

    function setActive() public {
        status = Status.Active;
    }

    function isActive() public  returns (bool) {
        return status == Status.Active;
    }
}
```

---

## 八、继承与接口

### 继承

```solidity
pragma solidity ^0.4.24;

contract Ownable {
    address public owner;

    function Ownable() public {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }
}

// 继承
contract MyContract is Ownable {
    uint public value;

    function setValue(uint _value) public onlyOwner {
        value = _value;
    }
}
```

### 多重继承

```solidity
contract BaseA {}
contract BaseB {}

contract Child is BaseA, BaseB {}
```

### 接口

```solidity
pragma solidity ^0.4.24;

interface Token {
    function transfer(address to, uint amount) public returns (bool);
    function balanceOf(address owner) public  returns (uint);
}

contract UseToken {
    function doSomething(address tokenAddr) public {
        Token token = Token(tokenAddr);
        token.transfer(msg.sender, 100);
    }
}
```

---

## 九、库（Library）

### 定义与使用

```solidity
pragma solidity ^0.4.24;

library Math {
    function add(uint a, uint b) public  returns (uint) {
        return a + b;
    }

    function max(uint a, uint b) public  returns (uint) {
        return a >= b ? a : b;
    }
}

contract UseLibrary {
    function sum(uint a, uint b) public  returns (uint) {
        return Math.add(a, b);
    }
}
```

---

## 十、错误处理

### require / assert / revert

```solidity
function invest(uint amount) public payable {
    // require：条件检查，失败退回
    require(amount >= 1 ether, "Minimum 1 ETH");
    require(msg.value == amount);

    // assert：断言，不应该失败的情况
    assert(address(this).balance >= amount);

    // revert：手动触发回退
    if (amount > 10000 ether) {
        revert("Amount too large");
    }
}
```

---

## 十一、发送以太币

### 方式对比

```solidity
// transfer（推荐）：失败自动回滚
recipient.transfer(1 ether);

// send：需检查返回值
bool success = recipient.send(1 ether);
if (!success) {
    // 处理失败
}

// call：底层调用，推荐用于代币
recipient.call.value(1 ether)();
```

### 向合约转账

```solidity
pragma solidity ^0.4.24;

contract ReceiveEther {
    address public owner;

    function ReceiveEther() public {
        owner = msg.sender;
    }

    // 接收以太币
    function() public payable {
        // 任何人都能向合约转账
    }

    // 提取以太币
    function withdraw() public {
        require(msg.sender == owner);
        owner.transfer(address(this).balance);
    }

    // 查询余额
    function getBalance() public  returns (uint) {
        return address(this).balance;
    }
}
```

---

## 十二、可见性补充说明

```
可见性层级（从高到低）：
public    > external > internal > private

public：    任意调用
external： 仅外部调用（不能内部调用）
internal： 仅内部（合约内+继承）
private：   仅本合约
```

### public vs external

```solidity
contract Example {
    uint[] public data;
    
    // external 函数 据闻gas 更省（不拷贝数据）
    function pushData(uint x) external {
        data.push(x);
    }

    // public 函数可内部调用
    function processAndPush(uint x) public {
        // 内部调用 public 函数
        pushData(x * 2);
    }
}
```

---

## 十三、常用工具函数

### 加密

```solidity
keccak256(...)    // SHA3 哈希
sha3(...)         // keccak256 别名（已废弃）
sha256(...)       // SHA256
ripemd160(...)    // RIPEMD160
ecrecover(...)    // 椭圆曲线签名恢复
```

### 地址

```solidity
address(this)           // 本合约地址
address(0x...)          // 地址类型转换
```

### 数学

```solidity
addmod(uint x, uint y, uint k) returns (uint)
mulmod(uint x, uint y, uint k) returns (uint)
```
