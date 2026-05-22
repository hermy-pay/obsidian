
```sql
CREATE TABLE basket_a ( a INT PRIMARY KEY, fruit_a VARCHAR (100) NOT NULL ); CREATE TABLE basket_b ( b INT PRIMARY KEY, fruit_b VARCHAR (100) NOT NULL ); INSERT INTO basket_a (a, fruit_a) VALUES (1, 'Apple'), (2, 'Orange'), (3, 'Banana'), (4, 'Cucumber'); INSERT INTO basket_b (b, fruit_b) VALUES (1, 'Orange'), (2, 'Apple'), (3, 'Watermelon'), (4, 'Pear');
```
# Inner Join
![[PostgreSQL-Join-Inner-Join 1.avif]]
``` sql
SELECT a,
	fruit_a,
	b,
	fruit_b
FROM,
	basket_a
INNER JOIN basket_b 
	ON fruit_a = fruit_b;
```

# Left Join
![[PostgreSQL-Join-Left-Join-with-Where.avif]]
![[PostgreSQL-Join-Left-Join.avif]]
```sql
SELECT a, fruit_a, b, fruit_bFROM basket_aLEFT JOIN basket_b ON fruit_a = fruit_bWHERE b IS NULL;
```

# Right Join


![[PostgreSQL-Join-Right-Join.avif]]

```sql
SELECT a, fruit_a, b, fruit_b FROM basket_a RIGHT JOIN basket_b ON fruit_a = fruit_b WHERE a IS NULL;
```

# Outer join
![[PostgreSQL-Join-Full-Outer-Join.avif]]
```sql
SELECT a, fruit_a, b, fruit_b FROM basket_a FULL JOIN basket_b ON fruit_a = fruit_b WHERE a IS NULL OR b IS NULL;
```