tableextension 50204 "Additional data WS" extends "Warehouse Shipment Header"
{
    fields
    {
        // Changes
        field(50201; "Customer No."; Code[250])
        {
            DataClassification = ToBeClassified;
        }
        field(50202; "Customer Name."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50203; "Customer Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50204; "Customer Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50206; "No Kendaraan"; text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50207; "Vehicle Type"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50208; "Container No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50209; "Seal No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50210; "Driver"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50211; "Memo No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50212; "BL No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50213; "Expeditions"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50214; "SO No"; Code[30])
        {
            Caption = 'SO No';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = filter('Order'));
            trigger OnValidate()
            var
                SH: Record "Sales Header";
                Loc: Record Location;
            begin
                if Rec."SO No" = '' then begin
                    Rec.Contact := '';
                    Rec."Phone No" := '';
                    Rec."Estimasi Tanggal Kirim" := 0D;
                    Rec."Masa Berlaku" := 0D;
                    Rec.Keterangan := '';
                    Rec."Customer No." := '';
                    Rec."Customer Name." := '';
                    Rec."Customer Address" := '';
                    Rec."Customer Address 2" := '';
                    Rec."SO Location Code" := '';
                    Rec."SO Location Name" := '';
                    Rec."SO Location Address" := '';
                    Rec."SO Location Address 2" := '';
                end
                Else begin
                    SH.Reset();
                    SH.SetRange(SH."No.", Rec."SO No");
                    if SH.FindFirst() then begin
                        Rec.Contact := SH."Ship-to Contact";
                        Rec."Phone No" := SH."Sell-to Phone No.";
                        Rec."Estimasi Tanggal Kirim" := SH."Requested Delivery Date";
                        Rec."Masa Berlaku" := SH."Due Date";
                        Rec.Keterangan := SH."Shortcut Dimension 1 Code";
                        Rec."Customer No." := SH."Sell-to Customer No.";
                        Rec."Customer Name." := SH."Ship-to Name";
                        Rec."Customer Address" := SH."Ship-to Address";
                        Rec."Customer Address 2" := SH."Ship-to Address 2";
                        Rec."SO Location Code" := SH."Location Code";
                        if Loc.Get(Rec."SO Location Code") then begin
                            Rec."SO Location Name" := Loc.Name;
                            Rec."SO Location Address" := Loc.Address;
                            Rec."SO Location Address 2" := Loc."Address 2";
                        end else begin
                            Rec."SO Location Name" := '';
                            Rec."SO Location Address" := '';
                            Rec."SO Location Address 2" := '';
                        end;
                    end
                    else begin
                        Rec.Contact := '';
                        Rec."Phone No" := '';
                        Rec."Estimasi Tanggal Kirim" := 0D;
                        Rec."Masa Berlaku" := 0D;
                        Rec.Keterangan := '';
                        Rec."Customer No." := '';
                        Rec."Customer Name." := '';
                        Rec."SO Location Address" := '';
                        Rec."SO Location Address 2" := '';
                        Rec."SO Location Code" := '';
                        Rec."SO Location Name" := '';
                        Rec."SO Location Address" := '';
                        Rec."SO Location Address 2" := '';
                    end;
                end;
            end;
        }
        field(50215; "Contact"; Text[100])
        {
            Caption = 'Contact';
            DataClassification = ToBeClassified;
        }

        field(50216; "Phone No"; Text[30])
        {
            Caption = 'Phone No';
            DataClassification = ToBeClassified;
        }
        field(50217; "Estimasi Tanggal Kirim"; Date)
        {
            Caption = 'Estimasi Tanggal Kirim';
            DataClassification = ToBeClassified;
        }
        field(50218; "Masa Berlaku"; Date)
        {
            Caption = 'Masa Berlaku';
            DataClassification = ToBeClassified;
        }
        field(50219; "Keterangan"; Code[30])
        {
            Caption = 'Keterangan';
            DataClassification = ToBeClassified;
        }

        field(50223; "SO Location Code"; Code[10])
        {
            Caption = 'SO Location Code';
            DataClassification = ToBeClassified;
            TableRelation = Location.Code;
            trigger OnValidate()
            var
                Loc: Record Location;
            begin
                if Loc.Get(Rec."SO Location Code") then begin
                    Rec."SO Location Name" := Loc.Name;
                    Rec."SO Location Address" := Loc.Address;
                    Rec."SO Location Address 2" := Loc."Address 2";
                end else begin
                    Rec."SO Location Name" := '';
                    Rec."SO Location Address" := '';
                    Rec."SO Location Address 2" := '';
                end;
            end;
        }
        field(50224; "SO Location Name"; Text[100])
        {
            Caption = 'SO Location Name';
            DataClassification = ToBeClassified;
        }
        field(50225; "SO Location Address"; Text[100])
        {
            Caption = 'SO Location Address';
            DataClassification = ToBeClassified;
        }
        field(50226; "SO Location Address 2"; Text[100])
        {
            Caption = 'SO Location Address 2';
            DataClassification = ToBeClassified;
        }

        field(50227; "Lokasi Pengambilan Barang"; Text[200])
        {
            Caption = 'Lokasi Pengambilan Barang';
            DataClassification = ToBeClassified;
        }

        field(50228; "SO BST"; Text[200])
        {
            Caption = 'SO BST';
            DataClassification = ToBeClassified;
        }

        field(50229; "SPPB No"; code[50])
        {
            Caption = 'SPPB No';
            DataClassification = ToBeClassified;
        }
    }

}