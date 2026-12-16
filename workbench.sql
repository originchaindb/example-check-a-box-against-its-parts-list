-- Check a box against its parts list
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.kits (id TEXT PRIMARY KEY, listed BIGINT, packed BIGINT);

INSERT INTO unishop.kits VALUES ('Stool', 4, 3), ('Chair', 4, 4), ('Desk', 4, 6);

SELECT id, packed - listed AS balance
FROM unishop.kits
ORDER BY id;

SELECT id, listed - packed AS shortage
FROM unishop.kits
WHERE packed < listed;
