# Onchain Student Attendance System

An immutable, blockchain-based attendance tracking system designed for classrooms and laboratory environments. This system leverages the Stacks blockchain and Clarity smart contracts to ensure transparent, tamper-proof attendance records.

## Overview

The Onchain Student Attendance System provides educational institutions with a decentralized solution for tracking student attendance. By storing attendance data on the blockchain, the system ensures data integrity, transparency, and immutability—critical requirements for academic record-keeping.

## Problem Statement

Traditional attendance systems face several challenges:
- **Data Manipulation**: Centralized databases can be altered or corrupted
- **Lack of Transparency**: Students and administrators have limited visibility into attendance records
- **Verification Issues**: Difficult to prove attendance authenticity
- **Single Point of Failure**: System downtime can prevent attendance recording

This blockchain-based solution addresses these challenges by creating an immutable, transparent, and always-available attendance tracking system.

## Features

### Core Functionality
- **Immutable Records**: All attendance data is permanently recorded on the blockchain
- **Daily Tracking**: Records attendance per course per day
- **Decentralized Identity Verification**: Validates student presence using decentralized identifiers
- **Transparent Access**: Students and administrators can verify attendance records
- **Tamper-Proof**: Once recorded, attendance data cannot be modified or deleted

### Smart Contracts

#### 1. Attendance Registry
The attendance registry contract manages all attendance data for courses and students.

**Key Features:**
- Store daily attendance records per course
- Track attendance history for individual students
- Generate attendance statistics and reports
- Course management functionality
- Multi-day attendance tracking

#### 2. Identity Checker
The identity checker contract validates student identity and presence.

**Key Features:**
- Validate student decentralized IDs
- Verify student enrollment status
- Prevent duplicate attendance entries
- Identity authentication mechanisms
- Access control for authorized personnel

## Architecture

### Smart Contract Design
```
┌─────────────────────────────────────┐
│   Attendance Registry Contract      │
│  - Store attendance records         │
│  - Manage course data               │
│  - Generate reports                 │
└─────────────────────────────────────┘
                 │
                 │ validates with
                 ▼
┌─────────────────────────────────────┐
│   Identity Checker Contract         │
│  - Verify student identity          │
│  - Check enrollment status          │
│  - Prevent duplicates               │
└─────────────────────────────────────┘
```

## Use Cases

### For Educational Institutions
- Track student attendance across multiple courses
- Generate attendance reports for academic records
- Verify student participation for accreditation
- Maintain transparent records for auditing

### For Students
- Verify personal attendance records
- Provide proof of attendance when needed
- Access transparent attendance history
- Contest discrepancies with verifiable data

### For Administrators
- Monitor attendance patterns across courses
- Generate institution-wide attendance statistics
- Ensure compliance with attendance policies
- Maintain audit trails for regulatory requirements

## Technical Stack

- **Blockchain**: Stacks Blockchain
- **Smart Contract Language**: Clarity
- **Development Framework**: Clarinet
- **Testing**: Clarinet Testing Framework

## Getting Started

### Prerequisites
- Clarinet CLI installed
- Node.js and npm
- Git

### Installation

1. Clone the repository:
```bash
git clone https://github.com/kolaedmund667/onchain-student-attendance-system.git
cd onchain-student-attendance-system
```

2. Install dependencies:
```bash
npm install
```

3. Check contract syntax:
```bash
clarinet check
```

4. Run tests:
```bash
clarinet test
```

## Contract Development

### Running Tests
```bash
clarinet test
```

### Checking Contract Syntax
```bash
clarinet check
```

### Deploying Contracts
```bash
clarinet deploy
```

## Data Privacy

While blockchain data is transparent, the system is designed with privacy considerations:
- Personal identifiable information is stored off-chain
- Only hashed identifiers are stored on-chain
- Access controls limit who can mark attendance
- Students can control visibility of their records

## Future Enhancements

- Integration with student information systems
- Mobile application for attendance marking
- Biometric verification integration
- Analytics dashboard for attendance patterns
- Multi-institution support
- Token-based incentives for good attendance

## Contributing

Contributions are welcome! Please follow these steps:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

MIT License

## Contact

For questions or support, please open an issue in the GitHub repository.

## Acknowledgments

Built with Clarinet and deployed on the Stacks blockchain for immutable, transparent attendance tracking in educational environments.
