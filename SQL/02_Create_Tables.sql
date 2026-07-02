/*============================================================
        RESEARCH LAB
==============================================================*/

CREATE TABLE Research_Lab(
    lab_id INT PRIMARY KEY AUTO_INCREMENT,
    lab_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL,
    established_year YEAR,
    contact_email VARCHAR(100) UNIQUE
);


/*============================================================
        RESEARCHER
==============================================================*/

CREATE TABLE Researcher(
    researcher_id INT PRIMARY KEY AUTO_INCREMENT,

    lab_id INT NOT NULL,

    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),

    email VARCHAR(100) UNIQUE,

    phone VARCHAR(15),

    specialization VARCHAR(100),

    experience_years INT CHECK(experience_years>=0),

    designation VARCHAR(50),

    FOREIGN KEY(lab_id)
    REFERENCES Research_Lab(lab_id)
);


/*============================================================
        EXPERIMENT
==============================================================*/

CREATE TABLE Experiment(

    experiment_id INT PRIMARY KEY AUTO_INCREMENT,

    lab_id INT,

    experiment_name VARCHAR(150) NOT NULL,

    start_date DATE,

    end_date DATE,

    status VARCHAR(30),

    funding_amount DECIMAL(12,2),

    FOREIGN KEY(lab_id)
    REFERENCES Research_Lab(lab_id)

);


/*============================================================
        SUBJECT
==============================================================*/

CREATE TABLE Subject(

    subject_id INT PRIMARY KEY AUTO_INCREMENT,

    first_name VARCHAR(50),

    last_name VARCHAR(50),

    age INT CHECK(age>=18),

    gender VARCHAR(10),

    blood_group VARCHAR(5),

    height DECIMAL(5,2),

    weight DECIMAL(5,2),

    registration_date DATE

);


/*============================================================
        DISEASE
==============================================================*/

CREATE TABLE Disease(

    disease_id INT PRIMARY KEY AUTO_INCREMENT,

    disease_name VARCHAR(100),

    category VARCHAR(100),

    severity_level VARCHAR(20)

);


/*============================================================
        SUBJECT DISEASE
==============================================================*/

CREATE TABLE Subject_Disease(

    subject_id INT,

    disease_id INT,

    diagnosis_date DATE,

    treatment_status VARCHAR(50),

    PRIMARY KEY(subject_id,disease_id),

    FOREIGN KEY(subject_id)
    REFERENCES Subject(subject_id),

    FOREIGN KEY(disease_id)
    REFERENCES Disease(disease_id)

);


/*============================================================
        PRE SCAN TEST
==============================================================*/

CREATE TABLE Pre_Scan_Test(

    test_id INT PRIMARY KEY AUTO_INCREMENT,

    subject_id INT,

    test_date DATE,

    blood_pressure VARCHAR(20),

    sugar_level DECIMAL(5,2),

    neurological_score DECIMAL(5,2),

    FOREIGN KEY(subject_id)
    REFERENCES Subject(subject_id)

);


/*============================================================
        BRAIN SCAN
==============================================================*/

CREATE TABLE Brain_Scan(

    scan_id INT PRIMARY KEY AUTO_INCREMENT,

    subject_id INT,

    experiment_id INT,

    scan_type VARCHAR(50),

    scan_date DATE,

    scan_result TEXT,

    technician_name VARCHAR(100),

    FOREIGN KEY(subject_id)
    REFERENCES Subject(subject_id),

    FOREIGN KEY(experiment_id)
    REFERENCES Experiment(experiment_id)

);


/*============================================================
        BRAIN REGION
==============================================================*/

CREATE TABLE Brain_Region(

    region_id INT PRIMARY KEY AUTO_INCREMENT,

    region_name VARCHAR(100),

    brain_function VARCHAR(200)

);


/*============================================================
        SCAN REGION
==============================================================*/

CREATE TABLE Scan_Region(

    scan_id INT,

    region_id INT,

    activity_level VARCHAR(30),

    observation TEXT,

    PRIMARY KEY(scan_id,region_id),

    FOREIGN KEY(scan_id)
    REFERENCES Brain_Scan(scan_id),

    FOREIGN KEY(region_id)
    REFERENCES Brain_Region(region_id)

);


/*============================================================
        WORKS ON
==============================================================*/

CREATE TABLE Works_On(

    researcher_id INT,

    experiment_id INT,

    role VARCHAR(50),

    PRIMARY KEY(researcher_id,experiment_id),

    FOREIGN KEY(researcher_id)
    REFERENCES Researcher(researcher_id),

    FOREIGN KEY(experiment_id)
    REFERENCES Experiment(experiment_id)

);


/*============================================================
        PARTICIPATION
==============================================================*/

CREATE TABLE Participation(

    experiment_id INT,

    subject_id INT,

    participation_date DATE,

    PRIMARY KEY(experiment_id,subject_id),

    FOREIGN KEY(experiment_id)
    REFERENCES Experiment(experiment_id),

    FOREIGN KEY(subject_id)
    REFERENCES Subject(subject_id)

);


/*============================================================
        NEURAL CONNECTION
==============================================================*/

CREATE TABLE Neural_Connection(

    connection_id INT PRIMARY KEY AUTO_INCREMENT,

    region1_id INT,

    region2_id INT,

    connection_strength DECIMAL(5,2),

    connection_type VARCHAR(50),

    FOREIGN KEY(region1_id)
    REFERENCES Brain_Region(region_id),

    FOREIGN KEY(region2_id)
    REFERENCES Brain_Region(region_id)

);


/*============================================================
        SCAN LOG
==============================================================*/

CREATE TABLE Scan_Log(

    log_id INT PRIMARY KEY AUTO_INCREMENT,

    scan_id INT,

    action_performed VARCHAR(50),

    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY(scan_id)
    REFERENCES Brain_Scan(scan_id)

);