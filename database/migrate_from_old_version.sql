-- OPTIONAL: run ONCE, only if you used the earlier version and want its data.
-- Back up first, then start the new application once so the new tables exist.
USE campusmind_db;

INSERT INTO research_entry (student_id, conversation_id, question, answer, created_at)
SELECT student_id, UUID(),
       TRIM(LEADING 'Question: ' FROM SUBSTRING_INDEX(content, '\nAnswer: ', 1)),
       SUBSTRING(content, LOCATE('\nAnswer: ', content) + 9),
       created_at
FROM academic_memory
WHERE student_id IS NOT NULL AND LOCATE('\nAnswer: ', content) > 0;

INSERT INTO paper_analysis (paper_id, content, partial_text)
SELECT id, analysis, CHAR_LENGTH(extracted_text) > 14000
FROM research_paper
WHERE analysis IS NOT NULL
  AND id NOT IN (SELECT paper_id FROM paper_analysis);
