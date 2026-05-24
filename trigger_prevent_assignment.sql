USE university;

-- Questão 01
CREATE TRIGGER dbo.trigger_prevent_assignment_teaches
ON dbo.teaches
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.teaches t
            ON t.ID = i.ID
            AND t.year = i.year
        GROUP BY i.ID, i.year
        HAVING COUNT(*) >= 2
    )
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR('Instrutor ja possui 2 ou mais atribuicoes neste ano.', 16, 1);
    END
END;
