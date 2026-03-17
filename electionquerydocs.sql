use elections;

-- 1. Group By Clause
-- Question: How can we aggregate results to see high-level totals by state or political alliance
-- Query 1 (Alliance Summary): Calculates the total seats won by each major alliance nationally.

SELECT party_alliance, SUM(won) AS TOTAL_SEATS_WON 
FROM partywise_results
GROUP BY party_alliance;

-- identifies the total number of parliamentary seats available in every state.

select s.state as state_name, count(cr.parliament_constituency) as total_seats
from constituencywise_results cr
inner join statewise_results sr on cr.parliament_constituency = sr.parliament_constituency
inner join states s on sr.state_id = s.state_id
group by s.state;

-- 2. having clause
-- question: how do we filter aggregated groups, such as finding states or alliances with a high volume of wins?

-- query 1 (high seat states): shows only the states that have more than 30 parliamentary seats.

select state, count(constituency) as total_seats 
from statewise_results 
group by state 
having count(constituency) > 30;

-- query 2 (strong alliances): filters for alliances that have secured more than 100 seats in total.

select party_alliance, sum(won) as total_won 
from partywise_results 
group by party_alliance 
having sum(won) > 100;

-- 3. order by clause
-- question: how can we rank parties and candidates based on their numerical success or vote counts?

-- query 1 (party success): lists all political parties ranked from the most to least seats won.

select party, won 
from partywise_results 
order by won desc;

-- identifies the top 5 candidates who received the highest number of electronic votes.

select candidate, evm_votes 
from constituencywise_details 
order by evm_votes desc 
limit 5;

-- 4. where clause
-- question: how do we extract specific records for a particular constituency or candidate performance?

-- query 1 (constituency spotlight): retrieves the leading candidate and victory margin for the varanasi seat.

select leading_candidate, margin 
from statewise_results 
where constituency = 'varanasi';

-- lists all parties that managed to win exactly one seat nationally.

select party, won 
from partywise_results 
where won = 1;

-- 5. logical operators
-- question: how do we filter results using specific lists (in) or multiple combined conditions (and/or)?

-- query 1 (alliance filtering): filters for seats won specifically by members of the nda alliance.

select party as party_name, won as seats_won 
from partywise_results 
where party in ('bharatiya janata party - bjp', 'telugu desam - tdp', 'janata dal (united) - jd(u)') 
order by seats_won desc;

-- finds constituencies in gujarat where the results are finalized.

select constituency, status 
from statewise_results 
where state = 'gujarat' and status = 'result declared';

-- 7. union
-- question: how can we combine lists of names or ids from different tables into a single unique result set?

-- query 1 (candidate list): combines names of all leading and trailing candidates into one master list.

select leading_candidate from statewise_results 
union 
select trailing_candidate from statewise_results;

-- 8. joins
-- question: how do we link related tables to analyze vote distributions and candidate party affiliations?

-- query 1 (vote breakdown join): links constituency results with details to see evm vs. postal votes for amethi.

select cr.constituency_name, cd.evm_votes, cd.postal_votes, cd.candidate
from constituencywise_results cr 
inner join constituencywise_details cd on cr.constituency_id = cd.constituency_id 
where cr.constituency_name = 'amethi';

-- connects winners to their parties to show the winning party name for agra.

select cr.winning_candidate, pr.party, cr.total_votes, cr.margin 
from constituencywise_results cr 
inner join partywise_results pr on cr.party_id = pr.party_id 
where cr.constituency_name = 'agra';

-- 9. subqueries
-- question: how do we perform complex lookups where one query depends on the result of another?

-- subqueries: single row

-- query 1: identifies the party that won the absolute maximum number of seats.

select party, won from partywise_results 
where won = (select max(won) from partywise_results);

-- finds the candidate with the highest margin of victory.

select winning_candidate, margin from constituencywise_results 
where margin = (select max(margin) from constituencywise_results);

-- multiple row subquery

-- query 1: lists constituencies belonging to the top-tier parties (those with >100 seats)

select * from constituencywise_results 
where party_id in (select party_id from partywise_results where won > 100);

-- finds results for all states starting with the letter 'u' (e.g., uttar pradesh, uttarakhand).

select * from statewise_results 
where state_id in (select state_id from states where state like 'u%');

-- 10. window functions
-- question: how can we rank items or calculate running totals within specific groups without collapsing rows?

-- query 1 (alliance ranking): ranks parties by seats won within their respective alliance.

select party, party_alliance, won, 
rank() over (partition by party_alliance order by won desc) as alliance_rank 
from partywise_results;

-- provides a global popularity rank for candidates based on total votes received.

select winning_candidate, total_votes, 
dense_rank() over (order by total_votes desc) as popularity_rank 
from constituencywise_results;

-- 1. aggregate functions
-- these functions allow you to perform calculations on multiple rows to return a single, summary value.

-- count function question: how many candidates contested in a specific constituency (e.g., 'amethi')?

select count(candidate) as total_candidates
from constituencywise_details
where constituency_id = (select constituency_id from constituencywise_results where constituency_name = 'amethi');

-- average function question: what was the average victory margin across all constituencies in the country?

select avg(margin) as average_national_margin
from constituencywise_results;

-- max function question: what was the highest victory margin recorded by any candidate in the 2024 election?

select max(margin) as highest_victory_margin
from constituencywise_results;

-- min function question: what was the narrowest victory margin (the closest contest) in the election?

select min(margin) as narrowest_victory_margin
from constituencywise_results;

-- can we get a unique list of all candidates who either won a seat or secured more than 100,000 evm votes?

-- list of winners from the main results table
select winning_candidate as key_figure, 'winner' as role
from constituencywise_results

union

-- list of high-performing candidates from the details table
select candidate as key_figure, 'high performer' as role
from constituencywise_details
where evm_votes > 100000;

 -- Total seats won by N.D.A Alliance (Case Statement) 
SELECT  SUM(CASE 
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

-- basic sql questions
-- 1. how many total parties participated in the 2024 elections according to the dataset?

select count(party_id) as total_participating_parties 
from partywise_results;

-- 2. what are the names of all constituencies located in the state of 'gujarat'?

select constituency 
from statewise_results 
where state = 'gujarat';

-- 3. who was the winning candidate for the 'lucknow' parliamentary constituency?

select winning_candidate 
from constituencywise_results 
where constituency_name = 'lucknow';

-- 4. what is the total number of votes (evm + postal) received by the winner in 'varanasi'?

select total_votes 
from constituencywise_results 
where constituency_name = 'varanasi';

select state 
from states 
where state_id = 's24';

