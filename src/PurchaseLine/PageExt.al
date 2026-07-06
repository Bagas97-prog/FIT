// pageextension 50216 "Purchase Lines Ext" extends "Purchase Lines"
// {
//     layout
//     {
//         addafter("Document No.")
//         {
//             field("Order Date"; Rec."Order Date")
//             {
//                 ApplicationArea = All;
//             }
//         }
//     }
// }