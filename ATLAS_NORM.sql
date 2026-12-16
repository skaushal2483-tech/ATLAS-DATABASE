-- =====================================================
-- ATLAS FITNESS AND NUTRITION PLATFORM
-- NORMALIZATION DEMONSTRATION
--
-- This file demonstrates the normalization process
-- from the original universal relation to the final
-- normalized relational schema.
-- =====================================================

CREATE DATABASE ATLAS_NORMALIZATION_DEMO;


USE ATLAS_NORMALIZATION_DEMO;


SELECT DATABASE();


CREATE TABLE ATLAS_UNIVERSAL (

    -- USER
    User_ID INT,
    User_Name VARCHAR(100),
    User_Email VARCHAR(150),
    User_Password VARCHAR(255),
    User_Date_of_Birth DATE,
    User_Gender VARCHAR(20),
    User_Activity_Level VARCHAR(50),

    -- PROGRAM
    Program_ID INT,
    Program_Title VARCHAR(150),
    Program_Description TEXT,
    Program_Type VARCHAR(50),
    Program_Duration INT,
    Program_Status VARCHAR(30),
    Program_Creator_ID INT,

    -- WORKOUT
    Workout_ID INT,
    Workout_Program_ID INT,
    Workout_Name VARCHAR(150),
    Week_Number INT,
    Day_Number INT,
    Workout_Status VARCHAR(30),

    -- EXERCISE
    Exercise_ID INT,
    Exercise_Name VARCHAR(150),
    Exercise_Description TEXT,
    Biomechanics TEXT,

    -- PERFORMANCE
    Performance_ID INT,
    Performance_User_ID INT,
    Performance_Workout_ID INT,
    Performance_Exercise_ID INT,
    Performance_Date DATE,
    Sets INT,
    Reps INT,
    Weight DECIMAL(8,2),
    Duration INT,
    Distance DECIMAL(8,2),
    Performance_Status VARCHAR(30),

    -- MUSCLE
    Muscle_ID INT,
    Muscle_Name VARCHAR(100),
    Muscle_Description TEXT,

    -- EQUIPMENT
    Equipment_ID INT,
    Equipment_Name VARCHAR(100),
    Equipment_Type VARCHAR(50),
    Equipment_Description TEXT,

    -- FITNESS GOAL
    Goal_ID INT,
    FitnessGoal_User_ID INT,
    Goal_Type VARCHAR(50),
    Target_Value DECIMAL(10,2),
    Target_Unit VARCHAR(30),
    Goal_Start_Date DATE,
    Goal_End_Date DATE,
    Goal_Status VARCHAR(30),

    -- BODY MEASUREMENT
    Measurement_ID INT,
    Measurement_User_ID INT,
    Measurement_Date DATE,
    Height DECIMAL(6,2),
    Body_Weight DECIMAL(8,2),
    Arm DECIMAL(6,2),
    Chest DECIMAL(6,2),
    Thigh DECIMAL(6,2),
    Other_Measurements TEXT,

    -- MEAL PLAN
    MealPlan_ID INT,
    MealPlan_Title VARCHAR(150),
    MealPlan_Description TEXT,
    MealPlan_Duration INT,
    MealPlan_Type VARCHAR(50),
    MealPlan_Status VARCHAR(30),
    MealPlan_Creator_ID INT,

    -- MEAL LOG
    MealLog_ID INT,
    MealLog_User_ID INT,
    MealLog_Date DATE,
    Meal_Name VARCHAR(100),
    Calories DECIMAL(8,2),
    Protein DECIMAL(8,2),
    Carbohydrates DECIMAL(8,2),
    Fat DECIMAL(8,2),

    -- NUTRITION GOAL
    NutritionGoal_ID INT,
    NutritionGoal_User_ID INT,
    Daily_Calories DECIMAL(8,2),
    Protein_Target DECIMAL(8,2),
    Carbohydrate_Target DECIMAL(8,2),
    Fat_Target DECIMAL(8,2),
    NutritionGoal_Start_Date DATE,
    NutritionGoal_End_Date DATE,
    NutritionGoal_Status VARCHAR(30),

    -- POST
    Post_ID INT,
    Post_User_ID INT,
    Post_Title VARCHAR(150),
    Post_Subtitle VARCHAR(150),
    Text_Content TEXT,
    Image TEXT,

    -- MEMBERSHIP PLAN
    MembershipPlan_ID INT,
    Plan_Name VARCHAR(100),
    Membership_Description TEXT,
    Features TEXT,

    -- USER PROGRAM
    UserProgram_ID INT,
    UserProgram_User_ID INT,
    UserProgram_Program_ID INT,
    UserProgram_Start_Date DATE,
    UserProgram_End_Date DATE,
    UserProgram_Status VARCHAR(30),

    -- WORKOUT EXERCISE
    WorkoutExercise_ID INT,
    WorkoutExercise_Workout_ID INT,
    WorkoutExercise_Exercise_ID INT,
    Exercise_Order INT,
    Target_Sets INT,
    Target_Reps INT,

    -- EXERCISE MUSCLE
    ExerciseMuscle_Exercise_ID INT,
    ExerciseMuscle_Muscle_ID INT,
    Muscle_Role VARCHAR(50),

    -- EXERCISE EQUIPMENT
    ExerciseEquipment_Exercise_ID INT,
    ExerciseEquipment_Equipment_ID INT,

    -- USER MEAL PLAN
    UserMealPlan_ID INT,
    UserMealPlan_User_ID INT,
    UserMealPlan_MealPlan_ID INT,
    UserMealPlan_Start_Date DATE,
    UserMealPlan_End_Date DATE,
    UserMealPlan_Status VARCHAR(30),

    -- POST LIKE
    PostLike_User_ID INT,
    PostLike_Post_ID INT,
    Liked_At DATETIME,

    -- USER MEMBERSHIP
    UserMembership_ID INT,
    UserMembership_User_ID INT,
    UserMembership_MembershipPlan_ID INT,
    UserMembership_Start_Date DATE,
    UserMembership_End_Date DATE,
    UserMembership_Status VARCHAR(30)

);


DESCRIBE ATLAS_UNIVERSAL;



-- =====================================================
-- SECOND NORMAL FORM (2NF) DECOMPOSITION
-- =====================================================
--
-- The original ATLAS_UNIVERSAL relation is decomposed
-- into 21 individual relations to eliminate partial
-- functional dependencies.
--
-- The decomposition consists of:
-- 14 Main Entity Tables
-- 7 Junction Tables
--
-- Each relation is assigned its appropriate primary
-- key. Foreign keys are established to maintain
-- relationships between the decomposed relations.
--
-- The following CREATE TABLE statements implement
-- the resulting 21 relations.
--
-- =====================================================



-- 1. USER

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



INSERT INTO `USER`
(User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'demo_hash_101', '2004-05-12', 'Male', 'Moderate'),
(2, 'Priya Verma', 'priya@gmail.com', 'demo_hash_102', '2003-08-21', 'Female', 'Active'),
(3, 'Arjun Mehta', 'arjun@gmail.com', 'demo_hash_103', '2004-01-15', 'Male', 'Beginner');



INSERT INTO PROGRAM
(Program_ID, Title, Description, Type, Duration, Status, Creator_ID)
VALUES
(1, 'Strength Builder', 'Beginner strength training program', 'Strength', 30, 'Active', 1),
(2, 'Weight Loss Plan', 'Fitness program for weight management', 'Fitness', 45, 'Active', 2);



INSERT INTO EXERCISE
(Exercise_ID, Exercise_Name, Description, Biomechanics)
VALUES
(1, 'Bench Press', 'Chest strengthening exercise', 'Compound Push'),
(2, 'Squat', 'Lower body strengthening exercise', 'Compound Squat'),
(3, 'Lat Pulldown', 'Back strengthening exercise', 'Compound Pull');



INSERT INTO MUSCLE
(Muscle_ID, Muscle_Name, Description)
VALUES
(1, 'Chest', 'Pectoral muscles'),
(2, 'Triceps', 'Back of upper arm'),
(3, 'Quadriceps', 'Front thigh muscles'),
(4, 'Back', 'Major back muscles');



INSERT INTO EQUIPMENT
(Equipment_ID, Equipment_Name, Equipment_Type, Description)
VALUES
(1, 'Barbell', 'Free Weight', 'Weighted lifting bar'),
(2, 'Dumbbell', 'Free Weight', 'Handheld weight'),
(3, 'Lat Pulldown Machine', 'Machine', 'Back training machine');



INSERT INTO MEMBERSHIP_PLAN
(MembershipPlan_ID, Plan_Name, Description, Features)
VALUES
(1, 'Basic', 'Basic gym membership', 'Gym access'),
(2, 'Premium', 'Premium gym membership', 'Gym access, trainer support');



INSERT INTO WORKOUT
(Workout_ID, Program_ID, Workout_Name, Week_Number, Day_Number, Status)
VALUES
(1, 1, 'Chest and Triceps', 1, 1, 'Completed'),
(2, 1, 'Leg Day', 1, 2, 'Pending'),
(3, 2, 'Full Body Workout', 1, 1, 'Pending');



INSERT INTO FITNESS_GOAL
(Goal_ID, User_ID, Goal_Type, Target_Value, Target_Unit, Start_Date, End_Date, Status)
VALUES
(1, 1, 'Weight Loss', 5, 'kg', '2026-11-01', '2027-01-01', 'Active'),
(2, 2, 'Muscle Gain', 3, 'kg', '2026-11-01', '2027-02-01', 'Active');



INSERT INTO BODY_MEASUREMENT
(Measurement_ID, User_ID, Date, Height, Weight, Arm, Chest, Thigh, Other_Measurements)
VALUES
(1, 1, '2026-11-10', 175, 75, 32, 95, 55, 'Waist: 82 cm'),
(2, 2, '2026-11-10', 165, 60, 28, 88, 52, 'Waist: 70 cm');



INSERT INTO MEAL_PLAN
(MealPlan_ID, Title, Description, Duration, Type, Status, Creator_ID)
VALUES
(1, 'Balanced Diet', 'Daily balanced nutrition plan', 30, 'Balanced', 'Active', 1),
(2, 'High Protein Plan', 'Protein-focused nutrition plan', 45, 'Protein', 'Active', 2);



INSERT INTO MEAL_LOG
(MealLog_ID, User_ID, Date, Meal_Name, Calories, Protein, Carbohydrates, Fat)
VALUES
(1, 1, '2026-11-12', 'Breakfast', 450, 25, 50, 15),
(2, 1, '2026-11-12', 'Lunch', 650, 40, 70, 20),
(3, 2, '2026-11-12', 'Breakfast', 400, 30, 45, 12);



INSERT INTO NUTRITION_GOAL
(NutritionGoal_ID, User_ID, Daily_Calories, Protein_Target, Carbohydrate_Target, Fat_Target, Start_Date, End_Date, Status)
VALUES
(1, 1, 2200, 130, 250, 70, '2026-11-01', '2027-01-01', 'Active'),
(2, 2, 1900, 110, 210, 60, '2026-11-01', '2027-01-01', 'Active');



INSERT INTO POST
(Post_ID, User_ID, Title, Subtitle, Text_Content, Image)
VALUES
(1, 1, 'My Fitness Journey', 'Week 1 Progress', 'Started my fitness journey today!', NULL),
(2, 2, 'Healthy Eating', 'Nutrition Tips', 'Sharing my healthy eating routine.', NULL);



INSERT INTO USER_PROGRAM
(UserProgram_ID, User_ID, Program_ID, Start_Date, End_Date, Status)
VALUES
(1, 1, 1, '2026-11-01', NULL, 'Active'),
(2, 2, 2, '2026-11-05', NULL, 'Active');



INSERT INTO WORKOUT_EXERCISE
(WorkoutExercise_ID, Workout_ID, Exercise_ID, Exercise_Order, Target_Sets, Target_Reps)
VALUES
(1, 1, 1, 1, 3, 12),
(2, 1, 2, 2, 3, 10),
(3, 2, 2, 1, 4, 12),
(4, 3, 3, 1, 3, 12);



INSERT INTO EXERCISE_MUSCLE
(Exercise_ID, Muscle_ID, Muscle_Role)
VALUES
(1, 1, 'Primary'),
(1, 2, 'Secondary'),
(2, 3, 'Primary'),
(3, 4, 'Primary');



INSERT INTO EXERCISE_EQUIPMENT
(Exercise_ID, Equipment_ID)
VALUES
(1, 1),
(2, 1),
(3, 3);



INSERT INTO USER_MEAL_PLAN
(UserMealPlan_ID, User_ID, MealPlan_ID, Start_Date, End_Date, Status)
VALUES
(1, 1, 1, '2026-11-01', NULL, 'Active'),
(2, 2, 2, '2026-11-05', NULL, 'Active');



INSERT INTO POST_LIKE
(User_ID, Post_ID)
VALUES
(2, 1),
(1, 2),
(3, 1);



INSERT INTO USER_MEMBERSHIP
(UserMembership_ID, User_ID, MembershipPlan_ID, Start_Date, End_Date, Status)
VALUES
(1, 1, 2, '2026-11-01', NULL, 'Active'),
(2, 2, 1, '2026-11-05', NULL, 'Active');



INSERT INTO PERFORMANCE
(Performance_ID, User_ID, Workout_ID, Exercise_ID, Date,
 Sets, Reps, Weight, Duration, Distance, Status)
VALUES
(1, 1, 1, 1, '2026-11-12', 3, 12, 40, 30, NULL, 'Completed'),
(2, 1, 1, 2, '2026-11-12', 3, 10, 50, 25, NULL, 'Completed'),
(3, 2, 3, 3, '2026-11-12', 3, 12, 25, 20, NULL, 'Completed');



SHOW TABLES;



SELECT * FROM `USER`;



SELECT * FROM PROGRAM;



SELECT * FROM WORKOUT;



SELECT * FROM EXERCISE;



SELECT * FROM PERFORMANCE;



SELECT * FROM MUSCLE;



SELECT * FROM EQUIPMENT;



SELECT * FROM FITNESS_GOAL;



SELECT * FROM BODY_MEASUREMENT;



SELECT * FROM MEAL_PLAN;



SELECT * FROM MEAL_LOG;



SELECT * FROM NUTRITION_GOAL;



SELECT * FROM POST;



SELECT * FROM MEMBERSHIP_PLAN;



SELECT * FROM USER_PROGRAM;



SELECT * FROM WORKOUT_EXERCISE;



SELECT * FROM EXERCISE_MUSCLE;



SELECT * FROM EXERCISE_EQUIPMENT;



SELECT * FROM USER_MEAL_PLAN;



SELECT * FROM POST_LIKE;



SELECT * FROM USER_MEMBERSHIP;



DESCRIBE `USER`;
DESCRIBE PROGRAM;
DESCRIBE WORKOUT;
DESCRIBE WORKOUT_EXERCISE;
DESCRIBE EXERCISE_MUSCLE;
DESCRIBE POST_LIKE;
DESCRIBE USER_MEMBERSHIP;



SELECT
    U.Name,
    P.Title AS Program_Name,
    UP.Start_Date,
    UP.Status
FROM `USER` U
JOIN USER_PROGRAM UP ON U.User_ID = UP.User_ID
JOIN PROGRAM P ON UP.Program_ID = P.Program_ID;



SELECT
    P.Title AS Program_Name,
    W.Workout_Name,
    E.Exercise_Name,
    WE.Target_Sets,
    WE.Target_Reps
FROM PROGRAM P
JOIN WORKOUT W ON P.Program_ID = W.Program_ID
JOIN WORKOUT_EXERCISE WE ON W.Workout_ID = WE.Workout_ID
JOIN EXERCISE E ON WE.Exercise_ID = E.Exercise_ID;



SELECT
    U.Name,
    P.Title AS Post_Title,
    PL.Liked_At
FROM POST_LIKE PL
JOIN `USER` U ON PL.User_ID = U.User_ID
JOIN POST P ON PL.Post_ID = P.Post_ID;



INSERT INTO PERFORMANCE
(User_ID, Workout_ID, Exercise_ID, Date, Sets, Reps, Status)
VALUES
(999, 1, 1, '2026-11-13', 3, 10, 'Completed');



INSERT INTO `USER`
(User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(1, 'Test User', 'testuser@gmail.com', 'demo_hash', '2004-06-10', 'Male', 'Active');



INSERT INTO `USER`
(User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(10, 'Test User', 'rahul@gmail.com', 'demo_hash', '2004-06-10', 'Male', 'Active');



INSERT INTO WORKOUT
(Workout_ID, Program_ID, Workout_Name, Week_Number, Day_Number, Status)
VALUES
(10, 1, 'Invalid Workout', -1, 1, 'Pending');



INSERT INTO PROGRAM
(Program_ID, Title, Description, Type, Duration, Creator_ID)
VALUES
(10, 'Default Test Program', 'Testing default constraint', 'Fitness', 20, 1);



SELECT Program_ID, Title, Status
FROM PROGRAM
WHERE Program_ID = 10;



USE ATLAS_NORMALIZATION_DEMO;



SELECT
    U.Name AS User_Name,
    P.Title AS Program_Name,
    W.Workout_Name,
    E.Exercise_Name,
    PE.Date AS Performance_Date,
    PE.Sets,
    PE.Reps,
    PE.Weight
FROM `USER` U
JOIN PERFORMANCE PE
    ON U.User_ID = PE.User_ID
JOIN WORKOUT W
    ON PE.Workout_ID = W.Workout_ID
JOIN PROGRAM P
    ON W.Program_ID = P.Program_ID
JOIN EXERCISE E
    ON PE.Exercise_ID = E.Exercise_ID;
    


SELECT User_ID, Name, Email
FROM `USER`;



SELECT Muscle_ID, Muscle_Name
FROM MUSCLE;



SELECT MembershipPlan_ID, Plan_Name
FROM MEMBERSHIP_PLAN;



SELECT Workout_ID, Exercise_ID, WorkoutExercise_ID
FROM WORKOUT_EXERCISE;



SELECT User_ID, Post_ID, Liked_At
FROM POST_LIKE;



SELECT 
    U.User_ID,
    U.Name,
    P.Program_ID,
    P.Title,
    UP.Start_Date,
    UP.Status
FROM USER U
JOIN USER_PROGRAM UP ON U.User_ID = UP.User_ID
JOIN PROGRAM P ON UP.Program_ID = P.Program_ID;



SELECT
    P.Title AS Program_Name,
    W.Workout_Name,
    E.Exercise_Name,
    WE.Exercise_Order,
    WE.Target_Sets,
    WE.Target_Reps
FROM PROGRAM P
JOIN WORKOUT W ON P.Program_ID = W.Program_ID
JOIN WORKOUT_EXERCISE WE ON W.Workout_ID = WE.Workout_ID
JOIN EXERCISE E ON WE.Exercise_ID = E.Exercise_ID;



SELECT
    U.User_ID,
    U.Name AS Liked_By,
    P.Post_ID,
    P.Title,
    PL.Liked_At
FROM USER U
JOIN POST_LIKE PL ON U.User_ID = PL.User_ID
JOIN POST P ON PL.Post_ID = P.Post_ID;



INSERT INTO USER
(User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(1, 'Test User', 'testuser@gmail.com', 'test123',
 '2003-01-01', 'Male', 'Moderate');
 
 
 
 
 INSERT INTO PERFORMANCE
(Performance_ID, User_ID, Workout_ID, Exercise_ID, Date,
 Sets, Reps, Weight, Duration, Distance, Status)
VALUES
(10, 999, 1, 1, '2026-11-13',
 3, 10, 40, 30, 0, 'Completed');
 
 
 
 INSERT INTO USER
(User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(10, 'Duplicate User', 'rahul@gmail.com', 'test123',
 '2003-05-15', 'Male', 'Moderate');
 
 
 
 INSERT INTO WORKOUT
(Workout_ID, Program_ID, Workout_Name, Week_Number, Day_Number, Status)
VALUES
(10, 1, 'Invalid Workout', -1, 1, 'Active');



INSERT INTO PROGRAM
(Program_ID, Title, Description, Type, Duration, Creator_ID)
VALUES
(10, 'Default Test Program', 'Testing default constraint',
 'Fitness', 20, 1);
 
 SELECT Program_ID, Title, Status
FROM PROGRAM
WHERE Program_ID = 10;





-- ================================================================
-- ATLAS FITNESS AND NUTRITION PLATFORM
-- PHASE 4 - SUPPLEMENTARY TEST DATA
-- ================================================================

-- ================================================================
-- 1. USERS
-- ================================================================

INSERT INTO `USER` (User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(4, 'Aarav Kapoor', 'user4@atlasdemo.com', 'demo_hash_4', '2004-05-05', 'Male', 'Moderate'),
(5, 'Ishita Singh', 'user5@atlasdemo.com', 'demo_hash_5', '2004-06-06', 'Female', 'Active'),
(6, 'Kabir Malhotra', 'user6@atlasdemo.com', 'demo_hash_6', '2004-07-07', 'Male', 'Beginner'),
(7, 'Meera Sharma', 'user7@atlasdemo.com', 'demo_hash_7', '2004-08-08', 'Female', 'Moderate'),
(8, 'Vivaan Patel', 'user8@atlasdemo.com', 'demo_hash_8', '2004-09-09', 'Male', 'Active'),
(9, 'Ananya Kaur', 'user9@atlasdemo.com', 'demo_hash_9', '2004-10-10', 'Female', 'Beginner'),
(10, 'Reyansh Gupta', 'user10@atlasdemo.com', 'demo_hash_10', '2004-11-11', 'Male', 'Moderate'),
(11, 'Diya Verma', 'user11@atlasdemo.com', 'demo_hash_11', '2004-12-12', 'Female', 'Active'),
(12, 'Aditya Mehta', 'user12@atlasdemo.com', 'demo_hash_12', '2004-01-13', 'Male', 'Beginner'),
(13, 'Sara Reddy', 'user13@atlasdemo.com', 'demo_hash_13', '2004-02-14', 'Female', 'Moderate'),
(14, 'Arnav Joshi', 'user14@atlasdemo.com', 'demo_hash_14', '2004-03-15', 'Male', 'Active'),
(15, 'Kiara Bansal', 'user15@atlasdemo.com', 'demo_hash_15', '2004-04-16', 'Female', 'Beginner'),
(16, 'Rohan Sethi', 'user16@atlasdemo.com', 'demo_hash_16', '2004-05-17', 'Male', 'Moderate'),
(17, 'Myra Nair', 'user17@atlasdemo.com', 'demo_hash_17', '2004-06-18', 'Female', 'Active'),
(18, 'Dev Chopra', 'user18@atlasdemo.com', 'demo_hash_18', '2004-07-19', 'Male', 'Beginner'),
(19, 'Aanya Das', 'user19@atlasdemo.com', 'demo_hash_19', '2004-08-20', 'Female', 'Moderate'),
(20, 'Kunal Arora', 'user20@atlasdemo.com', 'demo_hash_20', '2004-09-01', 'Male', 'Active');


-- ================================================================
-- 2. PROGRAMS
-- ================================================================

INSERT IGNORE INTO PROGRAM (Program_ID, Title, Description, Type, Duration, Status, Creator_ID)
VALUES
(3, 'ATLAS Program 3', 'Progressive fitness training plan', 'Endurance', 49, 'Active', 3),
(4, 'ATLAS Program 4', 'Progressive fitness training plan', 'Mobility', 56, 'Active', 4),
(5, 'ATLAS Program 5', 'Progressive fitness training plan', 'Strength', 28, 'Active', 5),
(6, 'ATLAS Program 6', 'Progressive fitness training plan', 'Fitness', 35, 'Active', 6),
(7, 'ATLAS Program 7', 'Progressive fitness training plan', 'Weight Loss', 42, 'Active', 7),
(8, 'ATLAS Program 8', 'Progressive fitness training plan', 'Endurance', 49, 'Active', 8),
(9, 'ATLAS Program 9', 'Progressive fitness training plan', 'Mobility', 56, 'Active', 9),
(10, 'ATLAS Program 10', 'Progressive fitness training plan', 'Strength', 28, 'Active', 10),
(11, 'ATLAS Program 11', 'Progressive fitness training plan', 'Fitness', 35, 'Active', 11),
(12, 'ATLAS Program 12', 'Progressive fitness training plan', 'Weight Loss', 42, 'Active', 12),
(13, 'ATLAS Program 13', 'Progressive fitness training plan', 'Endurance', 49, 'Active', 13),
(14, 'ATLAS Program 14', 'Progressive fitness training plan', 'Mobility', 56, 'Active', 14),
(15, 'ATLAS Program 15', 'Progressive fitness training plan', 'Strength', 28, 'Active', 15),
(16, 'ATLAS Program 16', 'Progressive fitness training plan', 'Fitness', 35, 'Active', 16),
(17, 'ATLAS Program 17', 'Progressive fitness training plan', 'Weight Loss', 42, 'Active', 17),
(18, 'ATLAS Program 18', 'Progressive fitness training plan', 'Endurance', 49, 'Active', 18),
(19, 'ATLAS Program 19', 'Progressive fitness training plan', 'Mobility', 56, 'Active', 19),
(20, 'ATLAS Program 20', 'Progressive fitness training plan', 'Strength', 28, 'Active', 20);


-- ================================================================
-- 3. WORKOUTS
-- ================================================================

INSERT INTO WORKOUT (Workout_ID, Program_ID, Workout_Name, Week_Number, Day_Number, Status)
VALUES
(4, 4, 'Workout Session 4', 1, 4, 'Pending'),
(5, 5, 'Workout Session 5', 2, 1, 'Pending'),
(6, 6, 'Workout Session 6', 2, 2, 'Pending'),
(7, 7, 'Workout Session 7', 2, 3, 'Pending'),
(8, 8, 'Workout Session 8', 2, 4, 'Pending'),
(9, 9, 'Workout Session 9', 3, 1, 'Pending'),
(10, 10, 'Workout Session 10', 3, 2, 'Pending'),
(11, 11, 'Workout Session 11', 3, 3, 'Pending'),
(12, 12, 'Workout Session 12', 3, 4, 'Pending'),
(13, 13, 'Workout Session 13', 4, 1, 'Pending'),
(14, 14, 'Workout Session 14', 4, 2, 'Pending'),
(15, 15, 'Workout Session 15', 4, 3, 'Pending'),
(16, 16, 'Workout Session 16', 4, 4, 'Pending'),
(17, 17, 'Workout Session 17', 5, 1, 'Pending'),
(18, 18, 'Workout Session 18', 5, 2, 'Pending'),
(19, 19, 'Workout Session 19', 5, 3, 'Pending'),
(20, 20, 'Workout Session 20', 5, 4, 'Pending');


-- ================================================================
-- 4. EXERCISES
-- ================================================================

INSERT INTO EXERCISE (Exercise_ID, Exercise_Name, Description, Biomechanics)
VALUES
(4, 'Deadlift', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(5, 'Overhead Press', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(6, 'Dumbbell Row', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(7, 'Lunges', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(8, 'Leg Press', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(9, 'Push-up', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(10, 'Pull-up', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(11, 'Plank', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(12, 'Romanian Deadlift', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(13, 'Incline Press', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(14, 'Cable Row', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(15, 'Leg Curl', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(16, 'Shoulder Raise', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(17, 'Bicep Curl', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(18, 'Tricep Pushdown', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(19, 'Hip Thrust', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement'),
(20, 'Calf Raise', 'Exercise used in ATLAS workout demonstrations', 'Strength and resistance movement');


-- ================================================================
-- 5. MUSCLES
-- ================================================================

INSERT INTO MUSCLE (Muscle_ID, Muscle_Name, Description)
VALUES
(5, 'Shoulders', 'Muscle group used for exercise classification'),
(6, 'Biceps', 'Muscle group used for exercise classification'),
(7, 'Hamstrings', 'Muscle group used for exercise classification'),
(8, 'Glutes', 'Muscle group used for exercise classification'),
(9, 'Calves', 'Muscle group used for exercise classification'),
(10, 'Abdominals', 'Muscle group used for exercise classification'),
(11, 'Forearms', 'Muscle group used for exercise classification'),
(12, 'Lower Back', 'Muscle group used for exercise classification'),
(13, 'Obliques', 'Muscle group used for exercise classification'),
(14, 'Trapezius', 'Muscle group used for exercise classification'),
(15, 'Lats', 'Muscle group used for exercise classification'),
(16, 'Hip Flexors', 'Muscle group used for exercise classification'),
(17, 'Adductors', 'Muscle group used for exercise classification'),
(18, 'Abductors', 'Muscle group used for exercise classification'),
(19, 'Neck', 'Muscle group used for exercise classification'),
(20, 'Rotator Cuff', 'Muscle group used for exercise classification');


-- ================================================================
-- 6. EQUIPMENT
-- ================================================================

INSERT INTO EQUIPMENT (Equipment_ID, Equipment_Name, Equipment_Type, Description)
VALUES
(4, 'Cable Machine', 'Training Equipment', 'Equipment for workout demonstrations'),
(5, 'Bench', 'Training Equipment', 'Equipment for workout demonstrations'),
(6, 'Resistance Band', 'Training Equipment', 'Equipment for workout demonstrations'),
(7, 'Kettlebell', 'Training Equipment', 'Equipment for workout demonstrations'),
(8, 'Smith Machine', 'Training Equipment', 'Equipment for workout demonstrations'),
(9, 'Treadmill', 'Training Equipment', 'Equipment for workout demonstrations'),
(10, 'Stationary Bike', 'Training Equipment', 'Equipment for workout demonstrations'),
(11, 'Rowing Machine', 'Training Equipment', 'Equipment for workout demonstrations'),
(12, 'Medicine Ball', 'Training Equipment', 'Equipment for workout demonstrations'),
(13, 'Pull-up Bar', 'Training Equipment', 'Equipment for workout demonstrations'),
(14, 'Leg Press Machine', 'Training Equipment', 'Equipment for workout demonstrations'),
(15, 'Foam Roller', 'Training Equipment', 'Equipment for workout demonstrations'),
(16, 'Ab Wheel', 'Training Equipment', 'Equipment for workout demonstrations'),
(17, 'Battle Rope', 'Training Equipment', 'Equipment for workout demonstrations'),
(18, 'Step Platform', 'Training Equipment', 'Equipment for workout demonstrations'),
(19, 'TRX Suspension Trainer', 'Training Equipment', 'Equipment for workout demonstrations'),
(20, 'EZ Curl Bar', 'Training Equipment', 'Equipment for workout demonstrations');


-- ================================================================
-- 7. FITNESS GOALS 
-- ================================================================

INSERT INTO FITNESS_GOAL (Goal_ID, User_ID, Goal_Type, Target_Value, Target_Unit, Start_Date, End_Date, Status)
VALUES
(3, 3, 'Endurance', 5, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(4, 4, 'Flexibility', 6, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(5, 5, 'Weight Loss', 7, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(6, 6, 'Muscle Gain', 2, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(7, 7, 'Strength', 3, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(8, 8, 'Endurance', 4, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(9, 9, 'Flexibility', 5, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(10, 10, 'Weight Loss', 6, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(11, 11, 'Muscle Gain', 7, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(12, 12, 'Strength', 2, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(13, 13, 'Endurance', 3, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(14, 14, 'Flexibility', 4, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(15, 15, 'Weight Loss', 5, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(16, 16, 'Muscle Gain', 6, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(17, 17, 'Strength', 7, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(18, 18, 'Endurance', 2, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(19, 19, 'Flexibility', 3, 'kg', '2026-11-01', '2027-02-01', 'Active'),
(20, 20, 'Weight Loss', 4, 'kg', '2026-11-01', '2027-02-01', 'Active');


-- ================================================================
-- 8. BODY MEASUREMENTS 
-- ================================================================

INSERT INTO BODY_MEASUREMENT (Measurement_ID, User_ID, Date, Height, Weight, Arm, Chest, Thigh, Other_Measurements)
VALUES
(3, 3, '2026-11-10', 162, 57.0, 29, 87, 52, 'Waist: 70 cm'),
(4, 4, '2026-12-10', 163, 58.0, 30, 88, 53, 'Waist: 71 cm'),
(5, 5, '2026-11-10', 164, 59.0, 31, 89, 54, 'Waist: 72 cm'),
(6, 6, '2026-12-10', 165, 60.0, 32, 90, 55, 'Waist: 73 cm'),
(7, 7, '2026-11-10', 166, 61.0, 33, 91, 56, 'Waist: 74 cm'),
(8, 8, '2026-12-10', 167, 62.0, 34, 92, 57, 'Waist: 75 cm'),
(9, 9, '2026-11-10', 168, 63.0, 27, 93, 58, 'Waist: 76 cm'),
(10, 10, '2026-12-10', 169, 64.0, 28, 94, 59, 'Waist: 77 cm'),
(11, 11, '2026-11-10', 170, 65.0, 29, 95, 60, 'Waist: 78 cm'),
(12, 12, '2026-12-10', 171, 66.0, 30, 96, 61, 'Waist: 79 cm'),
(13, 13, '2026-11-10', 172, 67.0, 31, 97, 50, 'Waist: 80 cm'),
(14, 14, '2026-12-10', 173, 68.0, 32, 98, 51, 'Waist: 81 cm'),
(15, 15, '2026-11-10', 174, 69.0, 33, 99, 52, 'Waist: 82 cm'),
(16, 16, '2026-12-10', 175, 70.0, 34, 100, 53, 'Waist: 83 cm'),
(17, 17, '2026-11-10', 160, 71.0, 27, 101, 54, 'Waist: 84 cm'),
(18, 18, '2026-12-10', 161, 72.0, 28, 102, 55, 'Waist: 85 cm'),
(19, 19, '2026-11-10', 162, 73.0, 29, 85, 56, 'Waist: 86 cm'),
(20, 20, '2026-12-10', 163, 74.0, 30, 86, 57, 'Waist: 87 cm'),
(21, 1, '2026-11-10', 160, 55.0, 27, 85, 50, 'Waist: 68 cm'),
(22, 2, '2026-12-10', 161, 56.0, 28, 86, 51, 'Waist: 69 cm'),
(23, 3, '2026-11-10', 162, 57.0, 29, 87, 52, 'Waist: 70 cm'),
(24, 4, '2026-12-10', 163, 58.0, 30, 88, 53, 'Waist: 71 cm'),
(25, 5, '2026-11-10', 164, 59.0, 31, 89, 54, 'Waist: 72 cm'),
(26, 6, '2026-12-10', 165, 60.0, 32, 90, 55, 'Waist: 73 cm'),
(27, 7, '2026-11-10', 166, 61.0, 33, 91, 56, 'Waist: 74 cm'),
(28, 8, '2026-12-10', 167, 62.0, 34, 92, 57, 'Waist: 75 cm'),
(29, 9, '2026-11-10', 168, 63.0, 27, 93, 58, 'Waist: 76 cm'),
(30, 10, '2026-12-10', 169, 64.0, 28, 94, 59, 'Waist: 77 cm'),
(31, 11, '2026-11-10', 170, 65.0, 29, 95, 60, 'Waist: 78 cm'),
(32, 12, '2026-12-10', 171, 66.0, 30, 96, 61, 'Waist: 79 cm'),
(33, 13, '2026-11-10', 172, 67.0, 31, 97, 50, 'Waist: 80 cm'),
(34, 14, '2026-12-10', 173, 68.0, 32, 98, 51, 'Waist: 81 cm'),
(35, 15, '2026-11-10', 174, 69.0, 33, 99, 52, 'Waist: 82 cm'),
(36, 16, '2026-12-10', 175, 70.0, 34, 100, 53, 'Waist: 83 cm'),
(37, 17, '2026-11-10', 160, 71.0, 27, 101, 54, 'Waist: 84 cm'),
(38, 18, '2026-12-10', 161, 72.0, 28, 102, 55, 'Waist: 85 cm'),
(39, 19, '2026-11-10', 162, 73.0, 29, 85, 56, 'Waist: 86 cm'),
(40, 20, '2026-12-10', 163, 74.0, 30, 86, 57, 'Waist: 87 cm');


-- ================================================================
-- 9. MEAL PLANS 
-- ================================================================

INSERT INTO MEAL_PLAN (MealPlan_ID, Title, Description, Duration, Type, Status, Creator_ID)
VALUES
(3, 'ATLAS Meal Plan 3', 'Nutrition plan for a balanced daily diet', 30, 'Vegetarian', 'Active', 3),
(4, 'ATLAS Meal Plan 4', 'Nutrition plan for a balanced daily diet', 30, 'Endurance', 'Active', 4),
(5, 'ATLAS Meal Plan 5', 'Nutrition plan for a balanced daily diet', 30, 'Balanced', 'Active', 5),
(6, 'ATLAS Meal Plan 6', 'Nutrition plan for a balanced daily diet', 30, 'High Protein', 'Active', 6),
(7, 'ATLAS Meal Plan 7', 'Nutrition plan for a balanced daily diet', 30, 'Weight Management', 'Active', 7),
(8, 'ATLAS Meal Plan 8', 'Nutrition plan for a balanced daily diet', 30, 'Vegetarian', 'Active', 8),
(9, 'ATLAS Meal Plan 9', 'Nutrition plan for a balanced daily diet', 30, 'Endurance', 'Active', 9),
(10, 'ATLAS Meal Plan 10', 'Nutrition plan for a balanced daily diet', 30, 'Balanced', 'Active', 10),
(11, 'ATLAS Meal Plan 11', 'Nutrition plan for a balanced daily diet', 30, 'High Protein', 'Active', 11),
(12, 'ATLAS Meal Plan 12', 'Nutrition plan for a balanced daily diet', 30, 'Weight Management', 'Active', 12),
(13, 'ATLAS Meal Plan 13', 'Nutrition plan for a balanced daily diet', 30, 'Vegetarian', 'Active', 13),
(14, 'ATLAS Meal Plan 14', 'Nutrition plan for a balanced daily diet', 30, 'Endurance', 'Active', 14),
(15, 'ATLAS Meal Plan 15', 'Nutrition plan for a balanced daily diet', 30, 'Balanced', 'Active', 15),
(16, 'ATLAS Meal Plan 16', 'Nutrition plan for a balanced daily diet', 30, 'High Protein', 'Active', 16),
(17, 'ATLAS Meal Plan 17', 'Nutrition plan for a balanced daily diet', 30, 'Weight Management', 'Active', 17),
(18, 'ATLAS Meal Plan 18', 'Nutrition plan for a balanced daily diet', 30, 'Vegetarian', 'Active', 18),
(19, 'ATLAS Meal Plan 19', 'Nutrition plan for a balanced daily diet', 30, 'Endurance', 'Active', 19),
(20, 'ATLAS Meal Plan 20', 'Nutrition plan for a balanced daily diet', 30, 'Balanced', 'Active', 20);


-- ================================================================
-- 10. MEAL LOGS 
-- ================================================================

INSERT INTO MEAL_LOG (MealLog_ID, User_ID, Date, Meal_Name, Calories, Protein, Carbohydrates, Fat)
VALUES
(4, 4, '2026-11-12', 'Breakfast', 460, 25, 52, 15),
(5, 5, '2026-11-12', 'Lunch', 650, 39, 77, 22),
(6, 6, '2026-11-12', 'Dinner', 730, 44, 65, 24),
(7, 7, '2026-11-12', 'Snack', 200, 11, 21, 8),
(8, 8, '2026-11-12', 'Breakfast', 450, 25, 50, 16),
(9, 9, '2026-11-12', 'Lunch', 690, 39, 75, 20),
(10, 10, '2026-11-12', 'Dinner', 720, 44, 69, 25),
(11, 11, '2026-11-12', 'Snack', 190, 11, 25, 9),
(12, 12, '2026-11-12', 'Breakfast', 440, 25, 48, 14),
(13, 13, '2026-11-12', 'Lunch', 680, 39, 73, 21),
(14, 14, '2026-11-12', 'Dinner', 760, 44, 67, 26),
(15, 15, '2026-11-12', 'Snack', 180, 11, 23, 7),
(16, 16, '2026-11-12', 'Breakfast', 430, 25, 52, 15),
(17, 17, '2026-11-12', 'Lunch', 670, 39, 77, 22),
(18, 18, '2026-11-12', 'Dinner', 750, 44, 65, 24),
(19, 19, '2026-11-12', 'Snack', 220, 11, 21, 8),
(20, 20, '2026-11-12', 'Breakfast', 420, 25, 50, 16),
(21, 1, '2026-11-12', 'Lunch', 660, 39, 73, 21),
(22, 2, '2026-11-12', 'Dinner', 740, 44, 67, 26),
(23, 3, '2026-11-12', 'Snack', 210, 11, 23, 7),
(24, 4, '2026-11-13', 'Breakfast', 460, 25, 52, 15),
(25, 5, '2026-11-13', 'Lunch', 650, 39, 77, 22),
(26, 6, '2026-11-13', 'Dinner', 730, 44, 65, 24),
(27, 7, '2026-11-13', 'Snack', 200, 11, 21, 8),
(28, 8, '2026-11-13', 'Breakfast', 450, 25, 50, 16),
(29, 9, '2026-11-13', 'Lunch', 690, 39, 75, 20),
(30, 10, '2026-11-13', 'Dinner', 720, 44, 69, 25),
(31, 11, '2026-11-13', 'Snack', 190, 11, 25, 9),
(32, 12, '2026-11-13', 'Breakfast', 440, 25, 48, 14),
(33, 13, '2026-11-13', 'Lunch', 680, 39, 73, 21),
(34, 14, '2026-11-13', 'Dinner', 760, 44, 67, 26),
(35, 15, '2026-11-13', 'Snack', 180, 11, 23, 7),
(36, 16, '2026-11-13', 'Breakfast', 430, 25, 52, 15),
(37, 17, '2026-11-13', 'Lunch', 670, 39, 77, 22),
(38, 18, '2026-11-13', 'Dinner', 750, 44, 65, 24),
(39, 19, '2026-11-13', 'Snack', 220, 11, 21, 8),
(40, 20, '2026-11-13', 'Breakfast', 420, 25, 50, 16),
(41, 1, '2026-11-13', 'Lunch', 660, 39, 73, 21),
(42, 2, '2026-11-13', 'Dinner', 740, 44, 67, 26),
(43, 3, '2026-11-13', 'Snack', 210, 11, 23, 7),
(44, 4, '2026-11-14', 'Breakfast', 460, 25, 52, 15),
(45, 5, '2026-11-14', 'Lunch', 650, 39, 77, 22),
(46, 6, '2026-11-14', 'Dinner', 730, 44, 65, 24),
(47, 7, '2026-11-14', 'Snack', 200, 11, 21, 8),
(48, 8, '2026-11-14', 'Breakfast', 450, 25, 50, 16),
(49, 9, '2026-11-14', 'Lunch', 690, 39, 75, 20),
(50, 10, '2026-11-14', 'Dinner', 720, 44, 69, 25),
(51, 11, '2026-11-14', 'Snack', 190, 11, 25, 9),
(52, 12, '2026-11-14', 'Breakfast', 440, 25, 48, 14),
(53, 13, '2026-11-14', 'Lunch', 680, 39, 73, 21),
(54, 14, '2026-11-14', 'Dinner', 760, 44, 67, 26),
(55, 15, '2026-11-14', 'Snack', 180, 11, 23, 7),
(56, 16, '2026-11-14', 'Breakfast', 430, 25, 52, 15),
(57, 17, '2026-11-14', 'Lunch', 670, 39, 77, 22),
(58, 18, '2026-11-14', 'Dinner', 750, 44, 65, 24),
(59, 19, '2026-11-14', 'Snack', 220, 11, 21, 8),
(60, 20, '2026-11-14', 'Breakfast', 420, 25, 50, 16);


-- ================================================================
-- 11. NUTRITION GOALS
-- ================================================================

INSERT INTO NUTRITION_GOAL (NutritionGoal_ID, User_ID, Daily_Calories, Protein_Target, Carbohydrate_Target, Fat_Target, Start_Date, End_Date, Status)
VALUES
(3, 3, 2000, 120, 200, 65, '2026-11-01', '2027-02-01', 'Active'),
(4, 4, 2100, 130, 210, 70, '2026-11-01', '2027-02-01', 'Active'),
(5, 5, 2200, 140, 220, 55, '2026-11-01', '2027-02-01', 'Active'),
(6, 6, 2300, 100, 230, 60, '2026-11-01', '2027-02-01', 'Active'),
(7, 7, 1800, 110, 180, 65, '2026-11-01', '2027-02-01', 'Active'),
(8, 8, 1900, 120, 190, 70, '2026-11-01', '2027-02-01', 'Active'),
(9, 9, 2000, 130, 200, 55, '2026-11-01', '2027-02-01', 'Active'),
(10, 10, 2100, 140, 210, 60, '2026-11-01', '2027-02-01', 'Active'),
(11, 11, 2200, 100, 220, 65, '2026-11-01', '2027-02-01', 'Active'),
(12, 12, 2300, 110, 230, 70, '2026-11-01', '2027-02-01', 'Active'),
(13, 13, 1800, 120, 180, 55, '2026-11-01', '2027-02-01', 'Active'),
(14, 14, 1900, 130, 190, 60, '2026-11-01', '2027-02-01', 'Active'),
(15, 15, 2000, 140, 200, 65, '2026-11-01', '2027-02-01', 'Active'),
(16, 16, 2100, 100, 210, 70, '2026-11-01', '2027-02-01', 'Active'),
(17, 17, 2200, 110, 220, 55, '2026-11-01', '2027-02-01', 'Active'),
(18, 18, 2300, 120, 230, 60, '2026-11-01', '2027-02-01', 'Active'),
(19, 19, 1800, 130, 180, 65, '2026-11-01', '2027-02-01', 'Active'),
(20, 20, 1900, 140, 190, 70, '2026-11-01', '2027-02-01', 'Active');


-- ================================================================
-- 12. POSTS
-- ================================================================

INSERT INTO POST (Post_ID, User_ID, Title, Subtitle, Text_Content, Image)
VALUES
(3, 3, 'Fitness Update 3', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(4, 4, 'Fitness Update 4', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(5, 5, 'Fitness Update 5', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(6, 6, 'Fitness Update 6', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(7, 7, 'Fitness Update 7', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(8, 8, 'Fitness Update 8', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(9, 9, 'Fitness Update 9', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(10, 10, 'Fitness Update 10', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(11, 11, 'Fitness Update 11', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(12, 12, 'Fitness Update 12', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(13, 13, 'Fitness Update 13', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(14, 14, 'Fitness Update 14', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(15, 15, 'Fitness Update 15', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(16, 16, 'Fitness Update 16', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(17, 17, 'Fitness Update 17', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(18, 18, 'Fitness Update 18', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(19, 19, 'Fitness Update 19', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL),
(20, 20, 'Fitness Update 20', 'ATLAS Community', 'Sharing progress from my fitness journey.', NULL);


-- ================================================================
-- 13. MEMBERSHIP PLANS
-- ================================================================

INSERT INTO MEMBERSHIP_PLAN (MembershipPlan_ID, Plan_Name, Description, Features)
VALUES
(3, 'Starter', 'ATLAS membership option', 'Access to fitness platform features'),
(4, 'Plus', 'ATLAS membership option', 'Access to fitness platform features'),
(5, 'Elite', 'ATLAS membership option', 'Access to fitness platform features'),
(6, 'Performance', 'ATLAS membership option', 'Access to fitness platform features'),
(7, 'Wellness', 'ATLAS membership option', 'Access to fitness platform features'),
(8, 'Strength', 'ATLAS membership option', 'Access to fitness platform features'),
(9, 'Premium Plus', 'ATLAS membership option', 'Access to fitness platform features'),
(10, 'Annual Fitness', 'ATLAS membership option', 'Access to fitness platform features'),
(11, 'Flex', 'ATLAS membership option', 'Access to fitness platform features'),
(12, 'Active Life', 'ATLAS membership option', 'Access to fitness platform features'),
(13, 'Pro Training', 'ATLAS membership option', 'Access to fitness platform features'),
(14, 'Athlete', 'ATLAS membership option', 'Access to fitness platform features'),
(15, 'Essential', 'ATLAS membership option', 'Access to fitness platform features'),
(16, 'Complete', 'ATLAS membership option', 'Access to fitness platform features'),
(17, 'Gold', 'ATLAS membership option', 'Access to fitness platform features'),
(18, 'Silver', 'ATLAS membership option', 'Access to fitness platform features'),
(19, 'Platinum', 'ATLAS membership option', 'Access to fitness platform features'),
(20, 'Legacy', 'ATLAS membership option', 'Access to fitness platform features');


-- ================================================================
-- 14. USER PROGRAM ENROLLMENTS
-- ================================================================

INSERT INTO USER_PROGRAM (UserProgram_ID, User_ID, Program_ID, Start_Date, End_Date, Status)
VALUES
(3, 3, 3, '2026-11-01', NULL, 'Active'),
(4, 4, 4, '2026-11-01', NULL, 'Active'),
(5, 5, 5, '2026-11-01', NULL, 'Active'),
(6, 6, 6, '2026-11-01', NULL, 'Active'),
(7, 7, 7, '2026-11-01', NULL, 'Active'),
(8, 8, 8, '2026-11-01', NULL, 'Active'),
(9, 9, 9, '2026-11-01', NULL, 'Active'),
(10, 10, 10, '2026-11-01', NULL, 'Active'),
(11, 11, 11, '2026-11-01', NULL, 'Active'),
(12, 12, 12, '2026-11-01', NULL, 'Active'),
(13, 13, 13, '2026-11-01', NULL, 'Active'),
(14, 14, 14, '2026-11-01', NULL, 'Active'),
(15, 15, 15, '2026-11-01', NULL, 'Active'),
(16, 16, 16, '2026-11-01', NULL, 'Active'),
(17, 17, 17, '2026-11-01', NULL, 'Active'),
(18, 18, 18, '2026-11-01', NULL, 'Active'),
(19, 19, 19, '2026-11-01', NULL, 'Active'),
(20, 20, 20, '2026-11-01', NULL, 'Active');


-- ================================================================
-- 15. WORKOUT EXERCISES
-- ================================================================

INSERT INTO WORKOUT_EXERCISE (WorkoutExercise_ID, Workout_ID, Exercise_ID, Exercise_Order, Target_Sets, Target_Reps)
VALUES
(5, 1, 3, 6, 5, 8),
(6, 1, 4, 1, 3, 10),
(7, 1, 5, 2, 4, 12),
(8, 1, 6, 3, 5, 14),
(9, 1, 7, 4, 3, 16),
(10, 1, 8, 5, 4, 8),
(11, 1, 9, 6, 5, 10),
(12, 1, 10, 1, 3, 12),
(13, 1, 11, 2, 4, 14),
(14, 1, 12, 3, 5, 16),
(15, 1, 13, 4, 3, 8),
(16, 1, 14, 5, 4, 10),
(17, 1, 15, 6, 5, 12),
(18, 1, 16, 1, 3, 14),
(19, 1, 17, 2, 4, 16),
(20, 1, 18, 3, 5, 8),
(21, 1, 19, 4, 3, 10),
(22, 1, 20, 5, 4, 12),
(23, 2, 1, 6, 5, 14),
(24, 2, 3, 1, 3, 16),
(25, 2, 4, 2, 4, 8),
(26, 2, 5, 3, 5, 10),
(27, 2, 6, 4, 3, 12),
(28, 2, 7, 5, 4, 14),
(29, 2, 8, 6, 5, 16),
(30, 2, 9, 1, 3, 8),
(31, 2, 10, 2, 4, 10),
(32, 2, 11, 3, 5, 12),
(33, 2, 12, 4, 3, 14),
(34, 2, 13, 5, 4, 16),
(35, 2, 14, 6, 5, 8),
(36, 2, 15, 1, 3, 10),
(37, 2, 16, 2, 4, 12),
(38, 2, 17, 3, 5, 14),
(39, 2, 18, 4, 3, 16),
(40, 2, 19, 5, 4, 8);


-- ================================================================
-- 16. EXERCISE-MUSCLE MAPPINGS
-- ================================================================

INSERT INTO EXERCISE_MUSCLE (Exercise_ID, Muscle_ID, Muscle_Role)
VALUES
(5, 8, 'Primary'),
(6, 9, 'Secondary'),
(7, 10, 'Primary'),
(8, 11, 'Secondary'),
(9, 12, 'Primary'),
(10, 13, 'Secondary'),
(11, 14, 'Primary'),
(12, 15, 'Secondary'),
(13, 16, 'Primary'),
(14, 17, 'Secondary'),
(15, 18, 'Primary'),
(16, 19, 'Secondary'),
(17, 20, 'Primary'),
(18, 1, 'Secondary'),
(19, 2, 'Primary'),
(20, 3, 'Secondary'),
(1, 4, 'Primary'),
(2, 5, 'Secondary'),
(3, 6, 'Primary'),
(4, 7, 'Secondary'),
(5, 9, 'Primary'),
(6, 10, 'Secondary'),
(7, 11, 'Primary'),
(8, 12, 'Secondary'),
(9, 13, 'Primary'),
(10, 14, 'Secondary');


-- ================================================================
-- 17. EXERCISE-EQUIPMENT MAPPINGS
-- ================================================================

INSERT INTO EXERCISE_EQUIPMENT (Exercise_ID, Equipment_ID)
VALUES
(4, 6),
(5, 7),
(6, 8),
(7, 9),
(8, 10),
(9, 11),
(10, 12),
(11, 13),
(12, 14),
(13, 15),
(14, 16),
(15, 17),
(16, 18),
(17, 19),
(18, 20),
(19, 1),
(20, 2),
(1, 3),
(2, 4),
(3, 5),
(4, 7),
(5, 8),
(6, 9),
(7, 10),
(8, 11),
(9, 12),
(10, 13);


-- ================================================================
-- 18. USER MEAL PLAN ENROLLMENTS
-- ================================================================

INSERT INTO USER_MEAL_PLAN (UserMealPlan_ID, User_ID, MealPlan_ID, Start_Date, End_Date, Status)
VALUES
(3, 3, 3, '2026-11-01', NULL, 'Active'),
(4, 4, 4, '2026-11-01', NULL, 'Active'),
(5, 5, 5, '2026-11-01', NULL, 'Active'),
(6, 6, 6, '2026-11-01', NULL, 'Active'),
(7, 7, 7, '2026-11-01', NULL, 'Active'),
(8, 8, 8, '2026-11-01', NULL, 'Active'),
(9, 9, 9, '2026-11-01', NULL, 'Active'),
(10, 10, 10, '2026-11-01', NULL, 'Active'),
(11, 11, 11, '2026-11-01', NULL, 'Active'),
(12, 12, 12, '2026-11-01', NULL, 'Active'),
(13, 13, 13, '2026-11-01', NULL, 'Active'),
(14, 14, 14, '2026-11-01', NULL, 'Active'),
(15, 15, 15, '2026-11-01', NULL, 'Active'),
(16, 16, 16, '2026-11-01', NULL, 'Active'),
(17, 17, 17, '2026-11-01', NULL, 'Active'),
(18, 18, 18, '2026-11-01', NULL, 'Active'),
(19, 19, 19, '2026-11-01', NULL, 'Active'),
(20, 20, 20, '2026-11-01', NULL, 'Active');


-- ================================================================
-- 19. POST LIKES
-- ================================================================

INSERT INTO POST_LIKE (User_ID, Post_ID, Liked_At)
VALUES
(4, 6, '2026-11-15 12:04:00'),
(5, 7, '2026-11-15 12:05:00'),
(6, 8, '2026-11-15 12:06:00'),
(7, 9, '2026-11-15 12:07:00'),
(8, 10, '2026-11-15 12:08:00'),
(9, 11, '2026-11-15 12:09:00'),
(10, 12, '2026-11-15 12:10:00'),
(11, 13, '2026-11-15 12:11:00'),
(12, 14, '2026-11-15 12:12:00'),
(13, 15, '2026-11-15 12:13:00'),
(14, 16, '2026-11-15 12:14:00'),
(15, 17, '2026-11-15 12:15:00'),
(16, 18, '2026-11-15 12:16:00'),
(17, 19, '2026-11-15 12:17:00'),
(18, 20, '2026-11-15 12:18:00'),
(19, 1, '2026-11-15 12:19:00'),
(20, 2, '2026-11-15 12:20:00'),
(1, 3, '2026-11-15 12:21:00'),
(2, 4, '2026-11-15 12:22:00'),
(3, 5, '2026-11-15 12:23:00'),
(4, 7, '2026-11-15 12:24:00'),
(5, 8, '2026-11-15 12:25:00'),
(6, 9, '2026-11-15 12:26:00'),
(7, 10, '2026-11-15 12:27:00'),
(8, 11, '2026-11-15 12:28:00'),
(9, 12, '2026-11-15 12:29:00'),
(10, 13, '2026-11-15 12:30:00');


-- ================================================================
-- 20. USER MEMBERSHIPS
-- ================================================================

INSERT INTO USER_MEMBERSHIP (UserMembership_ID, User_ID, MembershipPlan_ID, Start_Date, End_Date, Status)
VALUES
(3, 3, 3, '2026-11-01', NULL, 'Active'),
(4, 4, 4, '2026-11-01', NULL, 'Active'),
(5, 5, 5, '2026-11-01', NULL, 'Active'),
(6, 6, 6, '2026-11-01', NULL, 'Active'),
(7, 7, 7, '2026-11-01', NULL, 'Active'),
(8, 8, 8, '2026-11-01', NULL, 'Active'),
(9, 9, 9, '2026-11-01', NULL, 'Active'),
(10, 10, 10, '2026-11-01', NULL, 'Active'),
(11, 11, 11, '2026-11-01', NULL, 'Active'),
(12, 12, 12, '2026-11-01', NULL, 'Active'),
(13, 13, 13, '2026-11-01', NULL, 'Active'),
(14, 14, 14, '2026-11-01', NULL, 'Active'),
(15, 15, 15, '2026-11-01', NULL, 'Active'),
(16, 16, 16, '2026-11-01', NULL, 'Active'),
(17, 17, 17, '2026-11-01', NULL, 'Active'),
(18, 18, 18, '2026-11-01', NULL, 'Active'),
(19, 19, 19, '2026-11-01', NULL, 'Active'),
(20, 20, 20, '2026-11-01', NULL, 'Active');


-- ================================================================
-- 21. PERFORMANCE RECORDS
-- ================================================================

INSERT INTO PERFORMANCE (Performance_ID, User_ID, Workout_ID, Exercise_ID, Date, Sets, Reps, Weight, Duration, Distance, Status)
VALUES
(4, 4, 4, 6, '2026-11-12', 4, 16, 40, 20, NULL, 'Completed'),
(5, 5, 5, 7, '2026-11-12', 5, 8, 45, 25, NULL, 'Completed'),
(6, 6, 6, 8, '2026-11-12', 3, 10, 50, 30, NULL, 'Completed'),
(7, 7, 7, 9, '2026-11-12', 4, 12, 55, 35, NULL, 'Completed'),
(8, 8, 8, 10, '2026-11-12', 5, 14, 60, 20, NULL, 'Completed'),
(9, 9, 9, 11, '2026-11-12', 3, 16, 20, 25, NULL, 'Completed'),
(10, 10, 10, 12, '2026-11-12', 4, 8, 25, 30, NULL, 'Completed'),
(11, 11, 11, 13, '2026-11-12', 5, 10, 30, 35, NULL, 'Completed'),
(12, 12, 12, 14, '2026-11-12', 3, 12, 35, 20, NULL, 'Completed'),
(13, 13, 13, 15, '2026-11-12', 4, 14, 40, 25, NULL, 'Completed'),
(14, 14, 14, 16, '2026-11-12', 5, 16, 45, 30, NULL, 'Completed'),
(15, 15, 15, 17, '2026-11-12', 3, 8, 50, 35, NULL, 'Completed'),
(16, 16, 16, 18, '2026-11-12', 4, 10, 55, 20, NULL, 'Completed'),
(17, 17, 17, 19, '2026-11-12', 5, 12, 60, 25, NULL, 'Completed'),
(18, 18, 18, 20, '2026-11-12', 3, 14, 20, 30, NULL, 'Completed'),
(19, 19, 19, 1, '2026-11-12', 4, 16, 25, 35, NULL, 'Completed'),
(20, 20, 20, 2, '2026-11-12', 5, 8, 30, 20, NULL, 'Completed'),
(21, 1, 1, 3, '2026-11-12', 3, 10, 35, 25, NULL, 'Completed'),
(22, 2, 2, 4, '2026-11-12', 4, 12, 40, 30, NULL, 'Completed'),
(23, 3, 3, 5, '2026-11-12', 5, 14, 45, 35, NULL, 'Completed'),
(24, 4, 4, 6, '2026-11-13', 3, 16, 50, 20, NULL, 'Completed'),
(25, 5, 5, 7, '2026-11-13', 4, 8, 55, 25, NULL, 'Completed'),
(26, 6, 6, 8, '2026-11-13', 5, 10, 60, 30, NULL, 'Completed'),
(27, 7, 7, 9, '2026-11-13', 3, 12, 20, 35, NULL, 'Completed'),
(28, 8, 8, 10, '2026-11-13', 4, 14, 25, 20, NULL, 'Completed'),
(29, 9, 9, 11, '2026-11-13', 5, 16, 30, 25, NULL, 'Completed'),
(30, 10, 10, 12, '2026-11-13', 3, 8, 35, 30, NULL, 'Completed'),
(31, 11, 11, 13, '2026-11-13', 4, 10, 40, 35, NULL, 'Completed'),
(32, 12, 12, 14, '2026-11-13', 5, 12, 45, 20, NULL, 'Completed'),
(33, 13, 13, 15, '2026-11-13', 3, 14, 50, 25, NULL, 'Completed'),
(34, 14, 14, 16, '2026-11-13', 4, 16, 55, 30, NULL, 'Completed'),
(35, 15, 15, 17, '2026-11-13', 5, 8, 60, 35, NULL, 'Completed'),
(36, 16, 16, 18, '2026-11-13', 3, 10, 20, 20, NULL, 'Completed'),
(37, 17, 17, 19, '2026-11-13', 4, 12, 25, 25, NULL, 'Completed'),
(38, 18, 18, 20, '2026-11-13', 5, 14, 30, 30, NULL, 'Completed'),
(39, 19, 19, 1, '2026-11-13', 3, 16, 35, 35, NULL, 'Completed'),
(40, 20, 20, 2, '2026-11-13', 4, 8, 40, 20, NULL, 'Completed'),
(41, 1, 1, 3, '2026-11-13', 5, 10, 45, 25, NULL, 'Completed'),
(42, 2, 2, 4, '2026-11-13', 3, 12, 50, 30, NULL, 'Completed'),
(43, 3, 3, 5, '2026-11-13', 4, 14, 55, 35, NULL, 'Completed'),
(44, 4, 4, 6, '2026-11-14', 5, 16, 60, 20, NULL, 'Completed'),
(45, 5, 5, 7, '2026-11-14', 3, 8, 20, 25, NULL, 'Completed'),
(46, 6, 6, 8, '2026-11-14', 4, 10, 25, 30, NULL, 'Completed'),
(47, 7, 7, 9, '2026-11-14', 5, 12, 30, 35, NULL, 'Completed'),
(48, 8, 8, 10, '2026-11-14', 3, 14, 35, 20, NULL, 'Completed'),
(49, 9, 9, 11, '2026-11-14', 4, 16, 40, 25, NULL, 'Completed'),
(50, 10, 10, 12, '2026-11-14', 5, 8, 45, 30, NULL, 'Completed'),
(51, 11, 11, 13, '2026-11-14', 3, 10, 50, 35, NULL, 'Completed'),
(52, 12, 12, 14, '2026-11-14', 4, 12, 55, 20, NULL, 'Completed'),
(53, 13, 13, 15, '2026-11-14', 5, 14, 60, 25, NULL, 'Completed'),
(54, 14, 14, 16, '2026-11-14', 3, 16, 20, 30, NULL, 'Completed'),
(55, 15, 15, 17, '2026-11-14', 4, 8, 25, 35, NULL, 'Completed'),
(56, 16, 16, 18, '2026-11-14', 5, 10, 30, 20, NULL, 'Completed'),
(57, 17, 17, 19, '2026-11-14', 3, 12, 35, 25, NULL, 'Completed'),
(58, 18, 18, 20, '2026-11-14', 4, 14, 40, 30, NULL, 'Completed'),
(59, 19, 19, 1, '2026-11-14', 5, 16, 45, 35, NULL, 'Completed'),
(60, 20, 20, 2, '2026-11-14', 3, 8, 50, 20, NULL, 'Completed');

-- ================================================================
-- 22. VERIFY RECORD COUNTS
-- ================================================================

SELECT 'USER' AS Table_Name, COUNT(*) AS Total_Records FROM `USER`
UNION ALL SELECT 'PROGRAM', COUNT(*) FROM PROGRAM
UNION ALL SELECT 'WORKOUT', COUNT(*) FROM WORKOUT
UNION ALL SELECT 'EXERCISE', COUNT(*) FROM EXERCISE
UNION ALL SELECT 'PERFORMANCE', COUNT(*) FROM PERFORMANCE
UNION ALL SELECT 'MUSCLE', COUNT(*) FROM MUSCLE
UNION ALL SELECT 'EQUIPMENT', COUNT(*) FROM EQUIPMENT
UNION ALL SELECT 'FITNESS_GOAL', COUNT(*) FROM FITNESS_GOAL
UNION ALL SELECT 'BODY_MEASUREMENT', COUNT(*) FROM BODY_MEASUREMENT
UNION ALL SELECT 'MEAL_PLAN', COUNT(*) FROM MEAL_PLAN
UNION ALL SELECT 'MEAL_LOG', COUNT(*) FROM MEAL_LOG
UNION ALL SELECT 'NUTRITION_GOAL', COUNT(*) FROM NUTRITION_GOAL
UNION ALL SELECT 'POST', COUNT(*) FROM POST
UNION ALL SELECT 'MEMBERSHIP_PLAN', COUNT(*) FROM MEMBERSHIP_PLAN
UNION ALL SELECT 'USER_PROGRAM', COUNT(*) FROM USER_PROGRAM
UNION ALL SELECT 'WORKOUT_EXERCISE', COUNT(*) FROM WORKOUT_EXERCISE
UNION ALL SELECT 'EXERCISE_MUSCLE', COUNT(*) FROM EXERCISE_MUSCLE
UNION ALL SELECT 'EXERCISE_EQUIPMENT', COUNT(*) FROM EXERCISE_EQUIPMENT
UNION ALL SELECT 'USER_MEAL_PLAN', COUNT(*) FROM USER_MEAL_PLAN
UNION ALL SELECT 'POST_LIKE', COUNT(*) FROM POST_LIKE
UNION ALL SELECT 'USER_MEMBERSHIP', COUNT(*) FROM USER_MEMBERSHIP;


INSERT INTO `USER`
(User_ID, Name, Email, Password, Date_of_Birth, Gender, Activity_Level)
VALUES
(21, 'Cursor Test User', 'cursor.test21@gmail.com',
 'test123', '2003-05-15', 'Male', 'Moderate');

INSERT INTO FITNESS_GOAL
(Goal_ID, User_ID, Goal_Type, Target_Value, Target_Unit,
 Start_Date, End_Date, Status)
VALUES
(21, 1, 'Weight Loss', 5.00, 'kg',
 '2026-06-01', '2026-08-01', 'Completed'),

(22, 1, 'Muscle Gain', 3.00, 'kg',
 '2026-08-05', '2026-10-05', 'Completed'),

(23, 2, 'Weight Loss', 4.00, 'kg',
 '2026-05-01', '2026-07-01', 'Completed'),

(24, 3, 'Fitness Improvement', 10.00, 'km',
 '2026-04-01', '2026-06-01', 'Completed');








-- CURSOR 1 – USER WORKOUT PERFORMANCE DETAILS

DROP PROCEDURE IF EXISTS User_Workout_Performance_Cursor
DELIMITER $$
CREATE PROCEDURE User_Workout_Performance_Cursor(
    IN p_user_id INT)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_performance_id INT;
    DECLARE v_user_id INT;
    DECLARE v_workout_id INT;
    DECLARE v_exercise_id INT;
    DECLARE v_date DATE;
    DECLARE v_sets INT;
    DECLARE v_reps INT;
    DECLARE v_weight DECIMAL(7,2);
    DECLARE v_duration INT;
    DECLARE v_distance DECIMAL(8,2);
    DECLARE v_status VARCHAR(20);
    DECLARE cur_workout_performance CURSOR FOR
        SELECT Performance_ID, User_ID, Workout_ID,
               Exercise_ID, Date, Sets, Reps,
               Weight, Duration, Distance, Status
        FROM PERFORMANCE
        WHERE User_ID = p_user_id
        ORDER BY Date, Performance_ID;
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;
    IF NOT EXISTS (
        SELECT 1 FROM `USER`
        WHERE User_ID = p_user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid User ID: User does not exist.';
    END IF;
    CREATE TEMPORARY TABLE IF NOT EXISTS Cursor_Workout_Result (
        Performance_ID INT,
        User_ID INT,
        Workout_ID INT,
        Exercise_ID INT,
        Workout_Date DATE,
        Sets INT,
        Reps INT,
        Weight DECIMAL(7,2),
        Duration INT,
        Distance DECIMAL(8,2),
        Status VARCHAR(20)
    );
    TRUNCATE TABLE Cursor_Workout_Result;
    OPEN cur_workout_performance;
    read_loop: LOOP
        FETCH cur_workout_performance
        INTO v_performance_id, v_user_id, v_workout_id,
             v_exercise_id, v_date, v_sets, v_reps,
             v_weight, v_duration, v_distance, v_status;
        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO Cursor_Workout_Result
        VALUES (
            v_performance_id, v_user_id, v_workout_id,
            v_exercise_id, v_date, v_sets, v_reps,
            v_weight, v_duration, v_distance, v_status
        );
    END LOOP;
    CLOSE cur_workout_performance;
    SELECT * FROM Cursor_Workout_Result
    ORDER BY Workout_Date, Performance_ID;
    DROP TEMPORARY TABLE Cursor_Workout_Result;
END $$
DELIMITER ;

CALL User_Workout_Performance_Cursor(1);
CALL User_Workout_Performance_Cursor(NULL);
CALL User_Workout_Performance_Cursor(-1);
CALL User_Workout_Performance_Cursor(21);
CALL User_Workout_Performance_Cursor(999);




-- CURSOR 2 – USER FITNESS GOAL PROGRESS

DELIMITER $$
DROP PROCEDURE IF EXISTS User_Fitness_Goal_Cursor $$
CREATE PROCEDURE User_Fitness_Goal_Cursor(
    IN p_user_id INT
)
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_goal_id INT;
    DECLARE v_user_id INT;
    DECLARE v_goal_type VARCHAR(50);
    DECLARE v_target_value DECIMAL(10,2);
    DECLARE v_target_unit VARCHAR(30);
    DECLARE v_start_date DATE;
    DECLARE v_end_date DATE;
    DECLARE v_status VARCHAR(20);
    DECLARE cur_fitness_goal CURSOR FOR
        SELECT Goal_ID, User_ID, Goal_Type,
               Target_Value, Target_Unit,
               Start_Date, End_Date, Status
        FROM FITNESS_GOAL
        WHERE User_ID = p_user_id
        ORDER BY Goal_ID;
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;
    IF p_user_id IS NULL OR NOT EXISTS (
        SELECT 1 FROM `USER`
        WHERE User_ID = p_user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid User ID: User does not exist.';
    END IF;
    CREATE TEMPORARY TABLE IF NOT EXISTS Cursor_Goal_Result (
        Goal_ID INT,
        User_ID INT,
        Goal_Type VARCHAR(50),
        Target_Value DECIMAL(10,2),
        Target_Unit VARCHAR(30),
        Start_Date DATE,
        End_Date DATE,
        Status VARCHAR(20)
    );

    TRUNCATE TABLE Cursor_Goal_Result;
    OPEN cur_fitness_goal;
    read_loop: LOOP
        FETCH cur_fitness_goal
        INTO v_goal_id, v_user_id, v_goal_type,
             v_target_value, v_target_unit,
             v_start_date, v_end_date, v_status;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;
        INSERT INTO Cursor_Goal_Result
        VALUES (
            v_goal_id, v_user_id, v_goal_type,
            v_target_value, v_target_unit,
            v_start_date, v_end_date, v_status
        );
    END LOOP;
    CLOSE cur_fitness_goal;
    SELECT *
    FROM Cursor_Goal_Result
    ORDER BY Goal_ID;
    DROP TEMPORARY TABLE Cursor_Goal_Result;
END $$
DELIMITER ;

CALL User_Fitness_Goal_Cursor(1);
CALL User_Fitness_Goal_Cursor(999);
CALL User_Fitness_Goal_Cursor(NULL);
CALL User_Fitness_Goal_Cursor(-1);
CALL User_Fitness_Goal_Cursor(21);



-- FUNCTION 1 – CALCULATE USER WORKOUT VOLUME

DELIMITER $$
DROP FUNCTION IF EXISTS Calculate_User_Workout_Volume $$
CREATE FUNCTION Calculate_User_Workout_Volume(
    p_user_id INT
)
RETURNS DECIMAL(15,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total_volume DECIMAL(15,2) DEFAULT 0;
    IF p_user_id IS NULL OR NOT EXISTS (
        SELECT 1
        FROM `USER`
        WHERE User_ID = p_user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid User ID: User does not exist.';
    END IF;
    SELECT COALESCE(
        SUM(Sets * Reps * COALESCE(Weight, 0)),0)
    INTO v_total_volume
    FROM PERFORMANCE
    WHERE User_ID = p_user_id;
    RETURN v_total_volume;
END $$
DELIMITER ;

SELECT Calculate_User_Workout_Volume(1) AS Total_Workout_Volume;
SELECT Calculate_User_Workout_Volume(999);
SELECT Calculate_User_Workout_Volume(NULL);
SELECT Calculate_User_Workout_Volume(-1);
SELECT Calculate_User_Workout_Volume(21) AS Total_Workout_Volume;



-- FUNCTION 2 – COUNT COMPLETED FITNESS GOALS

DELIMITER $$
DROP FUNCTION IF EXISTS Count_Completed_Fitness_Goals $$
CREATE FUNCTION Count_Completed_Fitness_Goals(
    p_user_id INT
)
RETURNS INT
NOT DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_goal_count INT DEFAULT 0;
    IF p_user_id IS NULL OR NOT EXISTS (
        SELECT 1
        FROM `USER`
        WHERE User_ID = p_user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid User ID: User does not exist.';
    END IF;
    SELECT COUNT(*)
    INTO v_goal_count
    FROM FITNESS_GOAL
    WHERE User_ID = p_user_id
      AND Status = 'Completed';
    RETURN v_goal_count;
END $$
DELIMITER ;

SELECT Count_Completed_Fitness_Goals(1) AS Completed_Goals;
SELECT Count_Completed_Fitness_Goals(999);
SELECT Count_Completed_Fitness_Goals(NULL);
SELECT Count_Completed_Fitness_Goals(-1);
SELECT Count_Completed_Fitness_Goals(21) AS Completed_Goals;



-- TRIGGER 1 – FITNESS GOAL DATE VALIDATION

DELIMITER $$
DROP TRIGGER IF EXISTS Validate_Fitness_Goal_Dates $$
CREATE TRIGGER Validate_Fitness_Goal_Dates
BEFORE INSERT ON FITNESS_GOAL
FOR EACH ROW
BEGIN
    IF NEW.End_Date IS NOT NULL
       AND NEW.End_Date < NEW.Start_Date THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Invalid Fitness Goal: End date cannot be earlier than start date.';
    END IF;
END $$
DELIMITER ;

INSERT INTO FITNESS_GOAL
(User_ID, Goal_Type, Target_Value, Target_Unit,
 Start_Date, End_Date, Status)
VALUES
(1, 'Invalid Date Test', 5.00, 'kg',
 '2026-12-20', '2026-11-20', 'Active');
 

-- Trigger 2 – Performance Data Validation

DELIMITER $$
DROP TRIGGER IF EXISTS Validate_Performance_Data $$
CREATE TRIGGER Validate_Performance_Data
BEFORE INSERT ON PERFORMANCE
FOR EACH ROW
BEGIN
    IF NEW.Sets IS NOT NULL AND NEW.Sets <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Invalid Performance: Sets must be greater than zero.';
    END IF;
    IF NEW.Reps IS NOT NULL AND NEW.Reps <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Invalid Performance: Reps must be greater than zero.';
    END IF;
    IF NEW.Weight IS NOT NULL AND NEW.Weight < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Invalid Performance: Weight cannot be negative.';
    END IF;
END $$
DELIMITER ;

INSERT INTO PERFORMANCE
(User_ID, Workout_ID, Exercise_ID, Date, Sets, Reps, Weight)
VALUES
(1, 1, 1, '2026-11-30', 0, 10, 20.00);

INSERT INTO PERFORMANCE
(User_ID, Workout_ID, Exercise_ID, Date, Sets, Reps, Weight)
VALUES
(1, 1, 1, '2026-11-30', 3, -5, 20.00);

INSERT INTO PERFORMANCE
(User_ID, Workout_ID, Exercise_ID, Date, Sets, Reps, Weight)
VALUES
(1, 1, 1, '2026-11-30', 3, 10, -5.00);



-- Stored Procedure 1 – User Workout Summary

DELIMITER $$
DROP PROCEDURE IF EXISTS User_Workout_Summary $$
CREATE PROCEDURE User_Workout_Summary(IN p_user_id INT)
BEGIN
    -- Exception Handler
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        RESIGNAL;
    END;
    -- User ID Validation
    IF p_user_id IS NULL OR NOT EXISTS (
        SELECT 1
        FROM `USER`
        WHERE User_ID = p_user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid User ID: User does not exist.';
    END IF;
    -- Retrieve Workout Summary
    SELECT
        P.Performance_ID,
        P.User_ID,
        W.Workout_ID,
        W.Workout_Name,
        W.Week_Number,
        W.Day_Number,
        P.Exercise_ID,
        P.Date,
        P.Sets,
        P.Reps,
        P.Weight,
        P.Duration,
        P.Distance,
        P.Status AS Performance_Status
    FROM PERFORMANCE P
    INNER JOIN WORKOUT W
        ON P.Workout_ID = W.Workout_ID
    WHERE P.User_ID = p_user_id
    ORDER BY P.Date;
END $$
DELIMITER ;

CALL User_Workout_Summary(1);
CALL User_Workout_Summary(999);
CALL User_Workout_Summary(NULL);
CALL User_Workout_Summary(-1);
CALL User_Workout_Summary(21);




-- Stored Procedure 2 – User Fitness Dashboard

DELIMITER $$
DROP PROCEDURE IF EXISTS User_Fitness_Dashboard $$
CREATE PROCEDURE User_Fitness_Dashboard(IN p_user_id INT)
BEGIN
    -- Exception Handler
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        RESIGNAL;
    END;
    -- User ID Validation
    IF p_user_id IS NULL OR NOT EXISTS (
        SELECT 1
        FROM `USER`
        WHERE User_ID = p_user_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid User ID: User does not exist.';
    END IF;
    -- 1. Workout Statistics
    SELECT
        COUNT(*) AS Total_Workout_Sessions,
        COALESCE(SUM(CASE
            WHEN Status = 'Completed' THEN 1
            ELSE 0
        END), 0) AS Completed_Workouts,
        COALESCE(SUM(CASE
            WHEN Status = 'Pending' THEN 1
            ELSE 0
        END), 0) AS Pending_Workouts
    FROM PERFORMANCE
    WHERE User_ID = p_user_id;
    -- 2. Fitness Goal Statistics
    SELECT
        COUNT(*) AS Total_Fitness_Goals,
        COALESCE(SUM(CASE
            WHEN Status = 'Completed' THEN 1
            ELSE 0
        END), 0) AS Completed_Goals,

        COALESCE(SUM(CASE
            WHEN Status = 'Active' THEN 1
            ELSE 0
        END), 0) AS Active_Goals
    FROM FITNESS_GOAL
    WHERE User_ID = p_user_id;
    -- 3. Total Workout Volume
    SELECT
        COALESCE(
            SUM(Sets * Reps * COALESCE(Weight, 0)),
            0
        ) AS Total_Workout_Volume
    FROM PERFORMANCE

    WHERE User_ID = p_user_id;
    -- 4. Latest Workout Date
    SELECT
        MAX(Date) AS Latest_Workout_Date
    FROM PERFORMANCE
    WHERE User_ID = p_user_id;
    -- 5. User's Program Details
    SELECT DISTINCT
        PR.Program_ID,
        PR.Title AS Program_Name,
        PR.Type AS Program_Type,
        PR.Duration,
        PR.Status AS Program_Status
    FROM USER_PROGRAM UP
    INNER JOIN PROGRAM PR
        ON UP.Program_ID = PR.Program_ID
    WHERE UP.User_ID = p_user_id;
END $$
DELIMITER ;

CALL User_Fitness_Dashboard(1);
CALL User_Fitness_Dashboard(999);
CALL User_Fitness_Dashboard(NULL);
CALL User_Fitness_Dashboard(-1);
CALL User_Fitness_Dashboard(21);




