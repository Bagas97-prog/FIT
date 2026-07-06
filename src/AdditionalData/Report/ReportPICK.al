report 50201 "PICK Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/Picking.rdl';
    Caption = 'Pick';
    WordMergeDataItem = "Warehouse Activity Header";
    dataset
    {
        dataitem("Warehouse Activity Header"; "Warehouse Activity Header")
        {
            column(Customer_Name_; "Customer Name.") { }
            column(Customer_Address; "Customer Address") { }
            column(Customer_Address_2; "Customer Address 2") { }
            column(SystemCreatedAt; SystemCreatedAt) { }
            column(No_; "No.") { }
            column(Location_Code; "Location Code") { }
            column(Memo_No_; "Memo No.") { }
            column(Customer_PO; "Customer PO") { }
            column(Vehicle_Type; "Vehicle Type") { }
            column(No_Kendaraan; "No Kendaraan") { }
            column(Container_No_; "Container No.") { }
            column(Seal_No_; "Seal No.") { }
            column(Driver; Driver) { }
            column(Expeditions; Expeditions) { }
            dataitem("Warehouse Activity Line"; "Warehouse Activity Line")
            {
                DataItemLink = "No." = field("No.");
                DataItemLinkReference = "Warehouse Activity Header";

                column(Action_Type; "Action Type") { }
                column(Whse__Document_No_; "Whse. Document No.") { }
                column(Item_No_; "Item No.") { }
                column(Bin_Code; "Bin Code") { }
                column(Description; Description) { }
                column(Qty__to_Handle; "Qty. to Handle") { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Lot_No_; "Lot No.") { }
            }
        }
    }
    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(NoOfCopies; NoOfCopies)
                    {
                        ApplicationArea = Location;
                        Caption = 'No. of Copies';
                        ToolTip = 'Specifies how many copies of the document to print.';
                    }
                    field(ShowInternalInfo; ShowInternalInfo)
                    {
                        ApplicationArea = Location;
                        Caption = 'Show Internal Information';
                        ToolTip = 'Specifies if you want the printed report to show information that is only for internal use.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        PostingDateCaption = 'Posting Date';
        ShptMethodDescCaption = 'Shipment Method';
    }

    var
        DimSetEntry1: Record "Dimension Set Entry";
        DimSetEntry2: Record "Dimension Set Entry";
        TransferFromAddr: array[8] of Text[100];
        TransferToAddr: array[8] of Text[100];
        CopyText: Text[30];
        DimText: Text[120];
        OldDimText: Text[75];
        Continue: Boolean;

        Text000: Label 'COPY';
        Text001: Label 'Transfer Order %1';
        Text002: Label 'Page %1';
        HdrDimensionsCaptionLbl: Label 'Header Dimensions';
        LineDimensionsCaptionLbl: Label 'Line Dimensions';
        TransferOrderNoCaptionLbl: Label 'Transfer Order No.';

    protected var
        ShipmentMethod: Record "Shipment Method";
        FormatAddr: Codeunit "Format Address";
        NoOfCopies: Integer;
        NoOfLoops: Integer;
        OutputNo: Integer;
        ShowInternalInfo: Boolean;
}