tableextension 50211 "Posted Sales Shipment Line Ext" extends "Sales Shipment Line"
{
    fields
    {
        field(50200; "Customer"; Text[100])
        {
            Caption = 'Customer';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Header"."Ship-to Name" where("No." = field("Document No.")));
        }
        field(50201; "TOP"; Code[10])
        {
            Caption = 'TOP';
            FieldClass = FlowField;
            CalcFormula = lookup("Sales Shipment Header"."Payment Terms Code" where("No." = field("Document No.")));
        }
    }

}