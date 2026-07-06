reportextension 50204 PurchaseRequisitionExt extends PurchaseRequisition
{
    dataset
    {
        add("Purchase Requisition Header")
        {
            column(Expected_Receipt_Date; "Expected Receipt Date") { }
            column(Warehouse_Loading; "Warehouse Loading") { }
            column(Delivery_Address; "Delivery Address") { }
        }
        add("Purchase Requisition Line")
        {
            column(UOM; "Unit of Measure Code") { }
            column(Description_2; "Description 2") { }
        }
    }
}