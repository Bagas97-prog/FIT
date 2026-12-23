report 50204 "Surat Perintah Pengeluaran"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/SuratPerintahPengeluaran.rdl';
    Caption = 'Surat Perintah Pengeluaran';
    // WordMergeDataItem = "Transfer Shipment Header";
    dataset
    {
        dataitem("Warehouse Shipment Header"; "Warehouse Shipment Header")
        {
            column(No_; "No.") { }
            column(SO_No; "SO No") { }
            column(Contact; Contact) { }
            column(Phone_No; "Phone No") { }
            column(Estimasi_Tanggal_Kirim; "Estimasi Tanggal Kirim") { }
            column(Masa_Berlaku; "Masa Berlaku") { }
            column(Keterangan; Keterangan) { }
            column(Ship_to_Name; "Customer Name.") { }
            column(Ship_to_Address; "Customer Address") { }
            column(Ship_to_Address_2; "Customer Address 2") { }
            column(Expeditions; Expeditions) { }
            column(Vehicle_Type; "Vehicle Type") { }
            column(No_Kendaraan; "No Kendaraan") { }
            column(Driver; Driver) { }
            column(SO_Location_Code; "SO Location Code") { }
            column(LocationName; "SO Location Name") { }
            column(LocationAddress; "SO Location Address") { }
            column(LocationAddress2; "SO Location Address 2") { }
            column(Lokasi_Pengambilan_Barang; "Lokasi Pengambilan Barang") { }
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
            dataitem("Warehouse Shipment Line"; "Warehouse Shipment Line")
            {
                DataItemLink = "No." = field("No.");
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
    procedure NoPO(SourceType: Enum "Warehouse Activity Source Document"; SourceNo: Code[20]; SourceLineNo: Integer): Code[35]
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
}