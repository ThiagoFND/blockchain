# 📘 CourseEnrollment – Smart Contract Enrollment System

## 📌 Project Overview
The **CourseEnrollment** project demonstrates a minimal and secure smart contract for managing student enrollment in a course using **Solidity** and **Hardhat**. It is designed strictly for **academic and demonstrational purposes**, focusing on blockchain fundamentals such as immutable registration, access control, and transactional validation.

This documentation provides a professional explanation of the system architecture, development process, execution flow, and validation instances performed on a simulated blockchain.

---

## 🎯 Objectives

The smart contract was developed to:

✔ Register the **course name**  
✔ Define the **maximum number of enrollment slots**  
✔ Allow students to enroll using their wallet address  
✔ Prevent additional enrollments once capacity is reached  
✔ Ensure that each wallet can only register **once**  
✔ Deploy and validate usage on a local blockchain (Hardhat Node)

> 💡 No fees or payments are required for enrollment. The project is purely instructional.

---

## 🧠 Conceptual Summary

| Feature | Description |
|--------|-------------|
| **Course setup** | Defined once at deployment |
| **Seats limitation** | Total number of students is strictly controlled |
| **One-time enrollment** | Each address can enroll only once |
| **Blockchain-based storage** | All data stored on-chain, immutable |
| **Error handling** | Enrollment blocked automatically when full |
| **Validation** | Executed via manual interaction in Hardhat Console |

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Solidity** | Smart contract programming |
| **Hardhat** | Blockchain simulation, development framework |
| **Ethers.js (via Hardhat Toolbox)** | Interaction with the contract |
| **Node.js** | Package and dependency management |
| **JavaScript** | Deployment process |
| **Blockchain Local Node** | (Hardhat Network) used for testing |

---

## 📂 Project Structure (Conceptual)

solidity/
├── contracts/ → Smart Contract
├── scripts/ → Deployment script
├── test/ → Reserved for automated tests
├── hardhat.config.js → Framework settings
└── node_modules/ → Dependencies


---

## 🚀 Development Workflow

### 📍 1. Environment Setup
- Created Node.js project
- Installed Hardhat and compatible dependencies
- Initialized Hardhat with JavaScript configuration

### 📍 2. Contract Creation
- Implemented course enrollment system using Solidity
- Added validation rules for maximum seats and duplicated enrollments

### 📍 3. Compilation
- Successfully compiled with Hardhat
- ABI and bytecode generated without warnings

### 📍 4. Blockchain Simulation
- Launched Hardhat Node to run a local Ethereum network
- Generated default accounts for testing

### 📍 5. Deployment
- Deployed the contract on the local blockchain using a deployment script

### 📍 6. Manual Validation
Used **Hardhat Console** to simulate registration of:
- ✔ Alice  
- ✔ Bob  
- ✔ Charlie  

Upon reaching the maximum limit of **3 students**, registration of an additional address resulted in a **reverted transaction**, confirming correct rule enforcement.

---

## 🔬 Key Validation Observations

| Scenario | Result |
|----------|--------|
| First three registrations | ✔ Successfully registered |
| Attempt to enroll a fourth student | ❌ Rejected – *limit reached* |
| Re-registration using same wallet | ❌ Rejected – *already enrolled* |
| Retrieval of course data | ✔ Correct output |
| Count of enrolled students | ✔ Returned expected number |

---

## 📈 Future Improvements (Optional)

| Enhancement | Description |
|-------------|-------------|
| Multiple course support | Manage more than one course per contract |
| Enrollment management | Option to close registrations |
| NFT certificate | Issue completion tokens |
| Owner-level actions | Withdrawal and data management |
| Automated testing | Mocha/Chai-based test suite |
| Deployment on testnet | Sepolia or another public testnet |

---

## 📦 Recommended Commit Message

docs: add professional README for CourseEnrollment Smart Contract


---

## 📄 License

This project is distributed under the **MIT License** and is intended for **educational purposes only**.

---

## 📝 Final Notes

- The project is **fully validated in a local Hardhat environment**
- All requirements from the original proposal were correctly implemented
- No financial logic or registration fee was added, by design
- The full visual documentation (HTML + CSS) is prepared for **high-fidelity PDF export**

📌 *For an English version of the documentation or clickable documentation website format, feel free to request.*
