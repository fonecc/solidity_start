pragma solidity ^0.4.24;

// 综合练习，变量、函数、struct结构体、enum枚举、数组、地址、映射

contract SimpleVotingSystem {

    // 数据结构 
    // 投票状态枚举 
    enum VoteStatus {
        Open,    // 0：投票中
        Closed   // 1：已关闭
    }

    // 投票主题结构体
    struct Topic {
        string name;              // 主题名称
        uint upCount;             // 赞成票
        uint downCount;           // 反对票
        VoteStatus status;        // 状态
        address creator;          // 创建者
    }

    // 状态变量 

    address public owner;                    // 合约所有者
    Topic[] public topics;                   // 投票主题数组
    mapping(uint => mapping(address => bool)) public hasVoted;  // 投票记录
			//投票主题数组编号>>用户地址>>是否投票了

    // 构造函数 
    function SimpleVotingSystem() public {
        owner = msg.sender;
    }

    //modifier
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call");
        _;
    }
	//判定是否有这个投票编号
    modifier topicExists(uint topicId) {
        require(topicId < topics.length, "Topic does not exist");
        _;
    }
	//判断是否投票了
    modifier notVoted(uint topicId) {
        require(!hasVoted[topicId][msg.sender], "Already voted");
        _;
    }
	//判定是否开放投票
    modifier isOpen(uint topicId) {
        require(topics[topicId].status == VoteStatus.Open, "Voting is closed");
        _;
    }

    // 创建投票主题 
    function createTopic(string memory topicName) public {
        require(bytes(topicName).length > 0, "Topic name cannot be empty");
		//key vale一一对应的
        Topic memory newTopic = Topic({
            name: topicName,
            upCount: 0,
            downCount: 0,
            status: VoteStatus.Open,
            creator: msg.sender
        });

        topics.push(newTopic);
    }

    // 投票 
    function vote(uint topicId, bool support) public
        topicExists(topicId)
        notVoted(topicId)
        isOpen(topicId)
    {
        // 记录投票，msg.sender当前调用合约的人
        hasVoted[topicId][msg.sender] = true;

        // 更新票数，赞成或者反对
        if (support) {
            topics[topicId].upCount++;
        } else {
            topics[topicId].downCount++;
        }
    }

    // 关闭投票 
    function closeTopic(uint topicId) public topicExists(topicId) {
        require(
            topics[topicId].creator == msg.sender || msg.sender == owner,
            "Only creator or owner can close"
        );
        topics[topicId].status = VoteStatus.Closed;
    }

    // 获取主题总数
    function getTopicCount() public returns (uint) {
        return topics.length;
    }

    // 检查是否已投票
    function checkVoted(uint topicId, address voter) public returns (bool) {
        if (topicId >= topics.length) return false;
        return hasVoted[topicId][voter];
    }

    // 获取投票结果
    function getResult(uint topicId) public topicExists(topicId) returns (
        string name,
        uint up,
        uint down,
        uint total,
        uint8 status
    ) {
        Topic storage t = topics[topicId];
        return (
            t.name,
            t.upCount,
            t.downCount,
            t.upCount + t.downCount,
            uint8(t.status)
        );
    }

    // 获取主题状态描述
    function getStatusText(uint topicId) public topicExists(topicId) returns (string) {
        if (topics[topicId].status == VoteStatus.Open) {
            return "Open";
        }
        return "Closed";
    }

    // 管理员功能 

    // 转让管理员
    function addAdmin(address newAdmin) public onlyOwner {
        require(newAdmin != address(0), "Invalid address");
		owner=newAdmin；
    }

    // 销毁合约
    function destroy() public onlyOwner {
        selfdestruct(owner);
    }
}
