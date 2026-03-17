select * from constituencywise_details; 
select count(*) from constituencywise_details;
DESCRIBE constituencywise_details;

select * from constituencywise_results;
select count(*) from constituencywise_results;
DESCRIBE constituencywise_results;

select * from partywise_results;
select count(*) from partywise_results;
DESCRIBE partywise_results;

select * from statewise_results;
select count(*) from statewise_results;
DESCRIBE statewise_results;

select * from states; 
select count(*) from states;
DESCRIBE states;

-- QUERIES

-- Total Seats
SELECT DISTINCT COUNT(Parliament_Constituency) AS TOTAL_SEATS
FROM constituencywise_results;

-- What is the total number of seats available for elections in each state
SELECT s.state as State_Name,
COUNT(cr.parliament_constituency) as Total_Seats
FROM constituencywise_results cr
INNER JOIN statewise_results sr
ON cr.parliament_constituency = sr.parliament_constituency
INNER JOIN states s 
ON sr.state_id = s.state_id
GROUP BY s.state
ORDER BY s.state;

-- Total seats won by N.D.A Alliance
SELECT 
    SUM(CASE 
            WHEN party IN (
                'Bharatiya Janata Party - BJP', 
                'Telugu Desam - TDP', 
				'Janata Dal  (United) - JD(U)',
                'Shiv Sena - SHS', 
                'AJSU Party - AJSUP', 
                'Apna Dal (Soneylal) - ADAL', 
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS', 
                'Janasena Party - JnP', 
				'Janata Dal  (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV', 
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD', 
                'Sikkim Krantikari Morcha - SKM'
            ) THEN Won
            ELSE 0 
        END) AS NDA_Total_Seats_Won
FROM 
    partywise_results;

-- Seats won bny N.D.A Alliance
SELECT 
	party as Party_Name,
    won as Seats_Won
FROM
	Partywise_results
WHERE
	party IN (
			'Bharatiya Janata Party - BJP', 
        'Telugu Desam - TDP', 
		'Janata Dal  (United) - JD(U)',
        'Shiv Sena - SHS', 
        'AJSU Party - AJSUP', 
        'Apna Dal (Soneylal) - ADAL', 
        'Asom Gana Parishad - AGP',
        'Hindustani Awam Morcha (Secular) - HAMS', 
        'Janasena Party - JnP', 
		'Janata Dal  (Secular) - JD(S)',
        'Lok Janshakti Party(Ram Vilas) - LJPRV', 
        'Nationalist Congress Party - NCP',
        'Rashtriya Lok Dal - RLD', 
        'Sikkim Krantikari Morcha - SKM'
		)
ORDER BY Seats_Won DESC;

-- Seats won by I.N.D.I.A Alliance
SELECT 
	SUM(CASE
		WHEN party IN(
					'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
				) THEN Won
				ELSE 0
				END) as INDIA_TOTAL_SEATS
		FROM Partywise_results;
	
-- Seats won by I.N.D.I.A Alliance Individually 
SELECT
	party as Party_Name,
    won as Seats_Won
FROM partywise_results
WHERE party IN (
				'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India  (Marxist) - CPI(M)',
                'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Nat`Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Jammu & Kashmir National Conference - JKN',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
				)
ORDER BY won DESC;

-- Add new column field in table partywise_results to get the Party Allianz as NDA, I.N.D.I.A and OTHER
select * from partywise_results;

ALTER TABLE partywise_results 
ADD party_alliance VARCHAR(50);

UPDATE partywise_results
SET party_alliance = "I.N.D.I.A"
WHERE party IN ('Indian National Congress - INC',
    'Aam Aadmi Party - AAAP',
    'All India Trinamool Congress - AITC',
    'Bharat Adivasi Party - BHRTADVSIP',
    'Communist Party of India  (Marxist) - CPI(M)',
    'Communist Party of India  (Marxist-Leninist)  (Liberation) - CPI(ML)(L)',
    'Communist Party of India - CPI',
    'Dravida Munnetra Kazhagam - DMK',	
    'Indian Union Muslim League - IUML',
    'Jammu & Kashmir National Conference - JKN',
    'Jharkhand Mukti Morcha - JMM',
    'Kerala Congress - KEC',
    'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
    'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
    'Rashtriya Janata Dal - RJD',
    'Rashtriya Loktantrik Party - RLTP',
    'Revolutionary Socialist Party - RSP',
    'Samajwadi Party - SP',
    'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
    'Viduthalai Chiruthaigal Katchi - VCK'
);

UPDATE partywise_results 
SET party_alliance = "NDA"
WHERE party IN ( 'Bharatiya Janata Party - BJP',
    'Telugu Desam - TDP',
    'Janata Dal  (United) - JD(U)',
    'Shiv Sena - SHS',
    'AJSU Party - AJSUP',
    'Apna Dal (Soneylal) - ADAL',
    'Asom Gana Parishad - AGP',
    'Hindustani Awam Morcha (Secular) - HAMS',
    'Janasena Party - JnP',
    'Janata Dal  (Secular) - JD(S)',
    'Lok Janshakti Party(Ram Vilas) - LJPRV',
    'Nationalist Congress Party - NCP',
    'Rashtriya Lok Dal - RLD',
    'Sikkim Krantikari Morcha - SKM'
);

UPDATE partywise_results
SET party_alliance = "OTHER"
WHERE party_alliance IS NULL;

-- Total Seats won by each Alliance
SELECT 
party_alliance,
SUM(won) AS TOTAL_SEATS_WON FROM partywise_results
GROUP BY party_alliance;

-- Winning candidate's name, their party name, total votes, and the margin of victory for a specific state and constituency?
SELECT
cr.winning_candidate,
pr.party,
cr.total_votes,
cr.margin,
s.state,
cr.constituency_name
FROM
constituencywise_results cr INNER JOIN partywise_results pr ON cr.party_id = pr.party_id
INNER JOIN statewise_results sr ON cr.parliament_constituency = sr.parliament_constituency
INNER JOIN states s ON sr.state_id = s.state_id
WHERE cr.constituency_name = 'AGRA';

-- What is the distribution of EVM votes versus postal votes for candidates in a specific constituency?
SELECT
cr.constituency_name,
cd.EVM_votes,
cd.postal_votes,
cd.total_votes,
cd.candidate
FROM 
constituencywise_results cr INNER JOIN constituencywise_details cd
ON cr.constituency_id = cd.constituency_id 
WHERE cr.constituency_name = 'AMETHI';

-- Which parties won the most seats in s State, and how many seats did each party win?
SELECT  p.Party,
COUNT(cr.Constituency_ID) AS Seats_Won
FROM  constituencywise_results cr
JOIN partywise_results p ON cr.Party_ID = p.Party_ID
JOIN statewise_results sr ON cr.Parliament_Constituency = sr.Parliament_Constituency
JOIN states s ON sr.State_ID = s.State_ID
WHERE s.state = 'Maharashtra'
GROUP BY p.Party
ORDER BY Seats_Won DESC;

-- What is the total number of seats won by each party alliance (NDA, I.N.D.I.A, and OTHER) in each state for the India Elections 2024
SELECT 
s.State AS State_Name,
SUM(CASE WHEN p.party_alliance = 'NDA' THEN 1 ELSE 0 END) AS NDA_Seats_Won,
SUM(CASE WHEN p.party_alliance = 'I.N.D.I.A' THEN 1 ELSE 0 END) AS INDIA_Seats_Won,
SUM(CASE WHEN p.party_alliance = 'OTHER' THEN 1 ELSE 0 END) AS OTHER_Seats_Won
FROM constituencywise_results cr
JOIN partywise_results p ON cr.Party_ID = p.Party_ID
JOIN statewise_results sr ON cr.Parliament_Constituency = sr.Parliament_Constituency
JOIN states s ON sr.State_ID = s.State_ID
WHERE s.state = 'Maharashtra'
GROUP BY s.State;

-- Identify the total number of administrative units (States and UTs) in the master table.
SELECT COUNT(*) AS Total_States_and_UTs FROM states;

-- List all constituencies specifically in the state of 'Kerala' from the statewise_results table.
SELECT Constituency FROM statewise_results WHERE State = 'Gujarat';

-- Find the Leading Candidate and their Margin of victory for the 'Varanasi' constituency.
SELECT Leading_Candidate, Margin 
FROM statewise_results 
WHERE Constituency = 'Varanasi';

-- Retrieve the names of parties that won exactly 1 seat nationally.
SELECT Party, Won 
FROM partywise_results 
WHERE Won = 1;

-- List the top 5 candidates who received the highest number of EVM votes in a single constituency.
SELECT Candidate, EVM_Votes 
FROM constituencywise_details 
ORDER BY EVM_Votes DESC 
LIMIT 5;

