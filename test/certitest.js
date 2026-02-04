const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("CertificateRegistry", function () {
  let contract;
  let admin, issuer, user;

  beforeEach(async function () {
    [admin, issuer, user] = await ethers.getSigners();

    const Contract = await ethers.getContractFactory("CertificateRegistry");
    contract = await Contract.deploy();
    await contract.deployed();
  });

  it("should set admin correctly", async function () {
    expect(await contract.admin()).to.equal(admin.address);
  });

  it("admin can add issuer", async function () {
    await contract.addIssuer(issuer.address);
    expect(await contract.authorizedIssuers(issuer.address)).to.equal(true);
  });

  it("issuer can issue certificate", async function () {
    await contract.addIssuer(issuer.address);

    await contract.connect(issuer).issueCertificate(
      "CERT001",
      "Alice",
      "Blockchain",
      "hash123"
    );

    const cert = await contract.verifyCertificate("CERT001");
    expect(cert[0]).to.equal("Alice");
    expect(cert[1]).to.equal("Blockchain");
  });

  it("non-issuer cannot issue certificate", async function () {
    await expect(
      contract.issueCertificate(
        "CERT002",
        "Bob",
        "Web3",
        "hash456"
      )
    ).to.be.revertedWith("Not authorized issuer");
  });
});
