table 50213 "SPPB Header"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "SPPB No."; Code[30])
        {
            Caption = 'SPPB No.';
            DataClassification = ToBeClassified;
        }
        field(2; "WS No."; Code[35])
        {
            Caption = 'WS No.';
            DataClassification = ToBeClassified;
        }
        field(3; "RunNo"; Integer)
        {
            Caption = 'RunNo';
            DataClassification = ToBeClassified;
        }
        field(4; "Already Picked"; Boolean)
        {
            Caption = 'Already Picked';
            DataClassification = ToBeClassified;
        }
        field(5; "Fullfilled"; Boolean)
        {
            Caption = 'Fullfilled';
            DataClassification = ToBeClassified;
        }
        field(6; "Registered Pick No."; Code[30])
        {
            Caption = 'Registered Pick No.';
            DataClassification = ToBeClassified;
        }
        field(7; "Location Code"; code[20])
        {
            Caption = 'Location Code';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Location: Record Location;
                LocationAddress: Record "Location Address";
            begin
                if Rec."Location Code" <> '' then begin
                    Location.Get(Rec."Location Code");
                    Rec."Location Name" := Location.Name;
                    LocationAddress.Reset();
                    LocationAddress.SetRange("Location Code", Rec."Location Code");
                    if LocationAddress.FindFirst() then Rec."Location Address" := LocationAddress."Location Address" else Rec."Location Address" := '';
                end else begin
                    Rec."Location Name" := '';
                    Rec."Location Address" := '';
                end;
            end;
        }
        field(8; "Location Name"; text[150])
        {
            Caption = 'Location Name';
            DataClassification = ToBeClassified;
        }
        field(9; "Location Address"; text[350])
        {
            Caption = 'Location Address';
            DataClassification = ToBeClassified;
            tableRelation = "Location Address"."Location Address" where("Location Code" = field("Location Code"));
            ValidateTableRelation = false;
        }
        // ----------------------------------------------------------
        // ----------------------------------------------------------
        // ----------------------------------------------------------
        field(10; "Contact"; Text[100])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }
        field(11; "Phone No"; Text[30])
        {
            Caption = 'Phone No';
            DataClassification = ToBeClassified;
        }
        field(12; "Estimasi Tanggal Kirim"; Date)
        {
            Caption = 'Estimasi Tanggal Kirim';
            DataClassification = ToBeClassified;
        }
        field(13; "Masa Berlaku"; Date)
        {
            Caption = 'Masa Berlaku';
            DataClassification = ToBeClassified;
        }
        field(14; "Keterangan"; Code[30])
        {
            Caption = 'Keterangan';
            DataClassification = ToBeClassified;
        }
        field(15; "Expeditions"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Vehicle Type"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "No Kendaraan"; text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Driver"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Lokasi Pengambilan Barang"; Text[200])
        {
            Caption = 'Lokasi Pengambilan Barang';
            DataClassification = ToBeClassified;
        }
        field(20; "Container No."; Text[50])
        {
            Caption = 'Container No.';
            DataClassification = ToBeClassified;
        }
        field(21; "Seal No."; Text[50])
        {
            Caption = 'Seal No.';
            DataClassification = ToBeClassified;
        }
        field(22; "Memo No."; Text[50])
        {
            Caption = 'Memo No.';
            DataClassification = ToBeClassified;
        }
        field(23; "BL No."; Text[50])
        {
            Caption = 'BL No.';
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "SPPB No.")
        {
            Clustered = true;
        }
    }

}