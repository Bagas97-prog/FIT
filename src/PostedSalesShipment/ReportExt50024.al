reportextension 50203 "Surat Jalan Ext" extends "Surat Jalan"
{
    dataset
    {
        add("Sales Shipment Header")
        {
            column(No_Kendaraan; "No Kendaraan") { }
            column(Vehicle_Type; "Vehicle Type") { }
            column(Container_No_; "Container No.") { }
            column(Seal_No_; "Seal No.") { }
            column(Driver; Driver) { }
            column(Memo_No_; "Memo No.") { }
            column(Expeditions; Expeditions) { }
        }
        add("Sales Shipment Line")
        {
            column(PO_No__BST; "PO No. BST") { }
        }
    }
}