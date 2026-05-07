// SPDX-License-Identifier: GPL-3.0

pragma solidity 0.8.17;

// Contract to create and manage swap "requests"

contract TwoStepSwapManager {

    struct Swap{
        address user;
        uint256 amount;
        address[] swapPath;
        bool unwrapNativeToken;
    } 

    uint256 swapNonce;
    mapping(uint256 => Swap) pendingSwaps;

    function createSwap(uint256 _amount, address[] swapPath, bool unwrapNativeToken) external nonReentrant {
        IERC20(swapPath[0]).safeTransferFrom(msg.sender, _amount);
        pendingSwaps[++swapNonce] =Swap({
            user: msg.sender,
            amount: _amount,
            swapPath: swapPath,
            unwrapNativeToken: unwrapNativeToken
        });
    } 

    function cancelSwap(uint256 _id) external nonReentrant {
        Swap memory swap = pendingSwaps[_id];
        require(swap.user = msg.sender);
        delete pendingSwaps[_id];

        IERC20(wapPath[0])safeTransfer(swap.user, swap.amount);
    }
}