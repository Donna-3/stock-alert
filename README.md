# stock-alert

### What it is: 
stock-alert is a small web application and API that warns store staff which products are about to run out of stock.

### The challenge: 
In the consumer packaged goods (CPG) industry, an empty shelf means a lost sale for both the store and the brand. Out-of-stocks are a costly, well-known problem, and they are easier to prevent when the data shows which products are running low before the shelf is empty.

### What it does:
- Stores sample stores, products, categories and inventory in a MySQL database.
- Calculates days until empty for each product: quantity in store divided by average daily sales.
- Provides a REST API that lists the products at risk of running out in a chosen store.
- Shows the results on a simple web page, with red rows for one day or less and yellow rows for up to two days.

### How to run it:
1. Install Node.js and MySQL, then clone this repository.
2. Run npm install in the project folder.
3. In MySQL Workbench, open database/schema.sql and run it. This creates the stock_alert database with sample data.
4. Create a file named .env in the project folder with these four lines, using your own MySQL password:

```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password_here
DB_NAME=stock_alert
```

5. Run `node server.js`.
6. Open http://localhost:3000 in your browser.

### API endpoints:
| Endpoint | What it returns |
| --- | --- |
| GET /stores | All stores |
| GET /stores/:id/at-risk | Products in one store with fewer than 3 days of stock. Add ?days=2 to change the limit. |

### Technologies

Node.js, Express, MySQL, mysql2, dotenv, HTML, CSS and JavaScript.

### Project structure
- `database/schema.sql` creates the tables and sample data.
- `db.js` connects to MySQL.
- `server.js` defines the API and serves the web page.
- `public/` holds the web page: `index.html`, `style.css` and `app.js`.

### Sample data
All stores, products and sales figures are made up for this project. The three stores sit in Toronto, Montreal and New York.
### Author
Donna Divine.