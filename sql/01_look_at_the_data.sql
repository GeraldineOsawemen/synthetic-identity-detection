-- Question: Which applicants share the same SSN and phone number?
-- Why it matters: One SSN should belong to only one person, so an SSN
--   shared by several applicants may point to synthetic identities.
-- What I learned: Both searches returned the same 3 applicants, born 11
--  to 22 years apart, so a typo is unlikely. One clue alone isn't proof;
--   checking a second clue reduces false positives.

SELECT name, birth_year, phone, loan_amount
FROM applicants
WHERE ssn = '000-22-2222';

SELECT name, ssn
FROM applicants
WHERE phone = '555-0199';
