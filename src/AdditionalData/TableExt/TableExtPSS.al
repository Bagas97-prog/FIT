tableextension 50208 "Additional data PSS" extends "Sales Shipment Header"
{
    fields
    {
        field(50200; "No Kendaraan"; text[10])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."No Kendaraan" where("Related Posted" = field("No.")));
        }
        field(50201; "Vehicle Type"; text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."Vehicle Type" where("Related Posted" = field("No.")));
        }
        field(50202; "Container No."; text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."Container No." where("Related Posted" = field("No.")));
        }
        field(50203; "Seal No."; text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."Seal No." where("Related Posted" = field("No.")));
        }
        field(50204; "Driver"; text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header".Driver where("Related Posted" = field("No.")));
        }
        field(50205; "Memo No."; text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."Memo No." where("Related Posted" = field("No.")));
        }
        field(50206; "BL No."; Text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."BL No." where("Related Posted" = field("No.")));
        }
        field(50207; "Expeditions"; Text[50])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header".Expeditions where("Related Posted" = field("No.")));
        }
        field(50208; "SO BST"; Text[200])
        {
            // DataClassification = ToBeClassified;
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."SO BST" where("Related Posted" = field("No.")));
        }
        field(50209; "SPPB No"; code[50])
        {
            Caption = 'SPPB No';
            FieldClass = FlowField;
            CalcFormula = lookup("Posted Whse. Shipment Header"."SPPB No" where("Related Posted" = field("No.")));
        }
    }
}