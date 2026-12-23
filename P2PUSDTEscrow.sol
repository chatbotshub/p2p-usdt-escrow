// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// lib/openzeppelin-contracts/contracts/utils/Address.sol

// OpenZeppelin Contracts (last updated v5.0.0) (utils/Address.sol)

/**
 * @dev Collection of functions related to the address type
 */
library Address {
    /**
     * @dev The ETH balance of the account is not enough to perform the operation.
     */
    error AddressInsufficientBalance(address account);

    /**
     * @dev There's no code at `target` (it is not a contract).
     */
    error AddressEmptyCode(address target);

    /**
     * @dev A call to an address target failed. The target may have reverted.
     */
    error FailedInnerCall();

    /**
     * @dev Replacement for Solidity's `transfer`: sends `amount` wei to
     * `recipient`, forwarding all available gas and reverting on errors.
     *
     * https://eips.ethereum.org/EIPS/eip-1884[EIP1884] increases the gas cost
     * of certain opcodes, possibly making contracts go over the 2300 gas limit
     * imposed by `transfer`, making them unable to receive funds via
     * `transfer`. {sendValue} removes this limitation.
     *
     * https://consensys.net/diligence/blog/2019/09/stop-using-soliditys-transfer-now/[Learn more].
     *
     * IMPORTANT: because control is transferred to `recipient`, care must be
     * taken to not create reentrancy vulnerabilities. Consider using
     * {ReentrancyGuard} or the
     * https://solidity.readthedocs.io/en/v0.8.20/security-considerations.html#use-the-checks-effects-interactions-pattern[checks-effects-interactions pattern].
     */
    function sendValue(address payable recipient, uint256 amount) internal {
        if (address(this).balance < amount) {
            revert AddressInsufficientBalance(address(this));
        }

        (bool success, ) = recipient.call{value: amount}("");
        if (!success) {
            revert FailedInnerCall();
        }
    }

    /**
     * @dev Performs a Solidity function call using a low level `call`. A
     * plain `call` is an unsafe replacement for a function call: use this
     * function instead.
     *
     * If `target` reverts with a revert reason or custom error, it is bubbled
     * up by this function (like regular Solidity function calls). However, if
     * the call reverted with no returned reason, this function reverts with a
     * {FailedInnerCall} error.
     *
     * Returns the raw returned data. To convert to the expected return value,
     * use https://solidity.readthedocs.io/en/latest/units-and-global-variables.html?highlight=abi.decode#abi-encoding-and-decoding-functions[`abi.decode`].
     *
     * Requirements:
     *
     * - `target` must be a contract.
     * - calling `target` with `data` must not revert.
     */
    function functionCall(address target, bytes memory data) internal returns (bytes memory) {
        return functionCallWithValue(target, data, 0);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but also transferring `value` wei to `target`.
     *
     * Requirements:
     *
     * - the calling contract must have an ETH balance of at least `value`.
     * - the called Solidity function must be `payable`.
     */
    function functionCallWithValue(address target, bytes memory data, uint256 value) internal returns (bytes memory) {
        if (address(this).balance < value) {
            revert AddressInsufficientBalance(address(this));
        }
        (bool success, bytes memory returndata) = target.call{value: value}(data);
        return verifyCallResultFromTarget(target, success, returndata);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but performing a static call.
     */
    function functionStaticCall(address target, bytes memory data) internal view returns (bytes memory) {
        (bool success, bytes memory returndata) = target.staticcall(data);
        return verifyCallResultFromTarget(target, success, returndata);
    }

    /**
     * @dev Same as {xref-Address-functionCall-address-bytes-}[`functionCall`],
     * but performing a delegate call.
     */
    function functionDelegateCall(address target, bytes memory data) internal returns (bytes memory) {
        (bool success, bytes memory returndata) = target.delegatecall(data);
        return verifyCallResultFromTarget(target, success, returndata);
    }

    /**
     * @dev Tool to verify that a low level call to smart-contract was successful, and reverts if the target
     * was not a contract or bubbling up the revert reason (falling back to {FailedInnerCall}) in case of an
     * unsuccessful call.
     */
    function verifyCallResultFromTarget(
        address target,
        bool success,
        bytes memory returndata
    ) internal view returns (bytes memory) {
        if (!success) {
            _revert(returndata);
        } else {
            // only check if target is a contract if the call was successful and the return data is empty
            // otherwise we already know that it was a contract
            if (returndata.length == 0 && target.code.length == 0) {
                revert AddressEmptyCode(target);
            }
            return returndata;
        }
    }

    /**
     * @dev Tool to verify that a low level call was successful, and reverts if it wasn't, either by bubbling the
     * revert reason or with a default {FailedInnerCall} error.
     */
    function verifyCallResult(bool success, bytes memory returndata) internal pure returns (bytes memory) {
        if (!success) {
            _revert(returndata);
        } else {
            return returndata;
        }
    }

    /**
     * @dev Reverts with returndata if present. Otherwise reverts with {FailedInnerCall}.
     */
    function _revert(bytes memory returndata) private pure {
        // Look for revert reason and bubble it up if present
        if (returndata.length > 0) {
            // The easiest way to bubble the revert reason is using memory via assembly
            /// @solidity memory-safe-assembly
            assembly {
                let returndata_size := mload(returndata)
                revert(add(32, returndata), returndata_size)
            }
        } else {
            revert FailedInnerCall();
        }
    }
}

// lib/openzeppelin-contracts/contracts/utils/Context.sol

// OpenZeppelin Contracts (last updated v5.0.1) (utils/Context.sol)

/**
 * @dev Provides information about the current execution context, including the
 * sender of the transaction and its data. While these are generally available
 * via msg.sender and msg.data, they should not be accessed in such a direct
 * manner, since when dealing with meta-transactions the account sending and
 * paying for execution may not be the actual sender (as far as an application
 * is concerned).
 *
 * This contract is only required for intermediate, library-like contracts.
 */
abstract contract Context {
    function _msgSender() internal view virtual returns (address) {
        return msg.sender;
    }

    function _msgData() internal view virtual returns (bytes calldata) {
        return msg.data;
    }

    function _contextSuffixLength() internal view virtual returns (uint256) {
        return 0;
    }
}

// lib/openzeppelin-contracts/contracts/token/ERC20/IERC20.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/IERC20.sol)

/**
 * @dev Interface of the ERC20 standard as defined in the EIP.
 */
interface IERC20 {
    /**
     * @dev Emitted when `value` tokens are moved from one account (`from`) to
     * another (`to`).
     *
     * Note that `value` may be zero.
     */
    event Transfer(address indexed from, address indexed to, uint256 value);

    /**
     * @dev Emitted when the allowance of a `spender` for an `owner` is set by
     * a call to {approve}. `value` is the new allowance.
     */
    event Approval(address indexed owner, address indexed spender, uint256 value);

    /**
     * @dev Returns the value of tokens in existence.
     */
    function totalSupply() external view returns (uint256);

    /**
     * @dev Returns the value of tokens owned by `account`.
     */
    function balanceOf(address account) external view returns (uint256);

    /**
     * @dev Moves a `value` amount of tokens from the caller's account to `to`.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transfer(address to, uint256 value) external returns (bool);

    /**
     * @dev Returns the remaining number of tokens that `spender` will be
     * allowed to spend on behalf of `owner` through {transferFrom}. This is
     * zero by default.
     *
     * This value changes when {approve} or {transferFrom} are called.
     */
    function allowance(address owner, address spender) external view returns (uint256);

    /**
     * @dev Sets a `value` amount of tokens as the allowance of `spender` over the
     * caller's tokens.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * IMPORTANT: Beware that changing an allowance with this method brings the risk
     * that someone may use both the old and the new allowance by unfortunate
     * transaction ordering. One possible solution to mitigate this race
     * condition is to first reduce the spender's allowance to 0 and set the
     * desired value afterwards:
     * https://github.com/ethereum/EIPs/issues/20#issuecomment-263524729
     *
     * Emits an {Approval} event.
     */
    function approve(address spender, uint256 value) external returns (bool);

    /**
     * @dev Moves a `value` amount of tokens from `from` to `to` using the
     * allowance mechanism. `value` is then deducted from the caller's
     * allowance.
     *
     * Returns a boolean value indicating whether the operation succeeded.
     *
     * Emits a {Transfer} event.
     */
    function transferFrom(address from, address to, uint256 value) external returns (bool);
}

// lib/openzeppelin-contracts/contracts/token/ERC20/extensions/IERC20Permit.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/extensions/IERC20Permit.sol)

/**
 * @dev Interface of the ERC20 Permit extension allowing approvals to be made via signatures, as defined in
 * https://eips.ethereum.org/EIPS/eip-2612[EIP-2612].
 *
 * Adds the {permit} method, which can be used to change an account's ERC20 allowance (see {IERC20-allowance}) by
 * presenting a message signed by the account. By not relying on {IERC20-approve}, the token holder account doesn't
 * need to send a transaction, and thus is not required to hold Ether at all.
 *
 * ==== Security Considerations
 *
 * There are two important considerations concerning the use of `permit`. The first is that a valid permit signature
 * expresses an allowance, and it should not be assumed to convey additional meaning. In particular, it should not be
 * considered as an intention to spend the allowance in any specific way. The second is that because permits have
 * built-in replay protection and can be submitted by anyone, they can be frontrun. A protocol that uses permits should
 * take this into consideration and allow a `permit` call to fail. Combining these two aspects, a pattern that may be
 * generally recommended is:
 *
 * ```solidity
 * function doThingWithPermit(..., uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32 s) public {
 *     try token.permit(msg.sender, address(this), value, deadline, v, r, s) {} catch {}
 *     doThing(..., value);
 * }
 *
 * function doThing(..., uint256 value) public {
 *     token.safeTransferFrom(msg.sender, address(this), value);
 *     ...
 * }
 * ```
 *
 * Observe that: 1) `msg.sender` is used as the owner, leaving no ambiguity as to the signer intent, and 2) the use of
 * `try/catch` allows the permit to fail and makes the code tolerant to frontrunning. (See also
 * {SafeERC20-safeTransferFrom}).
 *
 * Additionally, note that smart contract wallets (such as Argent or Safe) are not able to produce permit signatures, so
 * contracts should have entry points that don't rely on permit.
 */
interface IERC20Permit {
    /**
     * @dev Sets `value` as the allowance of `spender` over ``owner``'s tokens,
     * given ``owner``'s signed approval.
     *
     * IMPORTANT: The same issues {IERC20-approve} has related to transaction
     * ordering also apply here.
     *
     * Emits an {Approval} event.
     *
     * Requirements:
     *
     * - `spender` cannot be the zero address.
     * - `deadline` must be a timestamp in the future.
     * - `v`, `r` and `s` must be a valid `secp256k1` signature from `owner`
     * over the EIP712-formatted function arguments.
     * - the signature must use ``owner``'s current nonce (see {nonces}).
     *
     * For more information on the signature format, see the
     * https://eips.ethereum.org/EIPS/eip-2612#specification[relevant EIP
     * section].
     *
     * CAUTION: See Security Considerations above.
     */
    function permit(
        address owner,
        address spender,
        uint256 value,
        uint256 deadline,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) external;

    /**
     * @dev Returns the current nonce for `owner`. This value must be
     * included whenever a signature is generated for {permit}.
     *
     * Every successful call to {permit} increases ``owner``'s nonce by one. This
     * prevents a signature from being used multiple times.
     */
    function nonces(address owner) external view returns (uint256);

    /**
     * @dev Returns the domain separator used in the encoding of the signature for {permit}, as defined by {EIP712}.
     */
    // solhint-disable-next-line func-name-mixedcase
    function DOMAIN_SEPARATOR() external view returns (bytes32);
}

// lib/openzeppelin-contracts/contracts/utils/ReentrancyGuard.sol

// OpenZeppelin Contracts (last updated v5.0.0) (utils/ReentrancyGuard.sol)

/**
 * @dev Contract module that helps prevent reentrant calls to a function.
 *
 * Inheriting from `ReentrancyGuard` will make the {nonReentrant} modifier
 * available, which can be applied to functions to make sure there are no nested
 * (reentrant) calls to them.
 *
 * Note that because there is a single `nonReentrant` guard, functions marked as
 * `nonReentrant` may not call one another. This can be worked around by making
 * those functions `private`, and then adding `external` `nonReentrant` entry
 * points to them.
 *
 * TIP: If you would like to learn more about reentrancy and alternative ways
 * to protect against it, check out our blog post
 * https://blog.openzeppelin.com/reentrancy-after-istanbul/[Reentrancy After Istanbul].
 */
abstract contract ReentrancyGuard {
    // Booleans are more expensive than uint256 or any type that takes up a full
    // word because each write operation emits an extra SLOAD to first read the
    // slot's contents, replace the bits taken up by the boolean, and then write
    // back. This is the compiler's defense against contract upgrades and
    // pointer aliasing, and it cannot be disabled.

    // The values being non-zero value makes deployment a bit more expensive,
    // but in exchange the refund on every call to nonReentrant will be lower in
    // amount. Since refunds are capped to a percentage of the total
    // transaction's gas, it is best to keep them low in cases like this one, to
    // increase the likelihood of the full refund coming into effect.
    uint256 private constant NOT_ENTERED = 1;
    uint256 private constant ENTERED = 2;

    uint256 private _status;

    /**
     * @dev Unauthorized reentrant call.
     */
    error ReentrancyGuardReentrantCall();

    constructor() {
        _status = NOT_ENTERED;
    }

    /**
     * @dev Prevents a contract from calling itself, directly or indirectly.
     * Calling a `nonReentrant` function from another `nonReentrant`
     * function is not supported. It is possible to prevent this from happening
     * by making the `nonReentrant` function external, and making it call a
     * `private` function that does the actual work.
     */
    modifier nonReentrant() {
        _nonReentrantBefore();
        _;
        _nonReentrantAfter();
    }

    function _nonReentrantBefore() private {
        // On the first call to nonReentrant, _status will be NOT_ENTERED
        if (_status == ENTERED) {
            revert ReentrancyGuardReentrantCall();
        }

        // Any calls to nonReentrant after this point will fail
        _status = ENTERED;
    }

    function _nonReentrantAfter() private {
        // By storing the original value once again, a refund is triggered (see
        // https://eips.ethereum.org/EIPS/eip-2200)
        _status = NOT_ENTERED;
    }

    /**
     * @dev Returns true if the reentrancy guard is currently set to "entered", which indicates there is a
     * `nonReentrant` function in the call stack.
     */
    function _reentrancyGuardEntered() internal view returns (bool) {
        return _status == ENTERED;
    }
}

// lib/openzeppelin-contracts/contracts/access/Ownable.sol

// OpenZeppelin Contracts (last updated v5.0.0) (access/Ownable.sol)

/**
 * @dev Contract module which provides a basic access control mechanism, where
 * there is an account (an owner) that can be granted exclusive access to
 * specific functions.
 *
 * The initial owner is set to the address provided by the deployer. This can
 * later be changed with {transferOwnership}.
 *
 * This module is used through inheritance. It will make available the modifier
 * `onlyOwner`, which can be applied to your functions to restrict their use to
 * the owner.
 */
abstract contract Ownable is Context {
    address private _owner;

    /**
     * @dev The caller account is not authorized to perform an operation.
     */
    error OwnableUnauthorizedAccount(address account);

    /**
     * @dev The owner is not a valid owner account. (eg. `address(0)`)
     */
    error OwnableInvalidOwner(address owner);

    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    /**
     * @dev Initializes the contract setting the address provided by the deployer as the initial owner.
     */
    constructor(address initialOwner) {
        if (initialOwner == address(0)) {
            revert OwnableInvalidOwner(address(0));
        }
        _transferOwnership(initialOwner);
    }

    /**
     * @dev Throws if called by any account other than the owner.
     */
    modifier onlyOwner() {
        _checkOwner();
        _;
    }

    /**
     * @dev Returns the address of the current owner.
     */
    function owner() public view virtual returns (address) {
        return _owner;
    }

    /**
     * @dev Throws if the sender is not the owner.
     */
    function _checkOwner() internal view virtual {
        if (owner() != _msgSender()) {
            revert OwnableUnauthorizedAccount(_msgSender());
        }
    }

    /**
     * @dev Leaves the contract without owner. It will not be possible to call
     * `onlyOwner` functions. Can only be called by the current owner.
     *
     * NOTE: Renouncing ownership will leave the contract without an owner,
     * thereby disabling any functionality that is only available to the owner.
     */
    function renounceOwnership() public virtual onlyOwner {
        _transferOwnership(address(0));
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Can only be called by the current owner.
     */
    function transferOwnership(address newOwner) public virtual onlyOwner {
        if (newOwner == address(0)) {
            revert OwnableInvalidOwner(address(0));
        }
        _transferOwnership(newOwner);
    }

    /**
     * @dev Transfers ownership of the contract to a new account (`newOwner`).
     * Internal function without access restriction.
     */
    function _transferOwnership(address newOwner) internal virtual {
        address oldOwner = _owner;
        _owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}

// lib/openzeppelin-contracts/contracts/token/ERC20/utils/SafeERC20.sol

// OpenZeppelin Contracts (last updated v5.0.0) (token/ERC20/utils/SafeERC20.sol)

/**
 * @title SafeERC20
 * @dev Wrappers around ERC20 operations that throw on failure (when the token
 * contract returns false). Tokens that return no value (and instead revert or
 * throw on failure) are also supported, non-reverting calls are assumed to be
 * successful.
 * To use this library you can add a `using SafeERC20 for IERC20;` statement to your contract,
 * which allows you to call the safe operations as `token.safeTransfer(...)`, etc.
 */
library SafeERC20 {
    using Address for address;

    /**
     * @dev An operation with an ERC20 token failed.
     */
    error SafeERC20FailedOperation(address token);

    /**
     * @dev Indicates a failed `decreaseAllowance` request.
     */
    error SafeERC20FailedDecreaseAllowance(address spender, uint256 currentAllowance, uint256 requestedDecrease);

    /**
     * @dev Transfer `value` amount of `token` from the calling contract to `to`. If `token` returns no value,
     * non-reverting calls are assumed to be successful.
     */
    function safeTransfer(IERC20 token, address to, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.transfer, (to, value)));
    }

    /**
     * @dev Transfer `value` amount of `token` from `from` to `to`, spending the approval given by `from` to the
     * calling contract. If `token` returns no value, non-reverting calls are assumed to be successful.
     */
    function safeTransferFrom(IERC20 token, address from, address to, uint256 value) internal {
        _callOptionalReturn(token, abi.encodeCall(token.transferFrom, (from, to, value)));
    }

    /**
     * @dev Increase the calling contract's allowance toward `spender` by `value`. If `token` returns no value,
     * non-reverting calls are assumed to be successful.
     */
    function safeIncreaseAllowance(IERC20 token, address spender, uint256 value) internal {
        uint256 oldAllowance = token.allowance(address(this), spender);
        forceApprove(token, spender, oldAllowance + value);
    }

    /**
     * @dev Decrease the calling contract's allowance toward `spender` by `requestedDecrease`. If `token` returns no
     * value, non-reverting calls are assumed to be successful.
     */
    function safeDecreaseAllowance(IERC20 token, address spender, uint256 requestedDecrease) internal {
        unchecked {
            uint256 currentAllowance = token.allowance(address(this), spender);
            if (currentAllowance < requestedDecrease) {
                revert SafeERC20FailedDecreaseAllowance(spender, currentAllowance, requestedDecrease);
            }
            forceApprove(token, spender, currentAllowance - requestedDecrease);
        }
    }

    /**
     * @dev Set the calling contract's allowance toward `spender` to `value`. If `token` returns no value,
     * non-reverting calls are assumed to be successful. Meant to be used with tokens that require the approval
     * to be set to zero before setting it to a non-zero value, such as USDT.
     */
    function forceApprove(IERC20 token, address spender, uint256 value) internal {
        bytes memory approvalCall = abi.encodeCall(token.approve, (spender, value));

        if (!_callOptionalReturnBool(token, approvalCall)) {
            _callOptionalReturn(token, abi.encodeCall(token.approve, (spender, 0)));
            _callOptionalReturn(token, approvalCall);
        }
    }

    /**
     * @dev Imitates a Solidity high-level call (i.e. a regular function call to a contract), relaxing the requirement
     * on the return value: the return value is optional (but if data is returned, it must not be false).
     * @param token The token targeted by the call.
     * @param data The call data (encoded using abi.encode or one of its variants).
     */
    function _callOptionalReturn(IERC20 token, bytes memory data) private {
        // We need to perform a low level call here, to bypass Solidity's return data size checking mechanism, since
        // we're implementing it ourselves. We use {Address-functionCall} to perform this call, which verifies that
        // the target address contains contract code and also asserts for success in the low-level call.

        bytes memory returndata = address(token).functionCall(data);
        if (returndata.length != 0 && !abi.decode(returndata, (bool))) {
            revert SafeERC20FailedOperation(address(token));
        }
    }

    /**
     * @dev Imitates a Solidity high-level call (i.e. a regular function call to a contract), relaxing the requirement
     * on the return value: the return value is optional (but if data is returned, it must not be false).
     * @param token The token targeted by the call.
     * @param data The call data (encoded using abi.encode or one of its variants).
     *
     * This is a variant of {_callOptionalReturn} that silents catches all reverts and returns a bool instead.
     */
    function _callOptionalReturnBool(IERC20 token, bytes memory data) private returns (bool) {
        // We need to perform a low level call here, to bypass Solidity's return data size checking mechanism, since
        // we're implementing it ourselves. We cannot use {Address-functionCall} here since this should return false
        // and not revert is the subcall reverts.

        (bool success, bytes memory returndata) = address(token).call(data);
        return success && (returndata.length == 0 || abi.decode(returndata, (bool))) && address(token).code.length > 0;
    }
}

// src/P2PUSDTEscrow.sol

/**
 * @title P2PUSDTEscrow
 * @notice Holds a seller's USDT safely during a peer-to-peer (P2P) trade while
 *         the buyer sends traditional money (e.g., bank transfer) off-chain.
 *
 *         Possible outcomes for every trade:
 *         1. Normal trade: buyer marks payment sent, seller releases USDT to buyer (minus protocol fee).
 *         2. Timeout cancellation: buyer never pays before the deadline, seller reclaims 100% (no fee).
 *         3. Dispute: either side opens a dispute, and the neutral arbiter decides:
 *            - Buyer wins: buyer receives USDT minus the protocol fee.
 *            - Seller wins: seller is refunded 100% (no fee).
 */
contract P2PUSDTEscrow is ReentrancyGuard, Ownable {
    using SafeERC20 for IERC20;

    /// @notice Lifecycle stage of a single P2P trade.
    enum TradeStatus {
        None,
        AwaitingPayment,
        PaymentMarked,
        Disputed,
        Released,
        Refunded
    }

    /// @notice All details stored for one trade.
    /// @dev    `feeRecipient` and `feeBps` are snapshotted at creation so later
    ///         config changes only affect future trades.
    struct Trade {
        address seller;
        address buyer;
        uint256 amount;
        uint256 deadline;
        address feeRecipient;
        uint256 feeBps;
        TradeStatus status;
    }

    /// @notice Basis points denominator (10,000 bps = 100%, so 100 bps = 1%).
    uint256 public constant BPS_DENOMINATOR = 10_000;

    /// @notice Hard safety cap on the protocol fee (200 bps = 2%).
    uint256 public constant MAX_FEE_BPS = 200;

    /// @notice The USDT token contract used for all trades.
    IERC20 public immutable usdt;

    /// @notice Neutral third-party referee who resolves disputes.
    address public immutable arbiter;

    /// @notice Wallet that receives protocol fees for newly created trades.
    address public feeRecipient;

    /// @notice Protocol fee in basis points for newly created trades (max 200 = 2%).
    uint256 public feeBps;

    /// @notice Total number of trades ever created (also used as the next trade ID).
    uint256 public tradeCount;

    /// @notice Lookup table from trade ID to its details.
    mapping(uint256 => Trade) private _trades;

    // ───────────────────────────── Events ─────────────────────────────

    event ConfigUpdated(address indexed feeRecipient, uint256 feeBps);
    event TradeCreated(
        uint256 indexed tradeId,
        address indexed seller,
        address indexed buyer,
        uint256 amount,
        uint256 deadline,
        address feeRecipient,
        uint256 feeBps
    );
    event PaymentMarked(uint256 indexed tradeId, address indexed buyer);
    event TradeReleased(
        uint256 indexed tradeId,
        address indexed buyer,
        uint256 buyerAmount,
        uint256 feeAmount
    );
    event TradeRefunded(uint256 indexed tradeId, address indexed seller, uint256 amount);
    event TradeDisputed(uint256 indexed tradeId, address indexed openedBy);
    event DisputeResolved(
        uint256 indexed tradeId,
        address indexed recipient,
        uint256 recipientAmount,
        uint256 feeAmount
    );

    // ───────────────────────────── Errors ─────────────────────────────

    error ZeroAddress();
    error InvalidParties();
    error ZeroAmount();
    error InvalidDuration();
    error FeeTooHigh(uint256 feeBps, uint256 maxFeeBps);
    error TradeNotFound();
    error NotSeller();
    error NotBuyer();
    error NotTradeParty();
    error NotArbiter();
    error InvalidStatus(TradeStatus expected, TradeStatus actual);
    error CannotReleaseInStatus(TradeStatus actual);
    error DeadlinePassed();
    error DeadlineNotPassed();

    // ────────────────────────── Constructor ───────────────────────────

    /**
     * @param usdtAddress          Address of the USDT token contract.
     * @param arbiterAddress       Address of the neutral dispute arbiter.
     * @param initialFeeRecipient  Wallet that receives protocol fees.
     * @param initialFeeBps        Initial fee in basis points (0 to 200, where 200 = 2%).
     */
    constructor(
        address usdtAddress,
        address arbiterAddress,
        address initialFeeRecipient,
        uint256 initialFeeBps
    ) Ownable(msg.sender) {
        if (usdtAddress == address(0) || arbiterAddress == address(0)) {
            revert ZeroAddress();
        }
        usdt = IERC20(usdtAddress);
        arbiter = arbiterAddress;
        _setConfig(initialFeeRecipient, initialFeeBps);
    }

    // ───────────────────────── Owner Controls ─────────────────────────

    /**
     * @notice Updates the protocol fee wallet and fee rate for FUTURE trades only.
     *         Already-created trades keep the fee settings they started with.
     * @param newFeeRecipient New wallet to receive protocol fees.
     * @param newFeeBps       New fee in basis points (max 200 = 2%).
     */
    function updateConfig(address newFeeRecipient, uint256 newFeeBps) external onlyOwner {
        _setConfig(newFeeRecipient, newFeeBps);
    }

    // ─────────────────────── Core Trade Actions ───────────────────────

    /**
     * @notice Step 1: The seller starts a trade and locks USDT inside this escrow contract.
     * @dev    The seller must approve this contract to spend `amount` USDT first.
     * @param buyer         Wallet address of the buyer.
     * @param amount        Amount of USDT to lock (in smallest units; USDT uses 6 decimals).
     * @param paymentWindow Seconds the buyer has to mark their off-chain payment as sent.
     * @return tradeId      Unique ID assigned to the new trade.
     */
    function createTrade(
        address buyer,
        uint256 amount,
        uint256 paymentWindow
    ) external nonReentrant returns (uint256 tradeId) {
        if (buyer == address(0)) revert ZeroAddress();
        if (buyer == msg.sender || buyer == arbiter || msg.sender == arbiter) {
            revert InvalidParties();
        }
        if (amount == 0) revert ZeroAmount();
        if (paymentWindow == 0) revert InvalidDuration();

        tradeId = ++tradeCount;
        uint256 deadline = block.timestamp + paymentWindow;
        address snapshotFeeRecipient = feeRecipient;
        uint256 snapshotFeeBps = feeBps;

        _trades[tradeId] = Trade({
            seller: msg.sender,
            buyer: buyer,
            amount: amount,
            deadline: deadline,
            feeRecipient: snapshotFeeRecipient,
            feeBps: snapshotFeeBps,
            status: TradeStatus.AwaitingPayment
        });

        // Pull the seller's USDT into escrow. SafeERC20 handles non-standard tokens like real USDT.
        usdt.safeTransferFrom(msg.sender, address(this), amount);

        emit TradeCreated(
            tradeId,
            msg.sender,
            buyer,
            amount,
            deadline,
            snapshotFeeRecipient,
            snapshotFeeBps
        );
    }

    /**
     * @notice Step 2 (Normal path): The buyer confirms they sent the off-chain payment.
     *         Once marked, the seller can no longer auto-cancel on timeout.
     */
    function markPaymentSent(uint256 tradeId) external {
        Trade storage trade = _getExistingTrade(tradeId);

        if (msg.sender != trade.buyer) revert NotBuyer();
        if (trade.status != TradeStatus.AwaitingPayment) {
            revert InvalidStatus(TradeStatus.AwaitingPayment, trade.status);
        }
        if (block.timestamp > trade.deadline) revert DeadlinePassed();

        trade.status = TradeStatus.PaymentMarked;

        emit PaymentMarked(tradeId, msg.sender);
    }

    /**
     * @notice Step 3 (Happy path): The seller confirms payment arrived and releases USDT.
     *         The protocol fee is sent to the trade's feeRecipient; the rest goes to the buyer.
     */
    function release(uint256 tradeId) external nonReentrant {
        Trade storage trade = _getExistingTrade(tradeId);

        if (msg.sender != trade.seller) revert NotSeller();
        if (
            trade.status != TradeStatus.AwaitingPayment &&
            trade.status != TradeStatus.PaymentMarked
        ) {
            revert CannotReleaseInStatus(trade.status);
        }

        // Update state BEFORE moving money (prevents double-withdrawal attacks).
        trade.status = TradeStatus.Released;

        (uint256 buyerAmount, uint256 feeAmount) = _releaseWithFee(trade);

        emit TradeReleased(tradeId, trade.buyer, buyerAmount, feeAmount);
    }

    /**
     * @notice Timeout path: If the buyer did not mark payment sent before the deadline,
     *         the seller can cancel the trade and get 100% of their locked USDT back (no fee).
     */
    function cancelExpired(uint256 tradeId) external nonReentrant {
        Trade storage trade = _getExistingTrade(tradeId);

        if (msg.sender != trade.seller) revert NotSeller();
        if (trade.status != TradeStatus.AwaitingPayment) {
            revert InvalidStatus(TradeStatus.AwaitingPayment, trade.status);
        }
        if (block.timestamp <= trade.deadline) revert DeadlineNotPassed();

        trade.status = TradeStatus.Refunded;

        usdt.safeTransfer(trade.seller, trade.amount);

        emit TradeRefunded(tradeId, trade.seller, trade.amount);
    }

    /**
     * @notice Dispute path (step 1): Either buyer or seller freezes the trade so the
     *         arbiter can step in and review off-chain payment proof.
     */
    function openDispute(uint256 tradeId) external {
        Trade storage trade = _getExistingTrade(tradeId);

        if (msg.sender != trade.buyer && msg.sender != trade.seller) {
            revert NotTradeParty();
        }
        if (trade.status != TradeStatus.PaymentMarked) {
            revert InvalidStatus(TradeStatus.PaymentMarked, trade.status);
        }

        trade.status = TradeStatus.Disputed;

        emit TradeDisputed(tradeId, msg.sender);
    }

    /**
     * @notice Dispute path (step 2): Only the arbiter can resolve a disputed trade.
     * @param releaseToBuyer True pays the buyer (minus protocol fee); false refunds 100% to seller (no fee).
     */
    function resolveDispute(uint256 tradeId, bool releaseToBuyer) external nonReentrant {
        Trade storage trade = _getExistingTrade(tradeId);

        if (msg.sender != arbiter) revert NotArbiter();
        if (trade.status != TradeStatus.Disputed) {
            revert InvalidStatus(TradeStatus.Disputed, trade.status);
        }

        if (releaseToBuyer) {
            trade.status = TradeStatus.Released;
            (uint256 buyerAmount, uint256 feeAmount) = _releaseWithFee(trade);
            emit DisputeResolved(tradeId, trade.buyer, buyerAmount, feeAmount);
        } else {
            trade.status = TradeStatus.Refunded;
            usdt.safeTransfer(trade.seller, trade.amount);
            emit DisputeResolved(tradeId, trade.seller, trade.amount, 0);
        }
    }

    // ───────────────────────── View Functions ─────────────────────────

    /**
     * @notice Returns all stored details for a given trade ID.
     */
    function getTrade(uint256 tradeId) external view returns (Trade memory) {
        return _getExistingTrade(tradeId);
    }

    // ──────────────────────── Internal Helpers ────────────────────────

    function _setConfig(address newFeeRecipient, uint256 newFeeBps) internal {
        if (newFeeRecipient == address(0)) revert ZeroAddress();
        if (newFeeBps > MAX_FEE_BPS) revert FeeTooHigh(newFeeBps, MAX_FEE_BPS);

        feeRecipient = newFeeRecipient;
        feeBps = newFeeBps;

        emit ConfigUpdated(newFeeRecipient, newFeeBps);
    }

    function _releaseWithFee(Trade storage trade) internal returns (uint256 buyerAmount, uint256 feeAmount) {
        feeAmount = (trade.amount * trade.feeBps) / BPS_DENOMINATOR;
        buyerAmount = trade.amount - feeAmount;

        if (feeAmount > 0) {
            usdt.safeTransfer(trade.feeRecipient, feeAmount);
        }
        usdt.safeTransfer(trade.buyer, buyerAmount);
    }

    function _getExistingTrade(uint256 tradeId) internal view returns (Trade storage trade) {
        trade = _trades[tradeId];
        if (trade.status == TradeStatus.None) revert TradeNotFound();
    }
}
