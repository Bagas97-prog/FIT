report 50202 "SPPB"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/SPPB.rdl';
    Caption = 'SPPB';
    // WordMergeDataItem = "Transfer Shipment Header";
    dataset
    {
        dataitem("SPPB Header"; "SPPB Header")
        {
            column(No_; "SPPB No.") { }
            column(Contact; Contact) { }
            column(Phone_No; "Phone No") { }
            column(Estimasi_Tanggal_Kirim; "Estimasi Tanggal Kirim") { }
            column(Masa_Berlaku; "Masa Berlaku") { }
            column(Keterangan; Keterangan) { }
            column(Expeditions; Expeditions) { }
            column(Vehicle_Type; "Vehicle Type") { }
            column(No_Kendaraan; "No Kendaraan") { }
            column(Driver; Driver) { }
            column(Lokasi_Pengambilan_Barang; "Lokasi Pengambilan Barang") { }
            column(Location_Code; "Location Code") { }
            column(LocationName; "Location Name") { }
            column(LocationAddress; "Location Address") { }
            column(SO_No; GetWSData(1, "WS No.")) { }
            column(Ship_to_Name; GetWSData(2, "WS No.")) { }
            column(Ship_to_Address; GetWSData(3, "WS No.")) { }
            column(Ship_to_Address_2; GetWSData(4, "WS No.")) { }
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
            dataitem(SPPBLine; "SPPB Lines")
            {
                DataItemLink = "No." = field("SPPB No.");
                column(Item_No_; "Item No.") { }
                column(Description; Description) { }
                column(description_2; "Description 2") { }
                column(Quantity; Quantity) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Source_Document; "Source Document") { }
                column(Source_No_; "Source No.") { }
                column(Source_Line_No_; "Source Line No.") { }
                column(NoPO; NoPO("Source Document", "Source No.", "Source Line No.")) { }
            }
        }
    }
    local procedure NoPO(SourceType: Enum "Warehouse Activity Source Document"; SourceNo: Code[20];
                                   SourceLineNo: Integer): Code[35]
    var
        TOL: Record "Transfer Line";
        SO: Record "Sales Header";
    begin
        case SourceType of
            enum::"Warehouse Activity Source Document"::"Sales Order":
                if SO.Get(Enum::"Sales Document Type"::Order, SourceNo) then
                    exit(SO."External Document No.")
                else
                    exit('');
            enum::"Warehouse Activity Source Document"::"Outbound Transfer":
                if TOL.Get(SourceNo, SourceLineNo) then
                    exit(TOL."No PO")
                else
                    exit('');
            else
                exit('');
        end;
    end;

    local procedure GetWSData(Type: Integer; WSno: Code[20]): Text[100]
    var
        WSHeader: Record "Warehouse Shipment Header";
    begin
        WSHeader.Reset();
        WSHeader.Get(WSno);
        case Type of
            1:
                exit(WSHeader."SO No");
            2:
                exit(WSHeader."Customer Name.");
            3:
                exit(WSHeader."Customer Address");
            4:
                exit(WSHeader."Customer Address 2");
        end;
    end;
}