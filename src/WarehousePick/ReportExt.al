reportextension 50202 "Printout Picking list Ext" extends "Printout Picking list"
{
    dataset
    {
        add("Warehouse Activity Header")
        {
            column(No_Kendaraan; "No Kendaraan") { }
            column(Driver; Driver) { }
            column(Customer_Name_; "Customer Name.") { }
        }
    }
}