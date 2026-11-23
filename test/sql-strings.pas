{$mode delphi}{$H+}
//  Grammar fixture: SQL string literals for injections.scm.
//   Each literal starts with a paired SQL keyword so the injection query
//   paints it as SQL: SELECT..FROM, INSERT INTO, UPDATE..SET, DELETE FROM,
//   CREATE TABLE, ALTER TABLE, DROP TABLE, EXECUTE PROCEDURE, MERGE INTO.
//   A prose string ('Select a file to continue') is included as a negative
//   case and must NOT be injected.
//   Compiles with: fpc -B sql-strings.pas 
program sql_strings;

const
  QSelect = 'SELECT id, name FROM users WHERE active = 1 ORDER BY name';
  QInsert = 'INSERT INTO users (id, name) VALUES (1, ''bob'')';
  QUpdate = 'UPDATE users SET name = ''amy'' WHERE id = 1';
  QDelete = 'DELETE FROM sessions WHERE expires < NOW()';
  QCreate = 'CREATE TABLE logs (id INTEGER PRIMARY KEY, msg VARCHAR(255))';
  QAlter  = 'ALTER TABLE logs ADD COLUMN level INTEGER';
  QDrop   = 'DROP TABLE IF EXISTS tmp_cache';
  QExec   = 'EXECUTE PROCEDURE recalc_stats(2024)';
  QMerge  = 'MERGE INTO inventory t USING incoming i ON t.sku = i.sku WHEN MATCHED THEN UPDATE SET t.qty = i.qty';
  Prose   = 'Select a file to continue';  { negative case: no injection }

begin
  WriteLn(QSelect);
  WriteLn(QInsert);
  WriteLn(QUpdate);
  WriteLn(QDelete);
  WriteLn(QCreate);
  WriteLn(QAlter);
  WriteLn(QDrop);
  WriteLn(QExec);
  WriteLn(QMerge);
  WriteLn(Prose);
end.
