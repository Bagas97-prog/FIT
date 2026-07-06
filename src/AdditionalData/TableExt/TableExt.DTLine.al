// tableextension 50218 "Direct Trans. Line Ext" extends "Direct Trans. Line"
// {
//     fields
//     {
//         field(50200; "Quantity Bag"; Decimal)
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(50201; "No SO"; Code[20])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(50202; "No PO"; Text[200])
//         {
//             DataClassification = ToBeClassified;
//         }
//         field(50203; "Customer"; Text[100])
//         {
//             Caption = 'Customer';
//             FieldClass = FlowField;
//             CalcFormula = lookup("Sales Header"."Ship-to Name" where("No." = field("No SO")));
//         }
//         field(50204; "Last Status"; Option)
//         {
//             Caption = 'Last Status';
//             DataClassification = ToBeClassified;
//             OptionMembers = "","Shipment plan","Loading Process","Loading Done","Sailing","Dooring Process","Dooring Finished";
//         }
//     }
// }