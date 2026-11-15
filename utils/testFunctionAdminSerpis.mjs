import AdminService from "../services/adminService.mjs";

async function run() {
  try {
    console.log("Testing...");
    const result = await AdminService.getAllBorrowTransactions(10, 0, {});
    console.log("Success! Found rows:", result.data.length);
  } catch(e) {
    console.error("FAILED!", e);
  } finally {
    process.exit(0);
  }
}
run();
