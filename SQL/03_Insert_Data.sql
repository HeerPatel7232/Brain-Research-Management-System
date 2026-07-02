/*============================================================

            Brain Research Management System
                 File : 03_Insert_Data.sql

Description:
This file inserts sample data into all tables of the
Brain Research Management System database. The data
represents research laboratories, researchers,
experiments, subjects, diseases, scans, brain regions,
and their relationships.

============================================================*/


/*============================================================
                INSERT INTO RESEARCH_LAB
==============================================================*/

INSERT INTO Research_Lab
(lab_name, location, established_year, contact_email)
VALUES
('NeuroLab', 'Ahmedabad', 2012, 'contact@neurolab.com'),
('BrainX Research', 'Bangalore', 2015, 'info@brainx.com'),
('MindTech Labs', 'Mumbai', 2010, 'support@mindtech.com'),
('NeuroVision Center', 'Delhi', 2018, 'hello@neurovision.com'),
('Cognitive Science Lab', 'Pune', 2014, 'admin@cslab.com'),
('Brain Mapping Institute', 'Hyderabad', 2011, 'contact@bmi.com'),
('Synapse Research', 'Chennai', 2016, 'info@synapse.com'),
('Neural Analytics', 'Kolkata', 2013, 'admin@na.com'),
('BrainCare Institute', 'Jaipur', 2017, 'contact@braincare.com'),
('Advanced Neuro Center', 'Surat', 2019, 'support@anc.com');


/*============================================================
                INSERT INTO RESEARCHER
==============================================================*/

INSERT INTO Researcher
(lab_id, first_name, last_name, email, phone,
specialization, experience_years, designation)
VALUES
(1,'Aarav','Sharma','aarav@neurolab.com','9876543210','Neuroscience',8,'Senior Researcher'),
(1,'Priya','Patel','priya@neurolab.com','9876543211','EEG Analysis',5,'Research Associate'),
(2,'Rahul','Verma','rahul@brainx.com','9876543212','Brain Imaging',10,'Lead Scientist'),
(2,'Sneha','Joshi','sneha@brainx.com','9876543213','MRI Analysis',6,'Research Associate'),
(3,'Karan','Mehta','karan@mindtech.com','9876543214','Machine Learning',7,'Data Scientist'),
(3,'Ananya','Desai','ananya@mindtech.com','9876543215','Signal Processing',4,'Research Fellow'),
(4,'Rohan','Kapoor','rohan@neurovision.com','9876543216','PET Scan',9,'Senior Scientist'),
(5,'Neha','Shah','neha@cslab.com','9876543217','Brain Connectivity',5,'Research Associate'),
(6,'Vivek','Singh','vivek@bmi.com','9876543218','Neurobiology',12,'Principal Scientist'),
(7,'Ishita','Trivedi','ishita@synapse.com','9876543219','Cognitive Science',3,'Junior Researcher'),
(8,'Arjun','Patel','arjun@na.com','9876543220','fMRI',8,'Scientist'),
(9,'Pooja','Rana','pooja@braincare.com','9876543221','Neural Networks',6,'Research Associate'),
(10,'Yash','Gupta','yash@anc.com','9876543222','Parkinson Research',9,'Senior Researcher'),
(4,'Harsh','Dave','harsh@neurovision.com','9876543223','EEG',2,'Junior Researcher'),
(5,'Ritika','Soni','ritika@cslab.com','9876543224','Brain Mapping',5,'Scientist');


/*============================================================
                INSERT INTO EXPERIMENT
==============================================================*/

INSERT INTO Experiment
(lab_id, experiment_name, start_date, end_date,
status, funding_amount)
VALUES
(1,'Alzheimer Brain Mapping','2025-01-10','2025-05-30','Completed',850000),
(2,'Parkinson Detection using MRI','2025-02-05','2025-08-15','Running',1200000),
(3,'Stress Analysis using EEG','2025-03-01','2025-07-20','Running',650000),
(4,'Brain Tumor Detection','2025-01-20','2025-06-25','Completed',1450000),
(5,'Memory Retention Study','2025-04-01','2025-10-01','Running',500000),
(6,'Neural Connectivity Analysis','2025-02-15','2025-09-30','Running',980000),
(7,'Sleep Disorder Study','2025-03-12','2025-08-28','Running',700000),
(8,'Epilepsy Detection','2025-01-18','2025-06-12','Completed',920000),
(9,'Depression Brain Activity','2025-05-05','2025-12-15','Running',770000),
(10,'Cognitive Behaviour Analysis','2025-06-01','2025-12-31','Running',890000);

/*============================================================
                INSERT INTO SUBJECT
==============================================================*/

INSERT INTO Subject
(first_name, last_name, age, gender, blood_group, height, weight, registration_date)
VALUES
('Aditi','Patel',24,'Female','A+',165,56,'2025-01-10'),
('Rohan','Sharma',31,'Male','B+',178,74,'2025-01-12'),
('Meera','Joshi',28,'Female','O+',160,52,'2025-01-15'),
('Kunal','Verma',35,'Male','AB+',180,79,'2025-01-18'),
('Sneha','Kapoor',26,'Female','A-',162,55,'2025-01-20'),
('Aryan','Mehta',30,'Male','O-',175,70,'2025-01-22'),
('Pooja','Shah',27,'Female','B+',164,57,'2025-01-25'),
('Vikram','Singh',38,'Male','A+',182,84,'2025-01-28'),
('Nisha','Desai',29,'Female','O+',168,60,'2025-02-01'),
('Harsh','Patel',32,'Male','B-',176,75,'2025-02-03'),
('Anjali','Rana',25,'Female','AB+',163,54,'2025-02-05'),
('Yash','Trivedi',36,'Male','A+',181,82,'2025-02-07'),
('Riya','Dave',23,'Female','O-',159,51,'2025-02-10'),
('Dhruv','Soni',34,'Male','B+',177,76,'2025-02-12'),
('Isha','Gupta',27,'Female','A+',166,58,'2025-02-15'),
('Raj','Pandya',40,'Male','O+',183,87,'2025-02-18'),
('Komal','Bhatt',29,'Female','B-',161,53,'2025-02-20'),
('Nirav','Parikh',33,'Male','AB-',179,80,'2025-02-22'),
('Krupa','Modi',26,'Female','A+',164,55,'2025-02-25'),
('Dev','Panchal',37,'Male','O+',180,83,'2025-02-28');


/*============================================================
                INSERT INTO DISEASE
==============================================================*/

INSERT INTO Disease
(disease_name, category, severity_level)
VALUES
('Alzheimer''s Disease','Neurological','High'),
('Parkinson''s Disease','Neurological','High'),
('Epilepsy','Neurological','Medium'),
('Brain Tumor','Neurological','Critical'),
('Depression','Psychological','Medium'),
('Anxiety Disorder','Psychological','Low'),
('Stroke','Neurological','Critical'),
('Migraine','Neurological','Low'),
('Sleep Disorder','Neurological','Medium'),
('Dementia','Neurological','High');


/*============================================================
            INSERT INTO SUBJECT_DISEASE
==============================================================*/

INSERT INTO Subject_Disease
(subject_id,disease_id,diagnosis_date,treatment_status)
VALUES
(1,6,'2024-11-10','Ongoing'),
(2,2,'2024-10-20','Ongoing'),
(3,8,'2024-12-15','Medication'),
(4,4,'2024-08-30','Under Observation'),
(5,5,'2025-01-05','Therapy'),
(6,3,'2024-09-18','Controlled'),
(7,1,'2024-07-22','Ongoing'),
(8,7,'2024-06-10','Critical Care'),
(9,9,'2024-11-28','Medication'),
(10,10,'2024-10-01','Ongoing'),
(11,6,'2025-01-08','Recovered'),
(12,2,'2024-12-01','Ongoing'),
(13,5,'2025-01-18','Therapy'),
(14,8,'2024-09-25','Medication'),
(15,1,'2024-08-18','Ongoing'),
(16,4,'2024-06-15','Surgery Planned'),
(17,3,'2025-01-10','Controlled'),
(18,9,'2024-11-05','Medication'),
(19,10,'2024-10-12','Ongoing'),
(20,7,'2024-07-30','Recovered');


/*============================================================
            INSERT INTO PRE_SCAN_TEST
==============================================================*/

INSERT INTO Pre_Scan_Test
(subject_id,test_date,blood_pressure,sugar_level,neurological_score)
VALUES
(1,'2025-02-01','120/80',92,8.4),
(2,'2025-02-02','130/85',105,7.8),
(3,'2025-02-03','118/78',88,9.1),
(4,'2025-02-04','140/90',112,6.9),
(5,'2025-02-05','122/80',95,8.7),
(6,'2025-02-06','126/84',99,8.2),
(7,'2025-02-07','135/88',110,7.1),
(8,'2025-02-08','145/92',120,6.5),
(9,'2025-02-09','119/79',90,8.9),
(10,'2025-02-10','124/82',98,8.3),
(11,'2025-02-11','121/80',91,9.0),
(12,'2025-02-12','132/86',107,7.4),
(13,'2025-02-13','117/76',89,9.2),
(14,'2025-02-14','128/83',101,8.0),
(15,'2025-02-15','123/81',94,8.6),
(16,'2025-02-16','142/91',115,6.8),
(17,'2025-02-17','120/79',93,8.8),
(18,'2025-02-18','136/87',109,7.3),
(19,'2025-02-19','125/82',97,8.1),
(20,'2025-02-20','138/89',111,7.0);

/*============================================================
                INSERT INTO BRAIN_SCAN
==============================================================*/

INSERT INTO Brain_Scan
(subject_id, experiment_id, scan_type, scan_date, scan_result, technician_name)
VALUES
(1,1,'fMRI','2025-02-25','Normal frontal activity','Rakesh Kumar'),
(2,2,'MRI','2025-02-26','Signs of Parkinson''s progression','Anita Sharma'),
(3,3,'EEG','2025-02-27','Mild stress patterns detected','Vikas Mehta'),
(4,4,'PET','2025-02-28','Tumor detected in temporal region','Neha Singh'),
(5,5,'EEG','2025-03-01','Memory response within normal limits','Pooja Shah'),
(6,6,'fMRI','2025-03-02','Neural connectivity reduced','Raj Patel'),
(7,7,'EEG','2025-03-03','Abnormal sleep cycles observed','Karan Joshi'),
(8,8,'MRI','2025-03-04','Epileptic focus identified','Amit Verma'),
(9,9,'fMRI','2025-03-05','Reduced emotional response','Priya Mehta'),
(10,10,'PET','2025-03-06','Cognitive decline observed','Rahul Sharma'),
(11,1,'fMRI','2025-03-07','Stable activity','Rakesh Kumar'),
(12,2,'MRI','2025-03-08','Moderate degeneration','Anita Sharma'),
(13,3,'EEG','2025-03-09','Normal brain waves','Vikas Mehta'),
(14,4,'PET','2025-03-10','Minor abnormalities','Neha Singh'),
(15,5,'EEG','2025-03-11','Healthy response','Pooja Shah'),
(16,6,'fMRI','2025-03-12','Reduced connectivity','Raj Patel'),
(17,7,'EEG','2025-03-13','Sleep disturbances','Karan Joshi'),
(18,8,'MRI','2025-03-14','No seizure activity','Amit Verma'),
(19,9,'fMRI','2025-03-15','Emotional imbalance','Priya Mehta'),
(20,10,'PET','2025-03-16','Mild cognitive impairment','Rahul Sharma');


/*============================================================
                INSERT INTO BRAIN_REGION
==============================================================*/

INSERT INTO Brain_Region
(region_name, brain_function)
VALUES
('Frontal Lobe','Decision Making'),
('Parietal Lobe','Sensory Processing'),
('Temporal Lobe','Memory and Hearing'),
('Occipital Lobe','Vision'),
('Cerebellum','Balance and Coordination'),
('Brain Stem','Breathing and Heart Rate'),
('Amygdala','Emotion Processing'),
('Hippocampus','Memory Formation'),
('Thalamus','Sensory Relay'),
('Hypothalamus','Hormone Regulation');


/*============================================================
                INSERT INTO SCAN_REGION
==============================================================*/

INSERT INTO Scan_Region
(scan_id, region_id, activity_level, observation)
VALUES
(1,1,'High','Healthy activity'),
(2,8,'Medium','Memory decline'),
(3,7,'Low','Stress indicators'),
(4,3,'High','Tumor present'),
(5,8,'High','Normal memory'),
(6,9,'Medium','Weak neural signals'),
(7,6,'Low','Irregular sleep response'),
(8,1,'High','Seizure focus'),
(9,7,'Medium','Reduced emotional activity'),
(10,8,'Low','Cognitive impairment'),
(11,2,'High','Normal sensory response'),
(12,5,'Medium','Movement affected'),
(13,4,'High','Visual cortex healthy'),
(14,10,'Low','Hormonal imbalance'),
(15,3,'High','Healthy hearing'),
(16,9,'Medium','Connectivity reduced'),
(17,6,'Low','Abnormal sleep pattern'),
(18,2,'High','Stable sensory response'),
(19,7,'Medium','Anxiety detected'),
(20,8,'Low','Memory affected');


/*============================================================
                INSERT INTO WORKS_ON
==============================================================*/

INSERT INTO Works_On
(researcher_id, experiment_id, role)
VALUES
(1,1,'Lead Researcher'),
(2,1,'Data Analyst'),
(3,2,'Principal Investigator'),
(4,2,'MRI Specialist'),
(5,3,'ML Engineer'),
(6,3,'Signal Analyst'),
(7,4,'PET Specialist'),
(8,5,'Research Associate'),
(9,6,'Principal Scientist'),
(10,7,'Junior Researcher'),
(11,8,'Scientist'),
(12,9,'Research Associate'),
(13,10,'Lead Researcher'),
(14,4,'Assistant'),
(15,5,'Scientist');


/*============================================================
                INSERT INTO PARTICIPATION
==============================================================*/

INSERT INTO Participation
(experiment_id, subject_id, participation_date)
VALUES
(1,1,'2025-02-20'),
(2,2,'2025-02-21'),
(3,3,'2025-02-22'),
(4,4,'2025-02-23'),
(5,5,'2025-02-24'),
(6,6,'2025-02-25'),
(7,7,'2025-02-26'),
(8,8,'2025-02-27'),
(9,9,'2025-02-28'),
(10,10,'2025-03-01'),
(1,11,'2025-03-02'),
(2,12,'2025-03-03'),
(3,13,'2025-03-04'),
(4,14,'2025-03-05'),
(5,15,'2025-03-06'),
(6,16,'2025-03-07'),
(7,17,'2025-03-08'),
(8,18,'2025-03-09'),
(9,19,'2025-03-10'),
(10,20,'2025-03-11');


/*============================================================
                INSERT INTO NEURAL_CONNECTION
==============================================================*/

INSERT INTO Neural_Connection
(region1_id, region2_id, connection_strength, connection_type)
VALUES
(1,2,0.89,'Excitatory'),
(2,3,0.75,'Excitatory'),
(3,4,0.66,'Inhibitory'),
(4,5,0.82,'Excitatory'),
(5,6,0.71,'Inhibitory'),
(6,7,0.93,'Excitatory'),
(7,8,0.88,'Excitatory'),
(8,9,0.79,'Inhibitory'),
(9,10,0.69,'Excitatory'),
(10,1,0.91,'Feedback');

