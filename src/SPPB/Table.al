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
        }
        // field(7; "Customer No."; Code[20])
        // {
        //     TableRelation = Customer."No.";
        //     DataClassification = ToBeClassified;
        //     trigger OnValidate()
        //     var
        //         Customer: Record Customer;
        //     begin
        //         if "Customer No." <> '' then begin
        //             Customer.SetRange("No.", "Customer No.");
        //             Customer.FindFirst();
        //             "Customer No." := Customer."No.";
        //             "Customer Name." := Customer.Name;
        //             "Customer Address" := Customer.Address;
        //             "Customer Address 2" := Customer."Address 2";
        //         end
        //         else begin
        //             "Customer No." := '';
        //             "Customer Name." := '';
        //             "Customer Address" := '';
        //             "Customer Address 2" := '';
        //         end;
        //     end;
        // }
        // field(8; "Customer Name."; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(9; "Customer Address"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(10; "Customer Address 2"; Text[100])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(11; "No Kendaraan"; text[10])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(12; "Vehicle Type"; text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(13; "Container No."; text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(14; "Seal No."; text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(15; "Driver"; text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(16; "Memo No."; text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(17; "BL No."; Text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(18; "Expeditions"; Text[50])
        // {
        //     DataClassification = ToBeClassified;
        // }
        // field(19; "Expeditions No"; Code[20])
        // {
        //     TableRelation = Vendor."No.";
        //     DataClassification = ToBeClassified;
        //     trigger OnValidate()
        //     var
        //         Ven: Record Vendor;
        //     begin
        //         if "Expeditions No" <> '' then begin
        //             Ven.Reset();
        //             Ven.SetRange("No.", rec."Expeditions No");
        //             Ven.FindFirst();
        //             Rec.Expeditions := Ven.Name;
        //         end
        //         else begin
        //             Rec.Expeditions := '';
        //         end;
        //     end;
        // }
        // field(20; "SO No"; Code[30])
        // {
        //     Caption = 'SO No';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Sales Header"."No." where("Document Type" = filter('Order'));
        //     trigger OnValidate()
        //     var
        //         SH: Record "Sales Header";
        //     begin
        //         SH.Reset();
        //         SH.SetRange(SH."No.", Rec."SO No");
        //         if SH.FindFirst() then begin
        //             Rec."Customer No." := SH."Sell-to Customer No.";
        //             Rec."Customer Name." := SH."Ship-to Name";
        //             Rec."Customer Address" := SH."Ship-to Address";
        //             Rec."Customer Address 2" := SH."Ship-to Address 2";
        //         end
        //         else begin
        //             Rec."Customer No." := '';
        //             Rec."Customer Name." := '';
        //             Rec."Customer Address" := '';
        //             Rec."Customer Address 2" := '';
        //         end;
        //     end;
        // }
    }
    keys
    {
        key(PK; "SPPB No.")
        {
            Clustered = true;
        }
    }

}