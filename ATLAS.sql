-- =========================================================
-- ATLAS: FITNESS AND NUTRITION MANAGEMENT SYSTEM
-- =========================================================

-- 1. USER
CREATE DATABASE IF NOT EXISTS ATLAS;

USE ATLAS;

CREATE TABLE IF NOT EXISTS `USER` (
    User_ID INT NOT NULL AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(255) NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Date_of_Birth DATE NOT NULL,
    Gender VARCHAR(20),
    Activity_Level VARCHAR(30),

    PRIMARY KEY (User_ID),
    UNIQUE (Email)
);


-- 2. PROGRAM
CREATE TABLE IF NOT EXISTS PROGRAM (
    Program_ID INT NOT NULL AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Description TEXT,
    Type VARCHAR(30) NOT NULL,
    Duration INT,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    Creator_ID INT,

    PRIMARY KEY (Program_ID),

    CONSTRAINT fk_program_creator
        FOREIGN KEY (Creator_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CHECK (Duration IS NULL OR Duration > 0)
);


-- 3. WORKOUT
CREATE TABLE IF NOT EXISTS WORKOUT (
    Workout_ID INT NOT NULL AUTO_INCREMENT,
    Program_ID INT NOT NULL,
    Workout_Name VARCHAR(100) NOT NULL,
    Week_Number INT NOT NULL,
    Day_Number INT NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Pending',

    PRIMARY KEY (Workout_ID),

    CONSTRAINT fk_workout_program
        FOREIGN KEY (Program_ID)
        REFERENCES PROGRAM (Program_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Week_Number > 0),
    CHECK (Day_Number > 0)
);



-- 4. EXERCISE
CREATE TABLE IF NOT EXISTS EXERCISE (
    Exercise_ID INT NOT NULL AUTO_INCREMENT,
    Exercise_Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Biomechanics TEXT,

    PRIMARY KEY (Exercise_ID)
);


-- 5. MUSCLE
CREATE TABLE IF NOT EXISTS MUSCLE (
    Muscle_ID INT NOT NULL AUTO_INCREMENT,
    Muscle_Name VARCHAR(100) NOT NULL,
    Description TEXT,

    PRIMARY KEY (Muscle_ID),
    UNIQUE (Muscle_Name)
);


-- 6. EQUIPMENT
CREATE TABLE IF NOT EXISTS EQUIPMENT (
    Equipment_ID INT NOT NULL AUTO_INCREMENT,
    Equipment_Name VARCHAR(100) NOT NULL UNIQUE,
    Equipment_Type VARCHAR(50),
    Description TEXT,

    PRIMARY KEY (Equipment_ID)
);

-- 7. PERFORMANCE
CREATE TABLE IF NOT EXISTS PERFORMANCE (
    Performance_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Workout_ID INT NOT NULL,
    Exercise_ID INT NOT NULL,
    Date DATE NOT NULL,
    Sets INT,
    Reps INT,
    Weight DECIMAL(7,2),
    Duration INT,
    Distance DECIMAL(8,2),
    Status VARCHAR(20) NOT NULL DEFAULT 'Completed',

    PRIMARY KEY (Performance_ID),

    CONSTRAINT fk_performance_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_performance_workout
        FOREIGN KEY (Workout_ID)
        REFERENCES WORKOUT (Workout_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_performance_exercise
        FOREIGN KEY (Exercise_ID)
        REFERENCES EXERCISE (Exercise_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Sets IS NULL OR Sets >= 0),
    CHECK (Reps IS NULL OR Reps >= 0),
    CHECK (Weight IS NULL OR Weight >= 0),
    CHECK (Duration IS NULL OR Duration >= 0),
    CHECK (Distance IS NULL OR Distance >= 0)
);


-- 8. FITNESS_GOAL
CREATE TABLE IF NOT EXISTS FITNESS_GOAL (
    Goal_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Goal_Type VARCHAR(50) NOT NULL,
    Target_Value DECIMAL(10,2) NOT NULL,
    Target_Unit VARCHAR(30),
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    PRIMARY KEY (Goal_ID),

    CONSTRAINT fk_fitness_goal_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Target_Value >= 0),
    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);


-- 9. BODY_MEASUREMENT
CREATE TABLE IF NOT EXISTS BODY_MEASUREMENT (
    Measurement_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Date DATE NOT NULL,
    Height DECIMAL(5,2),
    Weight DECIMAL(6,2),
    Arm DECIMAL(5,2),
    Chest DECIMAL(5,2),
    Thigh DECIMAL(5,2),
    Other_Measurements TEXT,

    PRIMARY KEY (Measurement_ID),

    CONSTRAINT fk_measurement_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Height IS NULL OR Height > 0),
    CHECK (Weight IS NULL OR Weight > 0),
    CHECK (Arm IS NULL OR Arm > 0),
    CHECK (Chest IS NULL OR Chest > 0),
    CHECK (Thigh IS NULL OR Thigh > 0)
);


-- 10. MEAL_PLAN
CREATE TABLE IF NOT EXISTS MEAL_PLAN (
    MealPlan_ID INT NOT NULL AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    Description TEXT,
    Duration INT,
    Type VARCHAR(20) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',
    Creator_ID INT,

    PRIMARY KEY (MealPlan_ID),

    CONSTRAINT fk_meal_plan_creator
        FOREIGN KEY (Creator_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CHECK (Duration IS NULL OR Duration > 0),
    CHECK (Status IN ('Active', 'Inactive', 'Archived'))
);


-- 11. MEAL_LOG
CREATE TABLE IF NOT EXISTS MEAL_LOG (
    MealLog_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Date DATE NOT NULL,
    Meal_Name VARCHAR(100) NOT NULL,
    Calories DECIMAL(8,2) NOT NULL DEFAULT 0,
    Protein DECIMAL(7,2) NOT NULL DEFAULT 0,
    Carbohydrates DECIMAL(7,2) NOT NULL DEFAULT 0,
    Fat DECIMAL(7,2) NOT NULL DEFAULT 0,

    PRIMARY KEY (MealLog_ID),

    CONSTRAINT fk_meal_log_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Calories >= 0),
    CHECK (Protein >= 0),
    CHECK (Carbohydrates >= 0),
    CHECK (Fat >= 0)
) ENGINE=InnoDB;


-- 12. NUTRITION_GOAL
CREATE TABLE IF NOT EXISTS NUTRITION_GOAL (
    NutritionGoal_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Daily_Calories DECIMAL(8,2) NOT NULL,
    Protein_Target DECIMAL(7,2) NOT NULL,
    Carbohydrate_Target DECIMAL(7,2) NOT NULL,
    Fat_Target DECIMAL(7,2) NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    PRIMARY KEY (NutritionGoal_ID),

    CONSTRAINT fk_nutrition_goal_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Daily_Calories >= 0),
    CHECK (Protein_Target >= 0),
    CHECK (Carbohydrate_Target >= 0),
    CHECK (Fat_Target >= 0),
    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);


-- 13. POST
CREATE TABLE IF NOT EXISTS POST (
    Post_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Title VARCHAR(150) NOT NULL,
    Subtitle VARCHAR(255),
    Text_Content TEXT,
    Image VARCHAR(500),

    PRIMARY KEY (Post_ID),

    CONSTRAINT fk_post_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


-- 14. MEMBERSHIP_PLAN
CREATE TABLE IF NOT EXISTS MEMBERSHIP_PLAN (
    MembershipPlan_ID INT NOT NULL AUTO_INCREMENT,
    Plan_Name VARCHAR(100) NOT NULL,
    Description TEXT,
    Features TEXT,

    PRIMARY KEY (MembershipPlan_ID),
    UNIQUE (Plan_Name)
);


-- 15. USER_PROGRAM
CREATE TABLE IF NOT EXISTS USER_PROGRAM (
    UserProgram_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    Program_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    PRIMARY KEY (UserProgram_ID),

    CONSTRAINT fk_user_program_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_user_program_program
        FOREIGN KEY (Program_ID)
        REFERENCES PROGRAM (Program_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);


-- 16. WORKOUT_EXERCISE
CREATE TABLE IF NOT EXISTS WORKOUT_EXERCISE (
    WorkoutExercise_ID INT NOT NULL AUTO_INCREMENT,
    Workout_ID INT NOT NULL,
    Exercise_ID INT NOT NULL,
    Exercise_Order INT NOT NULL DEFAULT 1,
    Target_Sets INT,
    Target_Reps INT,

    PRIMARY KEY (WorkoutExercise_ID),
    UNIQUE (Workout_ID, Exercise_ID),

    CONSTRAINT fk_workout_exercise_workout
        FOREIGN KEY (Workout_ID)
        REFERENCES WORKOUT (Workout_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_workout_exercise_exercise
        FOREIGN KEY (Exercise_ID)
        REFERENCES EXERCISE (Exercise_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (Exercise_Order > 0),
    CHECK (Target_Sets IS NULL OR Target_Sets >= 0),
    CHECK (Target_Reps IS NULL OR Target_Reps >= 0)
);


-- 17. EXERCISE_MUSCLE
CREATE TABLE IF NOT EXISTS EXERCISE_MUSCLE (
    Exercise_ID INT NOT NULL,
    Muscle_ID INT NOT NULL,
    Muscle_Role VARCHAR(20) NOT NULL DEFAULT 'Primary',

    PRIMARY KEY (Exercise_ID, Muscle_ID),

    CONSTRAINT fk_exercise_muscle_exercise
        FOREIGN KEY (Exercise_ID)
        REFERENCES EXERCISE (Exercise_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_exercise_muscle_muscle
        FOREIGN KEY (Muscle_ID)
        REFERENCES MUSCLE (Muscle_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
        
    CONSTRAINT chk_muscle_role
	CHECK (Muscle_Role IN ('Primary', 'Secondary'))
);


-- 18. EXERCISE_EQUIPMENT
CREATE TABLE IF NOT EXISTS EXERCISE_EQUIPMENT (
    Exercise_ID INT NOT NULL,
    Equipment_ID INT NOT NULL,

    PRIMARY KEY (Exercise_ID, Equipment_ID),

    CONSTRAINT fk_exercise_equipment_exercise
        FOREIGN KEY (Exercise_ID)
        REFERENCES EXERCISE (Exercise_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_exercise_equipment_equipment
        FOREIGN KEY (Equipment_ID)
        REFERENCES EQUIPMENT (Equipment_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- 19. USER_MEAL_PLAN
CREATE TABLE IF NOT EXISTS USER_MEAL_PLAN (
    UserMealPlan_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    MealPlan_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    PRIMARY KEY (UserMealPlan_ID),

    CONSTRAINT fk_ump_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_ump_meal
        FOREIGN KEY (MealPlan_ID)
        REFERENCES MEAL_PLAN (MealPlan_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (End_Date IS NULL OR End_Date >= Start_Date),
    CHECK (Status IN ('Active', 'Completed', 'Stopped', 'Cancelled'))
);


-- 20. POST_LIKE
CREATE TABLE IF NOT EXISTS POST_LIKE (
    User_ID INT NOT NULL,
    Post_ID INT NOT NULL,
    Liked_At DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (User_ID, Post_ID),

    CONSTRAINT fk_post_like_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_post_like_post
        FOREIGN KEY (Post_ID)
        REFERENCES POST (Post_ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- 21. USER_MEMBERSHIP
CREATE TABLE IF NOT EXISTS USER_MEMBERSHIP (
    UserMembership_ID INT NOT NULL AUTO_INCREMENT,
    User_ID INT NOT NULL,
    MembershipPlan_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    PRIMARY KEY (UserMembership_ID),

    CONSTRAINT fk_user_membership_user
        FOREIGN KEY (User_ID)
        REFERENCES `USER` (User_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_user_membership_plan
        FOREIGN KEY (MembershipPlan_ID)
        REFERENCES MEMBERSHIP_PLAN (MembershipPlan_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CHECK (End_Date IS NULL OR End_Date >= Start_Date)
);


SHOW TABLES;