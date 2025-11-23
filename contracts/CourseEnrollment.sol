// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract CourseEnrollment {
    string public courseName;
    uint public maxSeats;
    address public owner;

    struct Student {
        string name;
        address wallet;
    }

    Student[] public students;
    mapping(address => bool) public isEnrolled;

    event StudentEnrolled(string name, address wallet);
    event CourseCreated(string name, uint maxSeats);

    modifier onlyOwner() {
        require(msg.sender == owner, "Somente o dono pode executar");
        _;
    }

    constructor(string memory _courseName, uint _maxSeats) {
        require(_maxSeats > 0, "Numero de vagas invalido");
        owner = msg.sender;
        courseName = _courseName;
        maxSeats = _maxSeats;
        emit CourseCreated(_courseName, _maxSeats);
    }

    function enroll(string memory _name) public {
        require(students.length < maxSeats, "Limite de vagas atingido");
        require(!isEnrolled[msg.sender], "Aluno ja inscrito");

        students.push(Student(_name, msg.sender));
        isEnrolled[msg.sender] = true;

        emit StudentEnrolled(_name, msg.sender);
    }

    function getNumberOfStudents() public view returns (uint) {
        return students.length;
    }

    function getStudent(uint index) public view returns (string memory, address) {
        require(index < students.length, "Indice invalido");
        Student memory s = students[index];
        return (s.name, s.wallet);
    }
}
