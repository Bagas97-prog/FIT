// page 50216 "Reorder Point Report"
// {
//     Caption = 'Reorder Point Report';
//     PageType = List;
//     UsageCategory = Lists;
//     ApplicationArea = All;
//     SourceTable = "Reorder Poit Report";
//     InsertAllowed = false;
//     DeleteAllowed = false;

//     layout
//     {
//         area(Content)
//         {
//             repeater(Group)
//             {
//                 field("Item No"; Rec."Item No")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field(Description; Rec.Description)
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Stock Now"; Rec."Stock Now")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Min Stock"; Rec."Min Stock")
//                 {
//                     Caption = 'Safety Stock';
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Max Stock"; Rec."Max Stock")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Reorder Point"; Rec."Reorder Point")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }

//                 field("Used Quantity"; Rec."Used Quantity")
//                 {
//                     Caption = 'Total Used Quantity';
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Average Daily Used"; Rec."Average Daily Used")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Purchase Lead Time Average"; Rec."Purchase Lead Time Average")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Recommend qty to Purchase"; Rec."Recommend qty to Purchase")
//                 {
//                     Editable = true;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Recommend time to purchase"; Rec."Recommend time to purchase")
//                 {
//                     Editable = false;
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//                 field("Use for PR"; Rec."Use for PR")
//                 {
//                     ApplicationArea = All;
//                     Style = Attention;
//                     StyleExpr = SavetyDate;
//                 }
//             }
//         }
//     }
//     actions
//     {
//         area(Processing)
//         {
//             action("Run Filter")
//             {
//                 Caption = 'Run Filter';
//                 Image = GetEntries;
//                 Promoted = true;
//                 PromotedCategory = Process;
//                 ToolTip = 'Filter Item Ledger Entries based on Item No and End Date';

//                 trigger OnAction()
//                 var
//                     ROPCI: Codeunit "ROP CodeUnit";
//                     ItemCategory: Code[20];
//                     EndDate: Date;
//                 begin
//                     if not ROPCI.InputForm(ItemCategory, EndDate) then
//                         exit;
//                     ROPCI.FilterAndInsertEntries(ItemCategory, EndDate);
//                 end;
//             }
//         }
//     }
//     var
//         SavetyDate: Boolean;

//     trigger OnAfterGetRecord()
//     begin
//         SavetyDate := Rec."Recommend time to purchase" < (WorkDate() + 3);
//     end;
// }