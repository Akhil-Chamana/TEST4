namespace db.commons;

using { cuid, managed } from '@sap/cds/common';

// --------------------
// Reusable annotations
// --------------------
annotation UI {
    Label       : String;
    Filterable  : Boolean;
    Sortable    : Boolean;
    ReadOnly    : Boolean;
}

// --------------------
// Common types
// --------------------
type ID       : UUID @cds.valid.length:36;
type Name50   : String(50);
type Name100  : String(100);
type Description255 : String(255);
type Price    : Decimal(10,2);
type Quantity : Integer;
type Stock    : Integer;
type CreatedAt : DateTime @cds.on.insert:$now;
type ModifiedAt : DateTime @cds.on.insert:$now @cds.on.update:$now;

// --------------------
// Common entities / references
// --------------------
entity ProductBase : cuid, managed {
    name        : Name100;
    description : Description255;
    price       : Price;
    stock       : Stock;
    category    : Name50;
    imageURL    : String(255);
    rating      : Decimal(2,1);
}

entity CustomerBase : cuid, managed {
    name            : Name100;
    email           : String(100);
    phoneNumber     : String(20);
    address         : String(255);
    loyaltyPoints   : Integer;
    membershipLevel : String(50);
}

entity OrderBase : cuid, managed {
    orderDate       : DateTime @cds.on.insert:$now;
    totalAmount     : Price;
    status          : String(20);
    paymentMethod   : String(50);
    shippingAddress : String(255);
}

entity OrderItemBase : cuid, managed {
    quantity  : Quantity;
    unitPrice : Price;
}
