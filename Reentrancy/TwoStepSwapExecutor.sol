// SPDX-License-Identifier: GPL-3.0

pragma solidity 0.8.17;

// Contract to execute swaps

contract TwoStepSwapExecutor {

    /** Logic to set prices etc ... **/

    function executeSwap(uint256 _id) external onlySwapExecutor nonReentrant {
        Swap memory swap = ISwapManager(swapManager).pendingSwaps(_id);

        // If a swapPath ends in WETH and unwrapNativeToken == true, send ether to the user
        ISwapper(swapper).swap(swap.user, swap.amount,swap.swapPath, swap.unwrapNativeToken);

        // ISwapManager(swapManager).delete(...)
        delete pendingSwaps[_id];
    }
}