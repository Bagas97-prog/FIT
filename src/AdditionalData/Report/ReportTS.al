report 50200 "Transfer Shipment Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/TransferShipment.rdl';
    Caption = 'Transfer Shipment';
    WordMergeDataItem = "Transfer Shipment Header";
    dataset
    {
        dataitem("Transfer Shipment Header"; "Transfer Shipment Header")
        {
            column(Transfer_from_City; "Transfer-from City") { }
            column(Posting_Date; "Posting Date") { }
            column(Customer_Name_; "Customer Name.") { }
            column(Customer_Address; "Customer Address") { }
            column(Customer_Address_2; "Customer Address 2") { }
            column(Today; workdate()) { }
            column(Transfer_to_Name; "Transfer-to Name") { }
            column(Transfer_to_Address; "Transfer-to Address") { }
            column(Transfer_to_Address_2; "Transfer-to Address 2") { }
            column(Transfer_to_City; "Transfer-to City") { }
            column(Transfer_to_Contact; "Transfer-to Contact") { }
            column(No_; "No.") { }
            column(Memo_No_; "Memo No.") { }
            column(Vehicle_Type; "Vehicle Type") { }
            column(No_Kendaraan; "No Kendaraan") { }
            column(Container_No_; "Container No.") { }
            column(Seal_No_; "Seal No.") { }
            column(Driver; Driver) { }
            column(Expeditions; Expeditions) { }
            column(Total_Bag; "Total Bag") { }
            column(Total_Quantity; "Total Quantity") { }
            dataitem("Company Information"; "Company Information")
            {
                column(Picture; Picture) { }
                column(Name; Name) { }
                column(Address; Address) { }
                column(Address_2; "Address 2") { }
                column(Country_Region_Code; "Country/Region Code") { }
                column(Post_Code; "Post Code") { }
                column(City; City) { }
                column(Phone_No_; "Phone No.") { }
                column(Fax_No_; "Fax No.") { }
            }
            dataitem("Transfer Shipment Line"; "Transfer Shipment Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemLinkReference = "Transfer Shipment Header";
                DataItemTableView = where(Description = filter(<> ''));
                column(Description; Description) { }
                column(Description_2; "Description 2") { }
                column(No_PO; "No PO") { }
                column(No_SO; "No SO") { }
                column(Quantity; Quantity) { }
                column(Line_No_; "Line No.") { }
                column(Quantity_Bag; "Quantity Bag") { }
                dataitem("Item Ledger Entry"; "Item Ledger Entry")
                {
                    DataItemTableView = where("Lot No." = filter(<> ''));
                    DataItemLink = "Document No." = field("Document No."), "Item No." = field("Item No."), "Location Code" = field("In-Transit Code"), "Document Line No." = field("Line No.");
                    DataItemLinkReference = "Transfer Shipment Line";
                    column(Lot_No_; "Lot No.") { }
                    column(Quantity__Base_; "Quantity") { }
                }
            }
        }
    }
}