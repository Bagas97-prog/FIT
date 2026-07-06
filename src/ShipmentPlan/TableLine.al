table 50207 "Shipment Plan Head Line"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Plan No."; Code[20])
        {
            Caption = 'Plan No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            Caption = 'Line No';
            DataClassification = ToBeClassified;
        }
        field(3; "SO No"; Code[20])
        {
            Caption = 'BSO No';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = filter("Blanket Order"), "External Document No." = field("PO NO"));
        }
        field(4; "Customer"; Text[100])
        {
            Caption = 'Customer';
            DataClassification = ToBeClassified;
        }
        field(5; "Ship to"; Text[100])
        {
            Caption = 'Ship to';
            DataClassification = ToBeClassified;
        }
        field(6; "PO NO"; Code[35])
        {
            Caption = 'PO NO';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."External Document No." where("Document Type" = filter("Blanket Order"));
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                SH: Record "Sales Header";
                Location: Record Location;
            begin
                SH.Reset();
                SH.SetRange("External Document No.", rec."PO NO");
                SH.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
                if SH.FindFirst() then begin
                    rec.Customer := SH."Sell-to Customer Name";
                    rec.TERMS := SH."Payment Terms Code";
                    rec."SO No" := SH."No.";
                    Location.Reset();
                    Location.SetRange(Code, SH."Location Code");
                    if Location.FindFirst() then begin
                        rec."Ship to" := Location.Name;
                    end;
                end;
                if Rec."PO NO" = '' then begin
                    rec."SO No" := '';
                    rec.Customer := '';
                    rec."Ship to" := '';
                    rec.TERMS := '';
                    rec.SKU := '';
                    rec.Area := '';
                    rec.Brand := '';
                    rec.Product := '';
                    rec."Price PO (Rp)" := 0;
                    rec."Order Quantity" := 0;
                    rec."Order Amount" := 0;
                    rec."Outstanding Quantity" := 0;
                    rec."Outstanding Amount" := 0;
                    rec."Sales Quantity" := 0;
                    rec."Sales Amount" := 0;
                    rec."Shipped D1" := 0;
                    rec."Shipped D2" := 0;
                    rec."Shipped D3" := 0;
                    rec."Shipped D4" := 0;
                    rec."Shipped D5" := 0;
                    rec."Shipped D6" := 0;
                    rec."Shipped D7" := 0;
                    rec."Shipped D8" := 0;
                    rec."Plan D1" := 0;
                    rec."Plan D2" := 0;
                    rec."Plan D3" := 0;
                    rec."Plan D4" := 0;
                    rec."Plan D5" := 0;
                    rec."Plan D6" := 0;
                    rec."Plan D7" := 0;
                    rec."Plan D8" := 0;
                end;
            end;
        }
        field(7; "TERMS"; Code[10])
        {
            Caption = 'TERMS';
            DataClassification = ToBeClassified;
        }
        field(8; "SKU"; Code[20])
        {
            Caption = 'SKU';
            DataClassification = ToBeClassified;
            ValidateTableRelation = false;
            TableRelation = "Sales Line"."No." where("Document No." = field("SO No"));
            trigger OnValidate()
            var
                SH: Record "Sales Header";
                SL: Record "Sales Line";
                Dim: Record "Dimension Set Entry";
                DimVal: Record "Dimension Value";
            begin
                SL.Reset();
                SL.SetRange("Document No.", rec."SO No");
                SL.SetRange("No.", rec.SKU);
                if SL.FindFirst() then begin
                    rec.Product := SL.Description;
                    rec."Price PO (Rp)" := SL."Unit Price";
                    Dim.Reset();
                    Dim.SetRange("Dimension Set ID", SL."Dimension Set ID");
                    Dim.SetFilter("Dimension Code", 'AREA');
                    if Dim.FindFirst() then begin
                        DimVal.Reset();
                        DimVal.SetRange(Code, Dim."Dimension Value Code");
                        DimVal.FindFirst();
                        rec."Area" := DimVal.Name;
                    end;
                    Dim.Reset();
                    Dim.SetRange("Dimension Set ID", SL."Dimension Set ID");
                    Dim.SetFilter("Dimension Code", 'BRAND');
                    if Dim.FindFirst() then begin
                        DimVal.Reset();
                        DimVal.SetRange(Code, Dim."Dimension Value Code");
                        DimVal.FindFirst();
                        rec."Brand" := DimVal.Name;
                    end;
                end;
                SH.Reset();
                SH.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
                SH.SetRange("External Document No.", Rec."PO NO");
                if SH.FindSet() then begin
                    rec."Order Amount" := 0;
                    rec."Order Quantity" := 0;
                    repeat
                        SL.Reset();
                        SL.SetRange("Document Type", Enum::"Sales Document Type"::"Blanket Order");
                        SL.SetRange("No.", Rec.SKU);
                        SL.SetRange("Document No.", SH."No.");
                        if SL.FindSet() then begin
                            repeat
                                rec."Order Quantity" := rec."Order Quantity" + SL.Quantity;
                                rec."Order Amount" := rec."Order Amount" + SL.Amount;
                            until SL.Next() = 0;
                        end;
                    until SH.Next() = 0;
                end;
                if Rec.SKU = '' then begin
                    rec.Area := '';
                    rec.Brand := '';
                    rec.Product := '';
                    rec."Price PO (Rp)" := 0;
                    rec."Order Quantity" := 0;
                    rec."Order Amount" := 0;
                    rec."Outstanding Quantity" := 0;
                    rec."Outstanding Amount" := 0;
                    rec."Sales Quantity" := 0;
                    rec."Sales Amount" := 0;
                    rec."Shipped D1" := 0;
                    rec."Shipped D2" := 0;
                    rec."Shipped D3" := 0;
                    rec."Shipped D4" := 0;
                    rec."Shipped D5" := 0;
                    rec."Shipped D6" := 0;
                    rec."Shipped D7" := 0;
                    rec."Shipped D8" := 0;
                    rec."Plan D1" := 0;
                    rec."Plan D2" := 0;
                    rec."Plan D3" := 0;
                    rec."Plan D4" := 0;
                    rec."Plan D5" := 0;
                    rec."Plan D6" := 0;
                    rec."Plan D7" := 0;
                    rec."Plan D8" := 0;
                end;
            end;
        }
        field(9; "Area"; Text[50])
        {
            Caption = 'Area';
            DataClassification = ToBeClassified;
        }
        field(10; "Brand"; Text[50])
        {
            Caption = 'Brand';
            DataClassification = ToBeClassified;
        }
        field(11; "Product"; Text[100])
        {
            Caption = 'Product';
            DataClassification = ToBeClassified;
        }
        field(12; "Price PO (Rp)"; Decimal)
        {
            Caption = 'Price PO (Rp)';
            DataClassification = ToBeClassified;
        }
        field(13; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DataClassification = ToBeClassified;
        }
        field(14; "Outstanding Amount"; Decimal)
        {
            Caption = 'Outstanding Amount';
            DataClassification = ToBeClassified;
        }
        field(15; "Sales Quantity"; Decimal)
        {
            Caption = 'Sales Quantity';
            DataClassification = ToBeClassified;
        }
        field(16; "Sales Amount"; Decimal)
        {
            Caption = 'Sales Amount';
            DataClassification = ToBeClassified;
        }
        field(17; "Order Quantity"; Decimal)
        {
            Caption = 'Order Quantity';
            DataClassification = ToBeClassified;
        }
        field(18; "Order Amount"; Decimal)
        {
            Caption = 'Order Amount';
            DataClassification = ToBeClassified;
        }
        // -------------------------------------------------
        field(19; "Shipped D1"; Decimal)
        {
            Caption = 'Shipped D1';
            DataClassification = ToBeClassified;
        }
        field(20; "Plan D1"; Decimal)
        {
            Caption = 'Plan D1';
            DataClassification = ToBeClassified;
        }
        field(21; "Shipped D2"; Decimal)
        {
            Caption = 'Shipped D2';
            DataClassification = ToBeClassified;
        }
        field(22; "Plan D2"; Decimal)
        {
            Caption = 'Plan D2';
            DataClassification = ToBeClassified;
        }
        field(23; "Shipped D3"; Decimal)
        {
            Caption = 'Shipped D3';
            DataClassification = ToBeClassified;
        }
        field(24; "Plan D3"; Decimal)
        {
            Caption = 'Plan D3';
            DataClassification = ToBeClassified;
        }
        field(25; "Shipped D4"; Decimal)
        {
            Caption = 'Shipped D4';
            DataClassification = ToBeClassified;
        }
        field(26; "Plan D4"; Decimal)
        {
            Caption = 'Plan D4';
            DataClassification = ToBeClassified;
        }
        field(27; "Shipped D5"; Decimal)
        {
            Caption = 'Shipped D5';
            DataClassification = ToBeClassified;
        }
        field(28; "Plan D5"; Decimal)
        {
            Caption = 'Plan D5';
            DataClassification = ToBeClassified;
        }
        field(29; "Shipped D6"; Decimal)
        {
            Caption = 'Shipped D6';
            DataClassification = ToBeClassified;
        }
        field(30; "Plan D6"; Decimal)
        {
            Caption = 'Plan D6';
            DataClassification = ToBeClassified;
        }
        field(31; "Shipped D7"; Decimal)
        {
            Caption = 'Shipped D7';
            DataClassification = ToBeClassified;
        }
        field(32; "Plan D7"; Decimal)
        {
            Caption = 'Plan D7';
            DataClassification = ToBeClassified;
        }
        field(33; "Shipped D8"; Decimal)
        {
            Caption = 'Shipped D8';
            DataClassification = ToBeClassified;
        }
        field(34; "Plan D8"; Decimal)
        {
            Caption = 'Plan D8';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Plan No.", "Line No")
        {
            Clustered = true;
        }
    }
}