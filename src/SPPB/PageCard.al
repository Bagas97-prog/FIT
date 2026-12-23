page 50228 "SPPB Card"
{
    Caption = 'Caption';
    PageType = Card;
    // ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "SPPB Header";
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Editable = not Rec."Already Picked";
                // field("SPPB No."; Rec."SPPB No.") { ApplicationArea = All; }
                field("WS No."; Rec."WS No.") { Editable = false; ApplicationArea = All; }
                field("Registered Pick No."; Rec."Registered Pick No.") { Editable = false; ApplicationArea = All; }
                field("Location Code"; Rec."Location Code") { Editable = false; ApplicationArea = All; }
                field("Location Name"; Rec."Location Name") { Editable = false; ApplicationArea = All; }
                field("Location Address"; Rec."Location Address") { ApplicationArea = All; LookupPageId = "Location Address Part"; }
                field("Already Picked"; Rec."Already Picked") { Editable = false; ApplicationArea = All; }
                field(Contact; Rec.Contact) { ApplicationArea = All; }
                field("Phone No"; Rec."Phone No") { ApplicationArea = All; }
                field("Estimasi Tanggal Kirim"; Rec."Estimasi Tanggal Kirim") { ApplicationArea = All; }
                field("Masa Berlaku"; Rec."Masa Berlaku") { ApplicationArea = All; }
                field(Expeditions; Rec.Expeditions) { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("Vehicle Type"; Rec."Vehicle Type") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("No Kendaraan"; Rec."No Kendaraan") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("Container No."; Rec."Container No.") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("BL No."; Rec."BL No.") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("Seal No."; Rec."Seal No.") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field(Driver; Rec.Driver) { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("Memo No."; Rec."Memo No.") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field("Lokasi Pengambilan Barang"; Rec."Lokasi Pengambilan Barang") { Editable = not Rec."Already Picked"; ApplicationArea = All; }
                field(Keterangan; Rec.Keterangan) { multiLine = true; Editable = not Rec."Already Picked"; ApplicationArea = All; }
            }
            part(Lines; "SPPB Lines")
            {
                SubPageLink = "No." = field("SPPB No.");
                ApplicationArea = Warehouse;
                Editable = not Rec."Already Picked";
            }
        }
    }
}