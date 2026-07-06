tableextension 50200 "Additional data TO" extends "Transfer Header"
{
    fields
    {
        field(50200; "Customer No."; Code[20])
        {
            TableRelation = Customer."No.";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if "Customer No." <> '' then begin
                    Customer.SetRange("No.", "Customer No.");
                    Customer.FindFirst();
                    "Customer No." := Customer."No.";
                    "Customer Name." := Customer.Name;
                    "Customer Address" := Customer.Address;
                    "Customer Address 2" := Customer."Address 2";
                end
                else begin
                    "Customer No." := '';
                    "Customer Name." := '';
                    "Customer Address" := '';
                    "Customer Address 2" := '';
                end;
            end;
        }
        field(50201; "Customer Name."; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50202; "Customer Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50203; "Customer Address 2"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(50204; "No Kendaraan"; text[10])
        {
            DataClassification = ToBeClassified;
        }
        field(50205; "Vehicle Type"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50206; "Container No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50207; "Seal No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50208; "Driver"; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50209; "Memo No."; text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50210; "BL No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50211; "Expeditions"; Text[50])
        {
            DataClassification = ToBeClassified;
        }

        field(50212; "Expeditions No"; Code[20])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                Ven: Record Vendor;
            begin
                if "Expeditions No" <> '' then begin
                    Ven.Reset();
                    Ven.SetRange("No.", rec."Expeditions No");
                    Ven.FindFirst();
                    Rec.Expeditions := Ven.Name;
                end
                else begin
                    Rec.Expeditions := '';
                end;
            end;
        }
        field(50213; "SO No"; Code[30])
        {
            Caption = 'SO No';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = filter('Order'));
            trigger OnValidate()
            var
                SH: Record "Sales Header";
            begin
                SH.Reset();
                SH.SetRange(SH."No.", Rec."SO No");
                if SH.FindFirst() then begin
                    Rec."Customer No." := SH."Sell-to Customer No.";
                    Rec."Customer Name." := SH."Ship-to Name";
                    Rec."Customer Address" := SH."Ship-to Address";
                    Rec."Customer Address 2" := SH."Ship-to Address 2";
                end
                else begin
                    Rec."Customer No." := '';
                    Rec."Customer Name." := '';
                    Rec."Customer Address" := '';
                    Rec."Customer Address 2" := '';
                end;
            end;
        }
    }

}