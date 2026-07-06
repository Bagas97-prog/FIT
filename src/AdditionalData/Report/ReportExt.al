reportextension 50201 "Surat Jalan - HFI Ext" extends "Surat Jalan - HFI"
{
    dataset
    {
        add("Sales Shipment Header")
        {
            column(SO_BST; "SO BST") { }
        }
    }
}