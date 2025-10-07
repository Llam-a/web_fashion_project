RESTORE DATABASE [FashionShop]
FROM DISK = 'C:\var\opt\mssql\backup\FashionShop.bak'
WITH MOVE 'FashionShop_Data' TO 'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\FashionShop.mdf',
     MOVE 'FashionShop_Log' TO 'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\FashionShop.ldf',
     REPLACE;
