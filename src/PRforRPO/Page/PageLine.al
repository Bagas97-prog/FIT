// page 50220 "Bulk Purchase Request Lines"
// {
//     Caption = 'Purchase Request Lines';
//     PageType = ListPart;
//     ApplicationArea = All;
//     SourceTable = "Bulk Purchase Request Lines";
//     AutoSplitKey = true;
//     MultipleNewLines = true;

//     layout
//     {
//         area(content)
//         {
//             repeater(Group)
//             {
//                 field("Type"; Rec.Type)
//                 {
//                 }
//                 field("No."; Rec."No.")
//                 {
//                 }

//                 field("Description"; Rec.Description)
//                 {
//                 }
//                 field("Quantity Order"; Rec."Quantity Order")
//                 {
//                 }
//                 field("Unit of Measure Code"; Rec."Unit of Measure Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Unit Price"; Rec."Unit Price")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Location Code"; Rec."Location Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Shortcut Dimension 7 Code"; Rec."Shortcut Dimension 7 Code")
//                 {
//                     Caption = 'AREA Code';
//                     ApplicationArea = All;
//                 }
//             }
//         }
//     }
// }
