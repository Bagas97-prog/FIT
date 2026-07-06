tableextension 50212 "Employee Ledger Entry Ext" extends "Employee Ledger Entry"
{
    fields
    {
        field(50200; "External Document No."; Code[35])
        {
            Caption = 'External Document No.';
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Gen. Journal Line"."External Document No." where("Document No." = field("Document No."), "Posting Date" = field("Posting Date")));
        }

    }

}