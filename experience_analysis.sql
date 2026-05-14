create database experience_analysis;
use experience_analysis;
create table policyholders(
policy_id varchar(10) primary key ,
age_entry int not null,
age_current int not null,
gender varchar(15) not null check(gender in ("M","F")),
smoker_status varchar(15) not null check(smoker_status in ('Smoker','Non-Smoker')),
policy_term int not null,
sum_assured decimal(10,2) not null,
in_force tinyint(1) not null check(in_force in(0,1))
);

create table claims(
claim_id varchar(10) primary key,
policy_id varchar(10) not null,
claim_year year not null,
age_at_death int not null,
claim_amount decimal(10,2) not null,
foreign key(policy_id) references policyholders(policy_id));

INSERT INTO policyholders VALUES
('P001', 25, 30, 'M', 'Non-Smoker', 20, 500000, 1),
('P002', 30, 38, 'F', 'Non-Smoker', 15, 300000, 1),
('P003', 35, 42, 'M', 'Smoker',     20, 400000, 1),
('P004', 28, 35, 'F', 'Non-Smoker', 25, 600000, 1),
('P005', 40, 48, 'M', 'Smoker',     15, 250000, 1),
('P006', 22, 27, 'F', 'Non-Smoker', 30, 700000, 1),
('P007', 45, 52, 'M', 'Non-Smoker', 10, 200000, 1),
('P008', 33, 40, 'F', 'Smoker',     20, 350000, 1),
('P009', 50, 57, 'M', 'Smoker',     10, 150000, 0),
('P010', 29, 36, 'F', 'Non-Smoker', 20, 450000, 1),
('P011', 38, 45, 'M', 'Non-Smoker', 15, 500000, 1),
('P012', 42, 50, 'F', 'Smoker',     10, 300000, 0),
('P013', 26, 31, 'M', 'Non-Smoker', 25, 550000, 1),
('P014', 55, 62, 'M', 'Smoker',     10, 100000, 0),
('P015', 31, 39, 'F', 'Non-Smoker', 20, 400000, 1);


INSERT INTO claims VALUES
('C001', 'P009', 2023, 57, 150000),
('C002', 'P012', 2022, 50, 300000),
('C003', 'P014', 2024, 62, 100000);

select*from policyholders;
select*from claims;

select in_force, count(*) as total_policies from policyholders
group by in_force;

select gender, count(*) as total_lives,
sum(sum_assured) as total_exposure from policyholders
where in_force=1 group by gender;

select p.smoker_status, 
count(c.claim_id) as actual_deaths,
count(p.policy_id) as total_lives,
round(count(c.claim_id)*100/count(p.policy_id),2) as mortality_rate_pct
from policyholders p
left join claims c on p.policy_id=c.policy_id
group by p.smoker_status;

SELECT 
    c.claim_id,
    c.claim_year,
    c.age_at_death,
    p.gender,
    p.smoker_status,
    c.claim_amount
FROM claims c
JOIN policyholders p ON c.policy_id = p.policy_id
ORDER BY c.claim_year;
