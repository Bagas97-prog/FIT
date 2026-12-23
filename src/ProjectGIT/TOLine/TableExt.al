tableextension 50203 "Additional data TO Line" extends "Transfer Line"
{
    fields
    {
        field(50200; "Quantity Per Bag"; Decimal)
        {
            Caption = 'Quantity Per Bag';
            DataClassification = ToBeClassified;
        }
        modify("Qty. to Ship")
        {
            trigger OnAfterValidate()
            var
                IUOM: Record "Item Unit of Measure";
            begin
                IUOM.SetRange("Item No.", Rec."Item No.");
                IUOM.SetRange(Code, 'BAG');
                if IUOM.FindFirst then begin
                    "Quantity Per Bag" := "Qty. to Ship" / IUOM."Qty. per Unit of Measure";
                end;
            end;
        }
        field(50201; "No SO"; Code[20])
        {
            Caption = 'No SO';
            DataClassification = ToBeClassified;
            TableRelation = "Sales Header"."No." where("Document Type" = const(Order), status = const(Released));
            trigger OnValidate()
            var
                SO: Record "Sales Header";
            begin
                if rec."No SO" = '' then begin
                    rec."No PO" := '';
                    rec.TOP := '';
                end
                else begin
                    SO.SetRange("No.", Rec."No SO");
                    SO.FindFirst();
                    Rec."No PO" := SO."External Document No.";
                    Rec.TOP := SO."Payment Terms Code";
                end;
            end;
        }
        field(50202; "No PO"; Text[200])
        {
            Caption = 'No PO';
            DataClassification = ToBeClassified;
        }
        field(50203; "TOP"; Code[20])
        {
            Caption = 'TOP';
            DataClassification = ToBeClassified;
        }
        field(50204; "Inventory Value"; Decimal)
        {
            Caption = 'Inventory Value';
            FieldClass = FlowField;
            CalcFormula = sum("Value Entry"."Cost Amount (Actual)" where("Order No." = field("Document No."), "Order Line No." = field("Line No."), "Location Code" = filter('IN-TRANSIT')));
        }
        // field(50205; "No SO Line"; Integer)
        // {
        //     Caption = 'No SO Line';
        //     DataClassification = ToBeClassified;
        //     TableRelation = "Sales Line"."Line No." where("Document Type" = const(Order), "Document No." = field("No SO"), "No." = field("Item No."), "Remaining Quantity GIT" = filter('>0'));
        // }
        // field(50206; "Remaining Quantity GIT"; Decimal)
        // {
        //     Caption = 'Remaining Quantity GIT';
        //     fieldclass = FlowField;
        //     calcformula = lookup("Sales Line"."Remaining Quantity GIT" where("Document Type" = const(Order), "Document No." = field("No SO"), "Line No." = field("No SO Line")));
        // }
    }
}