pragma solidity ^0.4.24;

//固定数组、动态数组、数组操作

contract ArrayDemo {
    //  固定数组 
    // 创建时必须指定长度
    uint[5] public fixedArray = [1, 2, 3, 4, 5];
    address[3] public fixedAddressArray;

    //  动态数组 
    // 长度可以动态增长，
    uint[] public dynamicArray; //unit数组
    address[] public voters; //地址数组
    string[] public topics; //string数组

    //  添加元素 
    function addVoter(address voter) public {
        voters.push(voter);
    }

    function addTopic(string memory topic) public {
        topics.push(topic);
    }

    function addNumber(uint num) public {
        dynamicArray.push(num);
    }

    //  获取数组长度 
    function getVoterCount() public  returns (uint) {
        return voters.length;
    }

    function getTopicCount() public  returns (uint) {
        return topics.length;
    }

    //  按索引访问 
    function getVoter(uint index) public  returns (address) {
        require(index < voters.length, "Out of bounds");
        return voters[index];
    }

    function getTopic(uint index) public  returns (string) {
        require(index < topics.length, "Out of bounds");
        return topics[index];
    }

    //  修改元素 
    function updateNumber(uint index, uint newValue) public {
        require(index < dynamicArray.length, "Out of bounds");
        dynamicArray[index] = newValue;
    }

    //  删除元素 
    // delete 将元素置零，但保留位置（长度不变）
    function removeNumber(uint index) public {
        require(index < dynamicArray.length, "Out of bounds");
        delete dynamicArray[index];
    }

    // 移除最后一个元素（真正减少长度），但
    function popNumber() public {
        require(dynamicArray.length > 0, "Array is empty");
        dynamicArray.length--;
    }

    //  获取整个数组 ，返回数组，数据类型[]，
    function getAllNumbers() public  returns (uint[]) {
        return dynamicArray;
    }

    function getAllVoters() public  returns (address[]) {
        return voters;
    }

    //  实用示例 

    // 求和，迭代数组，
    function sumAll() public  returns (uint total) {
        for (uint i = 0; i < dynamicArray.length; i++) {
            total += dynamicArray[i];
        }
    }

    // 求平均值,循环数组相加
    function average() public  returns (uint avg) {
        if (dynamicArray.length == 0) return 0;
        uint sum = 0;
        for (uint i = 0; i < dynamicArray.length; i++) {
            sum += dynamicArray[i];
        }
        avg = sum / dynamicArray.length;
    }

    // 检查是否存在,
    function hasVoter(address voter) public  returns (bool) {
        for (uint i = 0; i < voters.length; i++) {
            if (voters[i] == voter) {
                return true;
            }
        }
        return false;
    }
}
