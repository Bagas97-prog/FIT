// page 50237 dgscek
// {
//     Caption = 'dgscek';
//     PageType = List;
//     UsageCategory = Lists;
//     ApplicationArea = All;
//     SourceTable = "DGS Tax Basic Data";
//     // SourceTable = "DGS Tax Line";

//     layout
//     {
//         area(Content)
//         {
//             repeater(Group)
//             {
//                 field(Code; Rec.Code)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Description; Rec.Description)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Document Type"; Rec."Document Type")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Tax Code"; Rec."Tax Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Transaction Code"; Rec."Transaction Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Type; Rec.Type)
//                 {
//                     ApplicationArea = All;
//                 }
//             }
//         }
//     }
//     var
//         DGLty: Enum "DGS Tax Line Type";
// }