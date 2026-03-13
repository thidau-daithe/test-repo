USE [BeerMovie];
GO

/*
    Tai khoan test duoc seed san trong he thong

    Admin
    - Username: admin
    - Password: Admin@123

    Seller
    - Username: seller
    - Password: Seller@123

    Customer
    - Username: customer
    - Password: Customer@123
*/

SELECT
    Id,
    Username,
    FullName,
    Email,
    Role,
    IsActive,
    CreatedAt
FROM Users
WHERE Username IN ('admin', 'seller', 'customer')
ORDER BY Id;
GO

SELECT TOP (10)
    b.Id,
    u.Username,
    b.Status,
    b.TotalAmount,
    b.CreatedAt
FROM Bookings b
INNER JOIN Users u ON u.Id = b.UserId
ORDER BY b.CreatedAt DESC;
GO
