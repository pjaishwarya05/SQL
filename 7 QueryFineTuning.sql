/*Indexing
1.Clustered Indexing - Physical order of rows in a tbl, usually the PK. Only 1 clustered index can be present.
--Useful for searching data in a range
--Disadv: For every insert/delete stmnt, order will be changed
2.Non-Clustered Indexing - A structure that points to the rows in a sorted manner. More than 1 Non-Clustered Indexing can be prsnt.
--Useful for searching data in where stmnt or in joins
--Disadv: Too many indexes can slow down the execution of insert/delete/update stmnts

For Optimization
1. Avoid select * - Reduces memory to hold rows, network transfer
2. Use 'where' before group by and having bcz 'where' reduces the no.of rows to be grouped 

Use Joins instead of SubQueries
--Joins can use indexes more efficiently, so instead of writing SQs, an equivalent join gives the same results.

Avoid functions on Indexed Columns
--Because when a fn is written, it checks for values in all rows and index becomes useless.

Use limit effectively
--Use limit only when you want the top N rows of returned rows
--Always use limit followed by order by to get meaningful results

Use CTE for readability
--Makes the queires look simpler and easy to understand
--Single CTE can be used multiple times in a query

Use 'explain' to understand every execution plan
--Explain cmnd helps you understand how SQL is executing your query

Maintenance Commands
--Can be used periodically to keep the DB fast and clean
--Analyze: Helps the table to check and update statistics
--Check: Checks the tables for any errors
--Optimize: Checks and removes unused spaces 


Avoid large offsets in pagination
--Large offsets slows down the search process, instead use an index*/

