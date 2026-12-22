# logistics-pod-mst
Blockchain-backed Logistics Proof of Delivery Platform on MST Mainnet (QR, Geofencing, IPFS, Solidity)

# Logistics Proof of Delivery (PoD) Platform

Blockchain-backed delivery verification combining dynamic QR codes, 50m GPS geofencing, off-chain IPFS/Pinata storage, and on-chain proof logging.

## Target Network
- **Network:** MST Blockchain Mainnet
- **Chain ID:** `4646` (`0x1226`)
- **RPC URL:** `https://mariorpc.mstblockchain.com`
- **Gas Token:** `MSTC`
- **Explorer:** `https://mstscan.com`
- **Docs:** `https://docs.mstchain.com`

## Repository Structure
- `contracts/DeliveryProof.sol` — Smart contract storing `orderIdHash`, `ipfsCid`, `gpsHash`, and `timestamp`
- `backend/README.md` — Express.js + PostgreSQL API plan
- `mobile/README.md` — React Native driver app plan
