// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * CityPulseAuditTrail
 * --------------------
 * Bonus / stretch-goal contract for CityPulse.
 *
 * The hackathon prototype simulates this logic client-side with a SHA-256
 * hash-chain (see citypulse-prototype.html, Audit Ledger tab) so it works
 * with zero setup during judging. This contract is the "real" production
 * version: deploy it to a public testnet (Polygon Amoy / Ethereum Sepolia)
 * with Hardhat or Foundry if your team wants the on-chain version for
 * extra technical-depth points.
 *
 * Deploy quickstart:
 *   npm install --save-dev hardhat
 *   npx hardhat init
 *   // place this file in contracts/CityPulseAuditTrail.sol
 *   npx hardhat compile
 *   npx hardhat run scripts/deploy.js --network amoy
 *
 * Then call recordResolution() from your Node/Python backend with ethers.js
 * or web3.py whenever staff mark an issue resolved.
 */
contract CityPulseAuditTrail {
    struct ResolutionRecord {
        string issueId;
        string issueTitle;
        string department;
        address resolvedBy;
        uint256 timestamp;
    }

    ResolutionRecord[] private records;

    event IssueResolved(
        uint256 indexed recordIndex,
        string issueId,
        string department,
        address indexed resolvedBy,
        uint256 timestamp
    );

    /// @notice Append a tamper-evident record once a civic issue is resolved.
    /// @dev Anyone holding the staff wallet used by the municipal backend can
    ///      call this. For production, gate this behind an access-control
    ///      role (e.g. OpenZeppelin AccessControl) restricted to verified
    ///      municipal staff wallets.
    function recordResolution(
        string calldata issueId,
        string calldata issueTitle,
        string calldata department
    ) external returns (uint256) {
        records.push(ResolutionRecord({
            issueId: issueId,
            issueTitle: issueTitle,
            department: department,
            resolvedBy: msg.sender,
            timestamp: block.timestamp
        }));

        uint256 newIndex = records.length - 1;
        emit IssueResolved(newIndex, issueId, department, msg.sender, block.timestamp);
        return newIndex;
    }

    function getRecord(uint256 index) external view returns (ResolutionRecord memory) {
        require(index < records.length, "Record does not exist");
        return records[index];
    }

    function totalRecords() external view returns (uint256) {
        return records.length;
    }

    /// @notice Lets the public verify an issue was genuinely marked resolved
    ///         on-chain by checking events/logs for a given issueId off-chain,
    ///         or by scanning records here.
    function findByIssueId(string calldata issueId) external view returns (int256) {
        for (uint256 i = 0; i < records.length; i++) {
            if (keccak256(bytes(records[i].issueId)) == keccak256(bytes(issueId))) {
                return int256(i);
            }
        }
        return -1;
    }
}
