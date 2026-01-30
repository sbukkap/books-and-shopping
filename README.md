# BookShoppingCartMvc

A sample ASP.NET Core MVC bookstore application demonstrating a shopping cart workflow and basic admin management features.

## Tech stack 🧑‍💻

   - Dotnet core mvc (.Net 9)
   - MS SQLServer 2022 (Database)
   - Entity Framework Core (ORM)
   - Identity Core (Authentication)
   - Bootstrap 5 (frontend)

## Tools I have used and their alternative

- Visual Studio 2022 (Alternatives (.NET SDK + VS Code or .NET SDK + JetBrains Rider)
- Microsoft Sql Server Management Studio (Alternative Azure data studio or you can just execute sql from terminal)



## How to run the project?🌐

1. Open the command prompt. Go to a directory where you want to clone this project. Use this command to clone the project.

# BookShoppingCartMvc

A sample ASP.NET Core MVC bookstore showing a shopping-cart flow and basic admin management features.

## Overview

- Browse books by genre and view details.
- Add books to a shopping cart and complete checkout (no payment gateway included).
- User registration and authentication via ASP.NET Core Identity.
- Admin area: manage orders, update stock, and view reports (top-selling books).

## Tech stack

- ASP.NET Core MVC (.NET 9)
- Entity Framework Core
- MS SQL Server
- ASP.NET Core Identity
- Bootstrap 5

## Tools

- Visual Studio 2022 (or use .NET SDK + VS Code / JetBrains Rider)
- SQL Server Management Studio or Azure Data Studio

## Quick start

1. Clone the repository:

```bash
git clone https://github.com/rd003/BookShoppingCart-Mvc
```

2. Open `BookShoppingCartMvc.sln` in Visual Studio or your preferred IDE.

3. Update the connection string in `appsettings.json`:

```json
"ConnectionStrings": {
  "conn": "data source=YOUR_SERVER_NAME;initial catalog=BookShoppingCartMvc; integrated security=true;encrypt=false"
}
```

4. Run the project. On first run the app will create the database and seed example data (including an admin account).

Default admin credentials (for demo):

```text
username: admin@gmail.com
password: Admin@123
```

## Features

- Book listing and search
- Genre management
- Add/update/delete books (admin)
- Shopping cart and checkout flow
- Order management and status updates (admin)
- Stock display and updates (admin)
- Reports: top-selling books

## Screenshots

1.Homepage

![homepage](./screenshots/1.jpg)

![cart](./screenshots/7.jpg)

8.Order success

![order_suceess](./screenshots/8_order_success.jpg)

9.Admin Login

![Admin Login](./screenshots/9_admin_login.jpg)

10.Admin Dashboard

![Admin Dashboard](./screenshots/10%20admin%20dashboard.jpg)

11.Orders

![Orders](./screenshots/11%20admin%20orders.jpg)

12.Order Detail

![Order Detail](./screenshots/12%20admin%20order%20detail.jpg)

13.Update Order Status

![Update Order Status](./screenshots/13%20Update%20Order%20Status.jpg)

14.Display Stock

![Display Stock](./screenshots/14%20%20display%20stock.jpg)

15.Update Stock

![Update Stock](./screenshots/15%20update%20stock.jpg)

16.Display Genre

![Display Genre](./screenshots/16%20display%20genres.jpg)

17.Add Genre

![Add Genre](./screenshots/17%20add%20genre.jpg)

18.Update Genre

![Update Genre](./screenshots/18%20Update%20Genre.jpg)

19.Display Books

![Display Books](./screenshots/19%20display%20books.jpg)

20.Add Book

![Add Book](./screenshots/20%20add%20books.jpg)

21.Update Book

![Update Book](./screenshots/21%20update%20book.jpg)

22.Top Selling Books

![Top Selling Books](./screenshots/22%20top%20selling%20books.jpg)

## Thanks

