tableextension 50219 "Sales Line Ext IT" extends "Sales Line"
{
    fields
    {
        field(50200; "ParentCustomerCode"; Code[30])
        {
            Caption = 'ParentCustomerCode';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Customer Code" where("No." = field("Sell-to Customer No.")));
        }
        field(50201; "ParentCustomerName"; Text[300])
        {
            Caption = 'ParentCustomerName';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer."Parent Customer Name" where("No." = field("Sell-to Customer No.")));
        }
        field(50202; "External Document No."; Code[50])
        {
            Caption = 'External Document No.';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."External Document No." where("No." = field("Document No.")));
        }
        field(50203; "Quantity BSO"; Decimal)
        {
            Caption = 'Quantity BSO';
            FieldClass = FlowField;
            CalcFormula = Lookup("Sales Line".Quantity where("Document Type" = const("Blanket Order"), "Document No." = field("Blanket Order No."), "Line No." = field("Blanket Order Line No.")));
        }
        // field(50204; "Disc. Lv. 3 (%)"; Decimal)
        // {
        //     Caption = 'Disc. Lv. 3 (%)';
        //     DataClassification = ToBeClassified;
        // }
        field(50204; "Disc. Lv. 3 Amount"; Decimal)
        {
            Caption = 'Disc. Lv. 3 Amount';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                CalculateDiscLv3Amount();
            end;
        }
        field(50205; "PACKAGING CATEGORY"; Option)
        {
            Caption = 'PACKAGING CATEGORY';
            DataClassification = ToBeClassified;
            OptionMembers = "-","BIG PACK";
        }

    }
    local procedure CalculateDiscLv3Amount()
    var
        TotalDiscount: Decimal;
    begin
        TotalDiscount := ("Line Discount Amount" - xRec."Disc. Lv. 3 Amount") + "Disc. Lv. 3 Amount";
        Validate("Line Discount Amount", TotalDiscount);
    end;
}