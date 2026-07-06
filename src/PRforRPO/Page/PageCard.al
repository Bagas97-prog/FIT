// page 50219 "Bulk Purchase Request Card"
// {
//     Caption = 'Bulk Purchase Request Card';
//     PageType = Card;
//     ApplicationArea = All;
//     SourceTable = "Bulk Purchase Request Header";

//     layout
//     {
//         area(content)
//         {
//             group(General)
//             {
//                 field("No."; Rec."No.")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Vendor No."; Rec."Vendor No.")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Vendor Name"; Rec."Vendor Name")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Document Date"; Rec."Document Date")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Requisition Date"; Rec."Requisition Date")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Due Date"; Rec."Due Date")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Location Code"; Rec."Location Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Shortcut Dimension 8 Code"; Rec."Shortcut Dimension 8 Code")
//                 {
//                     Caption = 'SALESMAN Code';
//                     ApplicationArea = All;
//                 }
//                 field("Currency Code"; Rec."Currency Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Description; Rec.Description)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Requester; Rec.Requester)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(SystemCreatedBy; Rec.SystemCreatedBy)
//                 {
//                     Caption = 'Created By';
//                     ApplicationArea = All;
//                 }
//                 field(SystemCreatedAt; Rec.SystemCreatedAt)
//                 {
//                     Caption = 'Created At';
//                     ApplicationArea = All;
//                 }
//                 field("Requester Name"; Rec."Requester Name")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Expected Receipt Date"; Rec."Expected Receipt Date")
//                 {
//                     Caption = 'Expected Date';
//                     ApplicationArea = All;
//                 }
//                 field("Purchase Purpose"; Rec."Purchase Purpose")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Expected Arrival"; Rec."Expected Arrival")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
//                 {
//                     Caption = 'SEGMENTATION Code';
//                     ApplicationArea = All;
//                 }
//                 field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
//                 {
//                     Caption = 'DEPARTMENT Code';
//                     ApplicationArea = All;
//                 }
//                 field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
//                 {
//                     Caption = 'ACTIVITY Code';
//                     ApplicationArea = All;
//                 }
//                 field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
//                 {
//                     Caption = 'PRODUCTGROUP Code';
//                     ApplicationArea = All;
//                 }
//                 field(Status; Rec.Status)
//                 {
//                     ApplicationArea = All;
//                 }
//             }
//             part("Bulk Purchase Request Lines"; "Bulk Purchase Request Lines")
//             {
//                 SubPageLink = "Document No." = field("No.");
//             }
//         }
//     }
// }
