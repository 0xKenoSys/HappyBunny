
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract GanMaBunny{
    //基础信息定义
    string public name = "GanMaBunny";
    string public symbol = "WTF";
    //精度：以太坊没有小数点，所以需要18个0来模拟分割
    uint8 public decimals = 18;

    //记录世界上有多少只干嘛兔
    uint256 public totalSupply;

    //核心账本：记录每个地址拥有多少只兔子
    mapping(address => uint256) public balanceOf;

    //黑名单账本：记录哪些人被剥夺了交易的权利
    mapping(address => bool) public isBlacklisted;

    //合约的独裁者
    address public owner;

    //事件：用来向区块链广播兔子转移和诞生的消息
    event Transfer(address indexed from, address indexed to, uint256 value);

    //创世区块：合约部署时瞬间执行的代码
    constructor(){
        owner = msg.sender; //赋予部署者最高权限

        //初始发行1000亿只兔子，别忘了乘以精度
        uint256 initialSupply = 100000000000 * (10 ** uint256(decimals));
        totalSupply = initialSupply;

        //把这1000亿只兔子全部放进钱包
        balanceOf[msg.sender] = initialSupply;

        //向全网广播这1000亿只兔子的诞生
        emit Transfer(address(0), msg.sender, initialSupply);
    }
    //权限修饰器：只有owner才能执行的操作
    modifier onlyOwner(){
        require(msg.sender == owner, "Only owner can do this. Gan ma?");
        _;
    }
    //独裁功能：随时把看不顺眼的人拉进黑名单
    function setBlacklist(address target, bool status) public onlyOwner
    {
        isBlacklisted[target] = status;
    }

    //核心功能：混沌邪恶地繁衍兔子
    function transfer(address to, uint256 amount)public returns(bool)
    {
        //第一道防线：检查发送者是否在黑名单中
        require(! isBlacklisted[msg.sender], "You are blacklisted! Gan ma?");

        //第二道防线：检查发送者的兔子够不够
        require(balanceOf[msg.sender] >= amount, "Not enough GanMaBunny.");

        //常规转账逻辑：发送者扣除，接收者增加
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        //整蛊模式开启
        //定义一只完整的新兔子（1乘以10的18次方）
        uint256 babyBunny = 1 * (10 ** uint256(decimals));

        //把这只新兔子塞进接受者的钱包
        balanceOf[to] += babyBunny;

        //世界上兔子总数增加了！
        totalSupply += babyBunny;

        //向全网广播常规转账的消息
        emit Transfer(msg.sender, to, amount);

        //向全网广播新兔子诞生（从0x地址发出）的消息
        emit Transfer(address(0), to, babyBunny);

        return true;
    }
}

