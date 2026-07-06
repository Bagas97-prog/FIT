reportextension 50203 "Surat Jalan Ext" extends "Surat Jalan"
{
    dataset
    {
        add("Sales Shipment Line")
        {
            column(PO_No__BST; "PO No. BST") { }
        }
    }
}