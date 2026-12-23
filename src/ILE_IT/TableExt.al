tableextension 50222 "Item Ledger Entry Ext" extends "Item Ledger Entry"
{
    fields
    {
        field(50200; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            FieldClass = FlowField;
            CalcFormula = Lookup("Value Entry"."Gen. Prod. Posting Group" where("Item Ledger Entry No." = field("Entry No.")));
        }
    }

}