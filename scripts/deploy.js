const hre = require("hardhat");

async function main() {
  const CourseEnrollment = await hre.ethers.getContractFactory("CourseEnrollment");
  const course = await CourseEnrollment.deploy("Curso Blockchain", 3); // Nome do curso e número de vagas

  await course.waitForDeployment();

  console.log("Contrato implantado em:", await course.getAddress());
  console.log("Nome do curso:", await course.courseName());
  console.log("Máximo de vagas:", (await course.maxSeats()).toString());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
