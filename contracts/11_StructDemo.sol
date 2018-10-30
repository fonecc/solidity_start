pragma solidity ^0.4.24;

// 定义结构体、创建实例、数组、映射

contract StructDemo {
    //定义结构体 ,对象？

    struct Person {
        string name;       // 姓名
        uint age;         // 年龄
        address wallet;   // 钱包地址
    }

    struct Product {
        string name;       // 产品名称
        uint price;       // 价格
        uint stock;       // 库存
        bool active;      // 是否在售
    }

    struct Vote {
        string topic;          // 投票主题
        uint upCount;          // 赞成票
        uint downCount;        // 反对票
        bool isOpen;           // 是否开放
    }

    // 使用结构体 
    // 单个结构体
    Person public owner;
    Person public manager;

    // 结构体数组
    Person[] public persons;
    Product[] public products;
    Vote[] public votes;

    // 映射：address => 结构体
    mapping(address => Person) public addressToPerson;
    mapping(string => Product) public nameToProduct;

    // 创建结构体实例 

    // 构造函数方式（按声明位置顺序）
    function createPerson1(string name, uint age) public {
        Person memory p = Person(name, age, msg.sender);
        persons.push(p);
    }

    // 键值对一一对应方式（更清晰）
    function createPerson2(string name, uint age) public {
        Person memory p = Person({
            name: name,
            age: age,
            wallet: msg.sender
        });
        persons.push(p);
    }

    //  修改结构体 数据
    function updatePersonAge(uint index, uint newAge) public {
        require(index < persons.length, "Out of bounds");
		//先获取到结构体，再赋值更新
        persons[index].age = newAge;
    }

    function updateProductStock(string memory productName, uint newStock) public {
        require(bytes(productName).length > 0, "Invalid name");
        nameToProduct[productName].stock = newStock;
    }

    // 创建产品 
    function createProduct(string memory name, uint price, uint stock) public {
        Product memory p = Product({
            name: name,
            price: price,
            stock: stock,
            active: true
        });
        products.push(p);
        nameToProduct[name] = p;
    }

    // 创建投票 
    function createVote(string memory topic) public {
        Vote memory v = Vote({
            topic: topic,
            upCount: 0,
            downCount: 0,
            isOpen: true
        });
        votes.push(v);
    }

    function voteUp(uint index) public {
        require(index < votes.length, "Out of bounds");
        require(votes[index].isOpen, "Voting is closed");
        votes[index].upCount++;
    }

    function voteDown(uint index) public {
        require(index < votes.length, "Out of bounds");
        require(votes[index].isOpen, "Voting is closed");
        votes[index].downCount++;
    }

    function closeVote(uint index) public {
        require(index < votes.length, "Out of bounds");
        votes[index].isOpen = false;
    }

    // 查询方法 
    function getPersonCount() public returns (uint) {
        return persons.length;
    }

    function getProductCount() public returns (uint) {
        return products.length;
    }

    function getVoteCount() public returns (uint) {
        return votes.length;
    }

    // 根据地址获取人员
    function getPersonByAddress(address addr) public returns (string, uint, address) {
        Person storage p = addressToPerson[addr];
        return (p.name, p.age, p.wallet);
    }
}
