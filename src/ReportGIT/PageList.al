// page 50236 "Report Analyst GIT"
// {
//     Caption = 'Report Analyst GIT';
//     PageType = List;
//     UsageCategory = Lists;
//     ApplicationArea = All;
//     SourceTable = "Item Ledger Entry";
//     InsertAllowed = false;
//     ModifyAllowed = false;
//     DeleteAllowed = false;

//     layout
//     {
//         area(Content)
//         {
//             repeater(Group)
//             {
//                 field("Posting Date"; Rec."Posting Date")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(SystemCreatedAt; Rec.SystemCreatedAt)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Entry Type"; Rec."Entry Type")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Document Type"; Rec."Document Type")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Order No."; Rec."Order No.")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Document No."; Rec."Document No.")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Item No."; Rec."Item No.")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Description; Rec.Description)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Quantity; Rec.Quantity)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Location Code"; Rec."Location Code")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Lot No."; Rec."Lot No.")
//                 {
//                     ApplicationArea = All;
//                 }
//             }
//         }
//     }
//     var
//         CompanyGroup: Boolean; // Parent customer
//         PONumber: Code[35]; // No. PO Customer di SO
//         SONumber: Code[35]; // Sales order number
//         CustomerName: Code[100]; // Customer name
//         ShipToCustomer: Code[100]; // Ship-to Name di SO
//         SalesArea: Code[10];
//         Terms: Code[10];
//         BrandCode: Code[10];
//         InvoicedQuantity: decimal;
//         RemainingQuantity: decimal;

//     trigger OnAfterGetRecord()
//     begin
//         NoSO := '';
//         NoPO := '';
//         CustomerNo := '';
//         CustomerName := '';
//         if DocumentType = DocumentType::"Transfer Shipment" then begin
//             TSL.Reset();
//             TSL.SetRange("Document No.", DocumentNo);
//             TSL.Setrange("Line No.", DocumentLineNo);
//             if TSL.FindFirst() then begin
//                 NoSO := TSL."No SO";
//                 SOH.Reset();
//                 SOH.SetRange("No.", NoSO);
//                 SOH.Setrange("Document Type", SOH."Document Type"::Order);
//                 if SOH.FindFirst() then begin
//                     NoPO := SOH."External Document No.";
//                     CustomerNo := SOH."Sell-to Customer No.";
//                     CustomerName := SOH."Sell-to Customer Name";
//                 end;
//             end;
//         end;
//         if DocumentType = DocumentType::"Transfer Receipt" then begin
//             TRL.Reset();
//             TRL.SetRange("Document No.", DocumentNo);
//             TRL.Setrange("Line No.", DocumentLineNo);
//             if TRL.FindFirst() then begin
//                 TSL.Reset();
//                 TSL.SetRange("Transfer Order No.", TRL."Transfer Order No.");
//                 TSL.SetRange("Item No.", Rec."Item No.");
//                 if TSL.FindFirst() then begin
//                     NoSO := TSL."No SO";
//                     SOH.Reset();
//                     SOH.SetRange("No.", NoSO);
//                     SOH.Setrange("Document Type", SOH."Document Type"::Order);
//                     if SOH.FindFirst() then begin
//                         NoPO := SOH."External Document No.";
//                         CustomerNo := SOH."Sell-to Customer No.";
//                         CustomerName := SOH."Sell-to Customer Name";
//                     end;
//                 end;
//             end;
//         end;
//         if DocumentType = DocumentType::"Sales Shipment" then begin
//             DOL.Reset();
//             DOL.SetRange("Document No.", DocumentNo);
//             DOL.Setrange("Line No.", DocumentLineNo);
//             if DOL.FindFirst() then begin
//                 NoSO := DOL."Order No.";
//                 SOH.Reset();
//                 SOH.SetRange("No.", NoSO);
//                 SOH.Setrange("Document Type", SOH."Document Type"::Order);
//                 if SOH.FindFirst() then begin
//                     NoPO := SOH."External Document No.";
//                     CustomerNo := SOH."Sell-to Customer No.";
//                     CustomerName := SOH."Sell-to Customer Name";
//                 end;
//             end;
//         end;
//     end;
// }