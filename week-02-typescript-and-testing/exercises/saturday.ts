// Week 2 · Saturday
// Task: Load properties from a JSON file using fs/promises and async/await.
// Write your solution below, run it, then commit and push.
// import { readFile } from "fs/promises";

// const getProperties = async () => {
//   try {
//     const data = await readFile(
//       "/home/mighty/Documents/web/property-statistics-app/property-statistics/src/properties.json",
//       "utf-8",
//     );
//     const properties = JSON.parse(data);
//     return properties;
//   } catch (error) {
//     console.error("Failed to read properties", error);
//     throw error;
//   }
// };
// const properties = await getProperties();
// console.log("number of properties", properties);
// console.log(properties);

// NOTE: This solution is run in typeScript-practise/hello-world/src/index.ts file because typeScript was already set up on the folder Also i create a properties.json file in the properties-statistics project because my initails attempt was reading the data.ts file which when i try to parse throws an error.

// When the file path is wrong, the error log is shown and then thrown error is shown too at the terminal.
