using { db as my } from '../db/vi';

@path: '/sap/odata/terminal'
service CatalogService {
  entity Products      as projection on my.Products;
  entity Customers     as projection on my.Customers;
  entity Orders        as projection on my.Orders;
  entity OrderItems    as projection on my.OrderItems;
  entity OrderSummary  as projection on my.OrderSummary;
}
