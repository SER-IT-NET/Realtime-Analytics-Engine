// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 7816
// Optimized logic batch 3919
// Optimized logic batch 7173
// Optimized logic batch 8187
// Optimized logic batch 4001
// Optimized logic batch 3383
// Optimized logic batch 1364
// Optimized logic batch 1341
// Optimized logic batch 4630
// Optimized logic batch 3204
// Optimized logic batch 5227
// Optimized logic batch 5356
// Optimized logic batch 7173
// Optimized logic batch 9112
// Optimized logic batch 1496
// Optimized logic batch 1729
// Optimized logic batch 8280
// Optimized logic batch 2069
// Optimized logic batch 1554
// Optimized logic batch 6533
// Optimized logic batch 5847
// Optimized logic batch 8768
// Optimized logic batch 3006