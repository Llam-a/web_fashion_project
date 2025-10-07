
-- --------------------------------------------------
-- Entity Designer DDL Script for SQL Server 2005, 2008, 2012 and Azure
-- --------------------------------------------------
-- Date Created: 11/26/2024 23:11:05
-- Generated from EDMX file: C:\Users\PC\source\repos\Web_Fashion\Web_Fashion\Models\Fashion_ShopDbContext.edmx
-- --------------------------------------------------

SET QUOTED_IDENTIFIER OFF;
GO
USE [FashionShop];
GO
IF SCHEMA_ID(N'dbo') IS NULL EXECUTE(N'CREATE SCHEMA [dbo]');
GO

-- --------------------------------------------------
-- Dropping existing FOREIGN KEY constraints
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[FK__UserRoles__RoleI__6754599E]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[UserRolesMapping] DROP CONSTRAINT [FK__UserRoles__RoleI__6754599E];
GO
IF OBJECT_ID(N'[dbo].[FK__UserRoles__UserI__66603565]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[UserRolesMapping] DROP CONSTRAINT [FK__UserRoles__UserI__66603565];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_News_dbo_Category_CategoryId]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[News] DROP CONSTRAINT [FK_dbo_News_dbo_Category_CategoryId];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_OrderDetail_dbo_Order_OrderId]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[OrderDetail] DROP CONSTRAINT [FK_dbo_OrderDetail_dbo_Order_OrderId];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_OrderDetail_dbo_Product_ProductId]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[OrderDetail] DROP CONSTRAINT [FK_dbo_OrderDetail_dbo_Product_ProductId];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_Post_dbo_Category_CategoryId]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Posts] DROP CONSTRAINT [FK_dbo_Post_dbo_Category_CategoryId];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_Product_dbo_ProductCategory_ProductCategoryId]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[Product] DROP CONSTRAINT [FK_dbo_Product_dbo_ProductCategory_ProductCategoryId];
GO
IF OBJECT_ID(N'[dbo].[FK_dbo_ProductImage_dbo_Product_ProductId]', 'F') IS NOT NULL
    ALTER TABLE [dbo].[ProductImage] DROP CONSTRAINT [FK_dbo_ProductImage_dbo_Product_ProductId];
GO

-- --------------------------------------------------
-- Dropping existing tables
-- --------------------------------------------------

IF OBJECT_ID(N'[dbo].[Adv]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Adv];
GO
IF OBJECT_ID(N'[dbo].[Category]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Category];
GO
IF OBJECT_ID(N'[dbo].[Contact]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Contact];
GO
IF OBJECT_ID(N'[dbo].[News]', 'U') IS NOT NULL
    DROP TABLE [dbo].[News];
GO
IF OBJECT_ID(N'[dbo].[Order]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Order];
GO
IF OBJECT_ID(N'[dbo].[OrderDetail]', 'U') IS NOT NULL
    DROP TABLE [dbo].[OrderDetail];
GO
IF OBJECT_ID(N'[dbo].[Posts]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Posts];
GO
IF OBJECT_ID(N'[dbo].[Product]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Product];
GO
IF OBJECT_ID(N'[dbo].[ProductCategory]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ProductCategory];
GO
IF OBJECT_ID(N'[dbo].[ProductImage]', 'U') IS NOT NULL
    DROP TABLE [dbo].[ProductImage];
GO
IF OBJECT_ID(N'[dbo].[Roles]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Roles];
GO
IF OBJECT_ID(N'[dbo].[Statistics]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Statistics];
GO
IF OBJECT_ID(N'[dbo].[Subscribe]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Subscribe];
GO
IF OBJECT_ID(N'[dbo].[sysdiagrams]', 'U') IS NOT NULL
    DROP TABLE [dbo].[sysdiagrams];
GO
IF OBJECT_ID(N'[dbo].[SystemSetting]', 'U') IS NOT NULL
    DROP TABLE [dbo].[SystemSetting];
GO
IF OBJECT_ID(N'[dbo].[UserRolesMapping]', 'U') IS NOT NULL
    DROP TABLE [dbo].[UserRolesMapping];
GO
IF OBJECT_ID(N'[dbo].[Users]', 'U') IS NOT NULL
    DROP TABLE [dbo].[Users];
GO

-- --------------------------------------------------
-- Creating all tables
-- --------------------------------------------------

-- Creating table 'Advs'
CREATE TABLE [dbo].[Advs] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(150)  NOT NULL,
    [Description] nvarchar(500)  NULL,
    [Image] nvarchar(500)  NULL,
    [Link] nvarchar(500)  NULL,
    [Type] int  NOT NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL
);
GO

-- Creating table 'Categories'
CREATE TABLE [dbo].[Categories] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(150)  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [SeoTitle] nvarchar(150)  NULL,
    [SeoDescription] nvarchar(250)  NULL,
    [SeoKeywords] nvarchar(150)  NULL,
    [Position] int  NOT NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [Alias] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL,
    [Link] nvarchar(max)  NULL
);
GO

-- Creating table 'Contacts'
CREATE TABLE [dbo].[Contacts] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Name] nvarchar(150)  NOT NULL,
    [Email] nvarchar(150)  NULL,
    [Website] nvarchar(max)  NULL,
    [Message] nvarchar(4000)  NULL,
    [IsRead] bit  NOT NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [Phone] nvarchar(4000)  NULL
);
GO

-- Creating table 'News'
CREATE TABLE [dbo].[News] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(150)  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [Detail] nvarchar(max)  NULL,
    [Image] nvarchar(max)  NULL,
    [CategoryId] int  NOT NULL,
    [SeoTitle] nvarchar(max)  NULL,
    [SeoDescription] nvarchar(max)  NULL,
    [SeoKeywords] nvarchar(max)  NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [Alias] nvarchar(max)  NULL,
    [IsActive] bit  NOT NULL
);
GO

-- Creating table 'Orders'
CREATE TABLE [dbo].[Orders] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(max)  NOT NULL,
    [CustomerName] nvarchar(max)  NOT NULL,
    [Phone] nvarchar(max)  NOT NULL,
    [Address] nvarchar(max)  NOT NULL,
    [TotalAmount] decimal(18,2)  NOT NULL,
    [Quantity] int  NOT NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [TypePayment] int  NOT NULL,
    [Email] nvarchar(max)  NULL,
    [Status] int  NOT NULL
);
GO

-- Creating table 'OrderDetails'
CREATE TABLE [dbo].[OrderDetails] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [OrderId] int  NOT NULL,
    [ProductId] int  NOT NULL,
    [Price] decimal(18,2)  NOT NULL,
    [Quantity] int  NOT NULL
);
GO

-- Creating table 'Posts'
CREATE TABLE [dbo].[Posts] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(150)  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [Detail] nvarchar(max)  NULL,
    [Image] nvarchar(250)  NULL,
    [CategoryId] int  NOT NULL,
    [SeoTitle] nvarchar(250)  NULL,
    [SeoDescription] nvarchar(500)  NULL,
    [SeoKeywords] nvarchar(250)  NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [Alias] nvarchar(150)  NULL,
    [IsActive] bit  NOT NULL
);
GO

-- Creating table 'Products'
CREATE TABLE [dbo].[Products] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(250)  NOT NULL,
    [ProductCode] nvarchar(50)  NULL,
    [Description] nvarchar(max)  NULL,
    [Detail] nvarchar(max)  NULL,
    [Image] nvarchar(250)  NULL,
    [Price] decimal(18,2)  NOT NULL,
    [PriceSale] decimal(18,2)  NULL,
    [Quantity] int  NOT NULL,
    [IsHome] bit  NOT NULL,
    [IsSale] bit  NOT NULL,
    [IsFeature] bit  NOT NULL,
    [IsHot] bit  NOT NULL,
    [ProductCategoryId] int  NOT NULL,
    [SeoTitle] nvarchar(250)  NULL,
    [SeoDescription] nvarchar(500)  NULL,
    [SeoKeywords] nvarchar(250)  NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [Alias] nvarchar(250)  NULL,
    [IsActive] bit  NOT NULL,
    [ViewCount] int  NOT NULL,
    [OriginalPrice] decimal(18,2)  NOT NULL
);
GO

-- Creating table 'ProductCategories'
CREATE TABLE [dbo].[ProductCategories] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(150)  NOT NULL,
    [Description] nvarchar(max)  NULL,
    [Icon] nvarchar(250)  NULL,
    [SeoTitle] nvarchar(250)  NULL,
    [SeoDescription] nvarchar(500)  NULL,
    [SeoKeywords] nvarchar(250)  NULL,
    [CreatedBy] nvarchar(max)  NULL,
    [CreatedDate] datetime  NOT NULL,
    [ModifiedDate] datetime  NOT NULL,
    [Modifiedby] nvarchar(max)  NULL,
    [Alias] nvarchar(150)  NOT NULL
);
GO

-- Creating table 'ProductImages'
CREATE TABLE [dbo].[ProductImages] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ProductId] int  NOT NULL,
    [Image] nvarchar(max)  NULL,
    [IsDefault] bit  NOT NULL
);
GO

-- Creating table 'Roles'
CREATE TABLE [dbo].[Roles] (
    [Id] nvarchar(128)  NOT NULL,
    [Name] nvarchar(256)  NOT NULL
);
GO

-- Creating table 'Statistics'
CREATE TABLE [dbo].[Statistics] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ThoiGian] datetime  NOT NULL,
    [SoTruyCap] bigint  NOT NULL
);
GO

-- Creating table 'Subscribes'
CREATE TABLE [dbo].[Subscribes] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Email] nvarchar(max)  NOT NULL,
    [CreatedDate] datetime  NOT NULL
);
GO

-- Creating table 'sysdiagrams'
CREATE TABLE [dbo].[sysdiagrams] (
    [name] nvarchar(128)  NOT NULL,
    [principal_id] int  NOT NULL,
    [diagram_id] int IDENTITY(1,1) NOT NULL,
    [version] int  NULL,
    [definition] varbinary(max)  NULL
);
GO

-- Creating table 'SystemSettings'
CREATE TABLE [dbo].[SystemSettings] (
    [SettingKey] nvarchar(50)  NOT NULL,
    [SettingValue] nvarchar(4000)  NULL,
    [SettingDescription] nvarchar(4000)  NULL
);
GO

-- Creating table 'UserRolesMappings'
CREATE TABLE [dbo].[UserRolesMappings] (
    [UserId] nvarchar(128)  NOT NULL,
    [RoleId] nvarchar(128)  NOT NULL,
    [ID] nvarchar(50)  NOT NULL
);
GO

-- Creating table 'Users'
CREATE TABLE [dbo].[Users] (
    [Id] nvarchar(128)  NOT NULL,
    [FullName] nvarchar(max)  NULL,
    [Phone] nvarchar(max)  NULL,
    [Email] nvarchar(256)  NULL,
    [Password] nvarchar(max)  NULL,
    [UserName] nvarchar(256)  NOT NULL
);
GO

-- --------------------------------------------------
-- Creating all PRIMARY KEY constraints
-- --------------------------------------------------

-- Creating primary key on [Id] in table 'Advs'
ALTER TABLE [dbo].[Advs]
ADD CONSTRAINT [PK_Advs]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Categories'
ALTER TABLE [dbo].[Categories]
ADD CONSTRAINT [PK_Categories]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Contacts'
ALTER TABLE [dbo].[Contacts]
ADD CONSTRAINT [PK_Contacts]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'News'
ALTER TABLE [dbo].[News]
ADD CONSTRAINT [PK_News]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Orders'
ALTER TABLE [dbo].[Orders]
ADD CONSTRAINT [PK_Orders]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'OrderDetails'
ALTER TABLE [dbo].[OrderDetails]
ADD CONSTRAINT [PK_OrderDetails]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Posts'
ALTER TABLE [dbo].[Posts]
ADD CONSTRAINT [PK_Posts]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Products'
ALTER TABLE [dbo].[Products]
ADD CONSTRAINT [PK_Products]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'ProductCategories'
ALTER TABLE [dbo].[ProductCategories]
ADD CONSTRAINT [PK_ProductCategories]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'ProductImages'
ALTER TABLE [dbo].[ProductImages]
ADD CONSTRAINT [PK_ProductImages]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Roles'
ALTER TABLE [dbo].[Roles]
ADD CONSTRAINT [PK_Roles]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Statistics'
ALTER TABLE [dbo].[Statistics]
ADD CONSTRAINT [PK_Statistics]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [Id] in table 'Subscribes'
ALTER TABLE [dbo].[Subscribes]
ADD CONSTRAINT [PK_Subscribes]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- Creating primary key on [diagram_id] in table 'sysdiagrams'
ALTER TABLE [dbo].[sysdiagrams]
ADD CONSTRAINT [PK_sysdiagrams]
    PRIMARY KEY CLUSTERED ([diagram_id] ASC);
GO

-- Creating primary key on [SettingKey] in table 'SystemSettings'
ALTER TABLE [dbo].[SystemSettings]
ADD CONSTRAINT [PK_SystemSettings]
    PRIMARY KEY CLUSTERED ([SettingKey] ASC);
GO

-- Creating primary key on [UserId], [RoleId] in table 'UserRolesMappings'
ALTER TABLE [dbo].[UserRolesMappings]
ADD CONSTRAINT [PK_UserRolesMappings]
    PRIMARY KEY CLUSTERED ([UserId], [RoleId] ASC);
GO

-- Creating primary key on [Id] in table 'Users'
ALTER TABLE [dbo].[Users]
ADD CONSTRAINT [PK_Users]
    PRIMARY KEY CLUSTERED ([Id] ASC);
GO

-- --------------------------------------------------
-- Creating all FOREIGN KEY constraints
-- --------------------------------------------------

-- Creating foreign key on [CategoryId] in table 'News'
ALTER TABLE [dbo].[News]
ADD CONSTRAINT [FK_dbo_News_dbo_Category_CategoryId]
    FOREIGN KEY ([CategoryId])
    REFERENCES [dbo].[Categories]
        ([Id])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_News_dbo_Category_CategoryId'
CREATE INDEX [IX_FK_dbo_News_dbo_Category_CategoryId]
ON [dbo].[News]
    ([CategoryId]);
GO

-- Creating foreign key on [CategoryId] in table 'Posts'
ALTER TABLE [dbo].[Posts]
ADD CONSTRAINT [FK_dbo_Post_dbo_Category_CategoryId]
    FOREIGN KEY ([CategoryId])
    REFERENCES [dbo].[Categories]
        ([Id])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_Post_dbo_Category_CategoryId'
CREATE INDEX [IX_FK_dbo_Post_dbo_Category_CategoryId]
ON [dbo].[Posts]
    ([CategoryId]);
GO

-- Creating foreign key on [OrderId] in table 'OrderDetails'
ALTER TABLE [dbo].[OrderDetails]
ADD CONSTRAINT [FK_dbo_OrderDetail_dbo_Order_OrderId]
    FOREIGN KEY ([OrderId])
    REFERENCES [dbo].[Orders]
        ([Id])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_OrderDetail_dbo_Order_OrderId'
CREATE INDEX [IX_FK_dbo_OrderDetail_dbo_Order_OrderId]
ON [dbo].[OrderDetails]
    ([OrderId]);
GO

-- Creating foreign key on [ProductId] in table 'OrderDetails'
ALTER TABLE [dbo].[OrderDetails]
ADD CONSTRAINT [FK_dbo_OrderDetail_dbo_Product_ProductId]
    FOREIGN KEY ([ProductId])
    REFERENCES [dbo].[Products]
        ([Id])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_OrderDetail_dbo_Product_ProductId'
CREATE INDEX [IX_FK_dbo_OrderDetail_dbo_Product_ProductId]
ON [dbo].[OrderDetails]
    ([ProductId]);
GO

-- Creating foreign key on [ProductCategoryId] in table 'Products'
ALTER TABLE [dbo].[Products]
ADD CONSTRAINT [FK_dbo_Product_dbo_ProductCategory_ProductCategoryId]
    FOREIGN KEY ([ProductCategoryId])
    REFERENCES [dbo].[ProductCategories]
        ([Id])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_Product_dbo_ProductCategory_ProductCategoryId'
CREATE INDEX [IX_FK_dbo_Product_dbo_ProductCategory_ProductCategoryId]
ON [dbo].[Products]
    ([ProductCategoryId]);
GO

-- Creating foreign key on [ProductId] in table 'ProductImages'
ALTER TABLE [dbo].[ProductImages]
ADD CONSTRAINT [FK_dbo_ProductImage_dbo_Product_ProductId]
    FOREIGN KEY ([ProductId])
    REFERENCES [dbo].[Products]
        ([Id])
    ON DELETE CASCADE ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK_dbo_ProductImage_dbo_Product_ProductId'
CREATE INDEX [IX_FK_dbo_ProductImage_dbo_Product_ProductId]
ON [dbo].[ProductImages]
    ([ProductId]);
GO

-- Creating foreign key on [RoleId] in table 'UserRolesMappings'
ALTER TABLE [dbo].[UserRolesMappings]
ADD CONSTRAINT [FK__UserRoles__RoleI__6754599E]
    FOREIGN KEY ([RoleId])
    REFERENCES [dbo].[Roles]
        ([Id])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- Creating non-clustered index for FOREIGN KEY 'FK__UserRoles__RoleI__6754599E'
CREATE INDEX [IX_FK__UserRoles__RoleI__6754599E]
ON [dbo].[UserRolesMappings]
    ([RoleId]);
GO

-- Creating foreign key on [UserId] in table 'UserRolesMappings'
ALTER TABLE [dbo].[UserRolesMappings]
ADD CONSTRAINT [FK__UserRoles__UserI__66603565]
    FOREIGN KEY ([UserId])
    REFERENCES [dbo].[Users]
        ([Id])
    ON DELETE NO ACTION ON UPDATE NO ACTION;
GO

-- --------------------------------------------------
-- Script has ended
-- --------------------------------------------------