// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DeliveryProof {
    struct Proof {
        bytes32 orderIdHash;
        string ipfsCid;
        bytes32 gpsHash;
        uint256 timestamp;
        address submitter;
        bool exists;
    }

    mapping(bytes32 => Proof) private proofs;

    event ProofRecorded(
        bytes32 indexed orderIdHash,
        string ipfsCid,
        bytes32 gpsHash,
        uint256 timestamp,
        address indexed submitter
    );

    function recordProof(
        bytes32 orderIdHash,
        string calldata ipfsCid,
        bytes32 gpsHash
    ) external {
        require(!proofs[orderIdHash].exists, "Proof already recorded");
        proofs[orderIdHash] = Proof({
            orderIdHash: orderIdHash,
            ipfsCid: ipfsCid,
            gpsHash: gpsHash,
            timestamp: block.timestamp,
            submitter: msg.sender,
            exists: true
        });

        emit ProofRecorded(orderIdHash, ipfsCid, gpsHash, block.timestamp, msg.sender);
    }

    function getProof(bytes32 orderIdHash) external view returns (Proof memory) {
        require(proofs[orderIdHash].exists, "Proof not found");
        return proofs[orderIdHash];
    }
}
