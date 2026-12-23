const pool = require("./database");
const users = require("./users");
const courses = require("./courses");
const module = require("./modules");

async function main() {
    try {
        console.log("All Users");
        console.table(await users.getAllUsers());

        console.log("User By ID");
        console.log(await users.getUserById(1));

        console.log("User By Email");
        console.log(await users.getUserByEmail("amit@example.com"));

        console.log("All Courses");
        console.table(await courses.getAllCourses());

        console.log("Course By ID");
        console.log(await courses.getCourseById(1));

        console.log("Completed Courses");
        console.table(await courses.getCoursesByStatus("completed"));

        console.log("All Modules");
        console.table(await modules.getAllModules());

        console.log("Module By ID");
        console.log(await modules.getModuleById(1));

        console.log("Modules By Course");
        console.table(await modules.getModulesByCourse(1));

        // Uncomment individual lines to test other functions.

        // console.log(await users.createUser("Test", "test@example.com",
        //     "demo123", "9876543210", "Student", "student"));

        // console.log(await users.updateUser(1, "Amit", "9876543210", "Manager"));
        // console.log(await users.updateUserStatus(1, "inactive"));
        // console.log(await users.deleteUser(1));

        // console.log(await courses.createCourse("Python", "Basics",
        //     "2026-01-01", "2026-03-01", 80));

        // console.log(await courses.updateCourse(1, "JavaScript", "JS Basics",
        //     "2026-01-01", "2026-02-28", 90));

        // console.log(await courses.updateCourseStatus(1, "completed"));
        // console.log(await courses.deleteCourse(1));

        // console.log(await modules.createModule(1, "Arrays", "Array basics", 10));
        // console.log(await modules.updateModule(1, "Variables", "JS variables", 12));
        // console.log(await modules.updateModuleStatus(1, "inactive"));
        // console.log(await modules.deleteModule(1));

    } catch (error) {
        console.error("Error:", error.message);
    } finally {
        await pool.end();
    }
}

main();