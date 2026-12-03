-- Q1: Show all respondent records
SELECT *
FROM EV_Adoption_SQL_Ready1;

-- Q2: Show age, gender, income and city type
SELECT Age, Gender, annual_income_us, City_Type
FROM EV_Adoption_SQL_Ready1;

-- Q3: Show the different city types in the dataset
SELECT DISTINCT City_Type
FROM EV_Adoption_SQL_Ready1;

-- Q4: Show the different current car types
SELECT DISTINCT Current_Car_Type
FROM EV_Adoption_SQL_Ready1;

-- Q5: Show the different range anxiety levels
SELECT DISTINCT range_anxiety_le
FROM EV_Adoption_SQL_Ready1;

-- Q6: Use aliases to rename columns in the output

SELECT

    Buyer_ID AS "RESPONDENT_ID",
    annual_income_us AS "ANNUAL_INCOME",
    Will_Buy_EV AS "EV_PURCHASE_INTENTION"
FROM EV_Adoption_SQL_Ready1;

-- Q7: List respondents who are interested in buying an EV
SELECT Buyer_ID, Age, City_Type, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE Will_Buy_EV = 'Yes';

-- Q8: Show respondents aged 40 or above
SELECT Buyer_ID, Age, Gender
FROM EV_Adoption_SQL_Ready1
WHERE Age >= 40;

-- Q9: Show respondents with annual income of 100,000 USD or more
SELECT Buyer_ID, annual_income_us
FROM EV_Adoption_SQL_Ready1
WHERE annual_income_us>= 100000;

-- Q10: Show respondents who have home charging available
SELECT Buyer_ID, home_charging_po
FROM EV_Adoption_SQL_Ready1
WHERE home_charging_po = 'Yes';

-- Q11: Show respondents with high range anxiety
SELECT Buyer_ID, range_anxiety_le, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE range_anxiety_le = 'High';

-- Q12: Show respondents who have home charging and intend to buy an EV
SELECT Buyer_ID, home_charging_po, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE home_charging_po = 'Yes'
  AND Will_Buy_EV = 'Yes';

-- Q13: Show respondents from Urban or Suburban areas
SELECT Buyer_ID, City_Type
FROM EV_Adoption_SQL_Ready1
WHERE City_Type = 'Urban'
   OR City_Type = 'Suburban';

-- Q14: Show respondents who do not intend to buy an EV
SELECT Buyer_ID, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE NOT Will_Buy_EV = 'Yes';

-- Q15: Show respondents who are not from Rural areas and have income below 75,000
SELECT Buyer_ID, City_Type, annual_income_us
FROM EV_Adoption_SQL_Ready1
WHERE NOT City_Type = 'Rural'
  AND annual_income_us < 75000;

-- Q16: Show respondents aged between 25 and 35 (inclusive)
SELECT Buyer_ID, Age, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE Age BETWEEN 25 AND 35;

-- Q17: Show respondents whose range anxiety is Low or Medium
SELECT Buyer_ID, range_anxiety_le
FROM EV_Adoption_SQL_Ready1
WHERE range_anxiety_le IN ('Low', 'Medium');

-- Q18: Show respondents from Urban, Suburban or Rural areas
SELECT Buyer_ID, City_Type
FROM EV_Adoption_SQL_Ready1
WHERE City_Type IN ('Urban', 'Suburban', 'Rural');

-- Q19: Show respondents whose current car is not an SUV or Truck
SELECT Buyer_ID, Current_Car_Type
FROM EV_Adoption_SQL_Ready1
WHERE Current_Car_Type NOT IN ('SUV', 'Truck');

-- Q20: Show respondents with environmental concern scores between 3 and 5
SELECT Buyer_ID, environmental_co, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE environmental_co BETWEEN 3 AND 5;

-- Q21: Show respondents with daily commute between 20 km and 60 km
SELECT Buyer_ID, Daily_Commute_km, Will_Buy_EV
FROM EV_Adoption_SQL_Ready1
WHERE Daily_Commute_km BETWEEN 20 AND 60;
