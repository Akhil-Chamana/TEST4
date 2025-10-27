namespace db;

using {
  cuid,
  managed
} from '@sap/cds/common';

// Product table
entity Products : cuid, managed {
  name         : String(100);
  description  : String(255);
  price        : Decimal(10,2);
  stock        : Integer;
}

// Customer table
entity Customers : cuid, managed {
  name         : String(100);
  email        : String(100);
  address      : String(255);
}

// Order table
entity Orders : cuid, managed {
  customer     : Association to Customers;  // one customer per order
  orderDate    : DateTime @cds.on.insert : $now;
  totalAmount  : Decimal(10,2);
}

// Order items table (connection between order and product)
entity OrderItems : cuid, managed {
  order        : Association to Orders;     // many items per order
  product      : Association to Products;   // product info
  quantity     : Integer;
  unitPrice    : Decimal(10,2);
}

// 🔍 View: Join multiple tables to see full order info
view OrderSummary as
  select from OrderItems
    join Orders     on Orders.ID = OrderItems.ID
    join Products   on Products.ID = OrderItems.ID
    join Customers  on Customers.ID = Orders.ID
  {
    OrderItems.ID        as OrderItemID,
    Customers.name       as CustomerName,
    Products.name        as ProductName,
    Orders.orderDate     as OrderDate,
    OrderItems.quantity  as Quantity,
    OrderItems.unitPrice as UnitPrice,
    Orders.totalAmount   as TotalAmount
  };
