-- SQLite 3. Fictional inputs. Run in an empty database.
CREATE TABLE evidence(source TEXT, available INTEGER, prior REAL, current REAL, comp REAL);
INSERT INTO evidence VALUES ('call',800,NULL,NULL,0.04),('filing',915,100,112,NULL);
CREATE VIEW results AS WITH times(t) AS (VALUES (830),(930))
SELECT t,ROUND(100*(MAX(current)/MAX(prior)-1),2) AS total_growth_pct,100*MAX(comp) AS comparable_pct,
MAX(current)-MAX(prior)*(1+MAX(comp)) AS new_store_millions FROM times LEFT JOIN evidence ON available<=t GROUP BY t;
SELECT * FROM results;
