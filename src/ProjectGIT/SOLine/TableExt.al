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
        field(50204; "Disc. Lv. 3 Amount"; Decimal)
        {
            Caption = 'Discount Program';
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
        // field(50205; "Discount Program"; Decimal)
        // {
        //     Caption = 'Discount Program';
        //     DataClassification = ToBeClassified;
        //     trigger OnValidate()
        //     begin
        //         CalculateDiscLv3Amount();
        //     end;
        // }
        field(50206; "Status IT"; enum "Sales Document Status")
        {
            Caption = 'Status';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Header"."Status" where("No." = field("Document No.")));
        }
        field(50207; "Remaining RPO Quantity"; Decimal)
        {
            Caption = 'Remaining RPO Quantity';
            DataClassification = ToBeClassified;
        }
        field(50208; "Shipping Billing Address"; Text[400])
        {
            Caption = 'Shipping Billing Address';
            fieldclass = FlowField;
            calcformula = lookup("Sales Header"."Shipping Billing Address" where("No." = field("Document No.")));
        }
        field(50209; "PO Customer Date"; Date)
        {
            Caption = 'PO Customer Date';
            fieldclass = FlowField;
            calcformula = lookup("Sales Header"."PO Customer Date" where("No." = field("Document No.")));
        }
        field(50210; "Tender"; Text[200])
        {
            Caption = 'Tender';
            fieldclass = FlowField;
            calcformula = lookup("Sales Header"."Tender" where("No." = field("Document No.")));
        }
        field(50211; "PO Number"; Code[50])
        {
            Caption = 'PO Number';
            fieldclass = FlowField;
            calcformula = lookup("Sales Header"."No. PO Customer" where("No." = field("Document No.")));
        }
        field(50212; "Terms"; Code[20])
        {
            Caption = 'Terms';
            fieldclass = FlowField;
            calcformula = lookup("Sales Header"."Payment Terms Code" where("No." = field("Document No.")));
        }
        field(50213; "PO Date Received"; Date)
        {
            Caption = 'PO Date Received';
            DataClassification = ToBeClassified;
        }
        field(50214; "Deadline Delivery Date Start"; Date)
        {
            Caption = 'Deadline Delivery Date Start';
            DataClassification = ToBeClassified;
        }
        field(50215; "Deadline Delivery Date End"; Date)
        {
            Caption = 'Deadline Delivery Date End';
            DataClassification = ToBeClassified;
        }
        field(50216; "Document Date"; Date)
        {
            Caption = 'Document Date';
            fieldclass = FlowField;
            calcformula = lookup("Sales Header"."Document Date" where("No." = field("Document No.")));
        }
        field(50217; "Remaining Quantity GIT"; Decimal)
        {
            Caption = 'Remaining Quantity GIT';
            DataClassification = ToBeClassified;
        }
    }
    local procedure CalculateDiscLv3Amount()
    var
        DiscountProgramBefore: Decimal;
        DiscountProgramAfter: Decimal;
        TotalDiscount: Decimal;
    begin
        message('Calculating Total Discount for Line No. %1', Rec."Line No.");
        message('Line Discount Amount: %1', "Line Discount Amount");
        message('xRec Discount Program: %1', xRec."Disc. Lv. 3 Amount");
        message('Discount Program: %1', "Disc. Lv. 3 Amount");
        DiscountProgramBefore := xRec."Disc. Lv. 3 Amount" * Quantity;
        DiscountProgramAfter := "Disc. Lv. 3 Amount" * Quantity;
        TotalDiscount := ("Line Discount Amount" - DiscountProgramBefore) + DiscountProgramAfter;
        Validate("Line Discount Amount", TotalDiscount);
    end;
}