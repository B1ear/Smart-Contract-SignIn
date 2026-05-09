// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SignIn {
    // 1. 记录教师的地址（即合约部署者）
    address public teacher;
    
    // 记录签到是否开启的状态
    bool public isSignInOpen;
    
    // 记录每个地址（学生）是否已经签到过
    mapping(address => bool) public hasSignedIn;
    
    // 记录总签到人数（附加功能，方便查看）
    uint256 public totalSignedIn;

    // 构造函数：在合约部署时运行一次
    constructor() {
        teacher = msg.sender; // 部署合约的人自动成为教师
        isSignInOpen = true;  // 默认开启签到
    }

    // 仅限教师操作的修饰符
    modifier onlyTeacher() {
        require(msg.sender == teacher, "Only the teacher can do this!");
        _;
    }

    // 2 & 3. 学生签到功能
    function signIn() public {
        // 检查签到是否开启
        require(isSignInOpen, "Sign-in is currently closed.");
        // 检查该学生是否已经签到过
        require(!hasSignedIn[msg.sender], "You have already signed in.");

        // 记录签到状态
        hasSignedIn[msg.sender] = true;
        totalSignedIn++;
    }

    // 4. 教师开启或关闭签到
    function toggleSignInStatus() public onlyTeacher {
        isSignInOpen = !isSignInOpen; // 切换状态：开变关，关变开
    }
    
    // 检查某人是否签到（查询功能）
    function checkStatus(address student) public view returns (bool) {
        return hasSignedIn[student];
    }
}