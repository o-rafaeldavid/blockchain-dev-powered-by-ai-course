# Blockchain Dev — Powered by AI Course

This repository contains the code I wrote while following the blockchain and smart contract development course by **Patrick Collins** from **[Cyfrin Updraft](https://updraft.cyfrin.io)**.

Everything here is material I learned in the course. I wrote the exercises myself while following along with the lessons.

- 🎥 **Course, Sections 0 to 6 (YouTube):** https://www.youtube.com/watch?v=umepbfKp5rI
- 🎥 **Course, Sections 7 to 11 (YouTube):** https://www.youtube.com/watch?v=sas02qSFZ74
- 📦 **Official course repository:** https://github.com/Cyfrin/foundry-full-course-cu
- 🎓 **Cyfrin Updraft:** https://updraft.cyfrin.io

The folder names match the sections in the [official repository](https://github.com/Cyfrin/foundry-full-course-cu).

---

## Structure

### `Solidity 101 - Section 1 and 2/` (Remix)
- **`SimpleStorage.sol`**: first contract, covering types, functions, structs, arrays and mappings.
- **`StorageFactory.sol`**: deploying contracts from another contract and interacting with them.
- **`AddFiveStorage.sol`**: inheritance and `override`.

### `Solidity 101 - Section 3/` (Remix)
- **`FundMe.sol`**: a crowdfunding contract with a minimum USD amount, `onlyOwner`, `withdraw` and custom errors (for gas efficiency).
- **`PriceConverter.sol`**: a library that reads the ETH/USD price from a Chainlink Price Feed on Sepolia.
- **`SafeMathTester.sol`**: overflow/underflow before and after Solidity 0.8 (`unchecked`).
- **`FallbackExample.sol`**: the difference between `receive` and `fallback`.

### `Foundry Fundamentals - Section 1, 2 and 3/` (Foundry)
- A Foundry project with `SimpleStorage` (`src/`) and a deploy script (`script/DeploySimpleStorage.s.sol`).
- Local deployment with **Anvil** and interaction through `cast send` / `cast call`.
- Key management with an **encrypted keystore** (`cast wallet import`) instead of plain-text private keys.
- Deployment to **Sepolia** and contract verification on Etherscan:
  [`0x594b5b54570ee06836cf6f0b35ee400a1e642971`](https://sepolia.etherscan.io/address/0x594b5b54570ee06836cf6f0b35ee400a1e642971)

### `Foundry Fundamentals - Section 1, 2 and 3/low-level-front/html-fund-me-cu/` (sample front-end)
A minimal front-end for the `FundMe` contract, written in plain HTML and JavaScript with [ethers v6](https://docs.ethers.org/v6/). It has no framework and no build step.

**This is not my code.** It is the sample front-end used in the course, taken from Cyfrin's repository: https://github.com/Cyfrin/html-fund-me-cu. I keep it here because it shows, in a few lines, how a website talks to a smart contract. That makes it useful for anyone learning how contract interaction is built:

- **`index.js`**: connects to MetaMask (`eth_requestAccounts`), creates an `ethers.BrowserProvider` and a `signer`, and calls the contract through `new ethers.Contract(address, abi, signer)`. It covers `fund` (sending ETH with `value`), `withdraw` and reading the contract balance.
- **`constants.js`**: the contract address and ABI. This is the only file I changed: the ABI is generated from my own `FundMe` build (`forge inspect FundMe abi --json`), and the address is my local Anvil deployment.
- **`index.html`**: the buttons and the input field.

To try it locally:
1. Start `anvil` and deploy `FundMe` (`make deploy` in `foundry/`).
2. Point MetaMask to the Anvil network (`http://127.0.0.1:8545`, chain ID `31337`) and import one of Anvil's test accounts.
3. Serve the folder over HTTP, for example with `python -m http.server` or the VS Code Live Server extension. Opening `index.html` directly with `file://` does not work, because the page uses ES modules.

### `Foundry Fundamentals - Section 1–4/foundry - section 4 - Lottery Contract/chainlink-cre/` (not covered in the course)
The course uses **Chainlink Automation** (formerly **Chainlink Keepers**) to trigger the raffle automatically. Chainlink has since [deprecated it](https://docs.chain.link/cre/reference/cla-migration-ts) and recommends the **Chainlink Runtime Environment (CRE)** as its replacement, so I had to learn CRE separately.

With CRE, the schedule lives in a *workflow*: a small TypeScript (or Go) program that runs on Chainlink's network. The goal here is a workflow with a cron trigger that runs the raffle. This is still in progress: for now the folder contains the practice workflow from the CRE tutorial.

- 🎥 **CRE video I followed (YouTube):** https://www.youtube.com/watch?v=6NBWcITo7l4
- 📖 **CRE documentation:** https://docs.chain.link/cre

### `skills/solidity-gas-optimization/`
Notes and references on gas optimization techniques in Solidity.

---

## Running the Foundry project

```bash
# clone with submodules (forge-std)
git clone --recurse-submodules <this-repo-url>
cd "Foundry Fundamentals - Section 1, 2 and 3"

forge build

# terminal 1
anvil

# terminal 2
cp .env.example .env   # fill in RPC_URL, etc.
source .env
forge script script/DeploySimpleStorage.s.sol --rpc-url $RPC_URL --account <account> --sender <address> --broadcast
```

---

## Credits

All credit for the content and teaching material goes to **Patrick Collins** and the **[Cyfrin](https://www.cyfrin.io)** team. This repository is just my personal learning log.
