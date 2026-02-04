// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract CertificateRegistry {

    // admin of the contract
    address public admin;

    constructor() {
        admin = msg.sender;
    }

    // certificate structure
    struct Certificate {
        string studentName;
        string course;
        address issuer;
        uint256 issueDate;
        string certHash;
    }

    // certId => Certificate
    mapping(string => Certificate) private certificates;

    // authorized issuers
    mapping(address => bool) public authorizedIssuers;

    // modifiers
    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    modifier onlyIssuer() {
        require(authorizedIssuers[msg.sender], "Not authorized issuer");
        _;
    }

    // add issuer (admin only)
    function addIssuer(address _issuer) public onlyAdmin {
        authorizedIssuers[_issuer] = true;
    }

    // issue certificate
    function issueCertificate(
        string memory _certId,
        string memory _studentName,
        string memory _course,
        string memory _certHash
    ) public onlyIssuer {

        require(certificates[_certId].issuer == address(0), "Certificate already exists");

        certificates[_certId] = Certificate(
            _studentName,
            _course,
            msg.sender,
            block.timestamp,
            _certHash
        );
    }

    // verify certificate
    function verifyCertificate(string memory _certId)
        public
        view
        returns (
            string memory,
            string memory,
            address,
            uint256,
            string memory
        )
    {
        Certificate memory cert = certificates[_certId];
        require(cert.issuer != address(0), "Certificate not found");

        return (
            cert.studentName,
            cert.course,
            cert.issuer,
            cert.issueDate,
            cert.certHash
        );
    }
}
