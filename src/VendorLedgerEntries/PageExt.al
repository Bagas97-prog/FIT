// pageextension 50222 "Vendor Ledger Entries Ext IT" extends "Vendor Ledger Entries"
// {
//     layout
//     {
//         modify("No. PPI")
//         {
//             Visible = NoPPIVisible;
//         }
//     }
//     var
//         NoPPIVisible: Boolean;

//     trigger OnOpenPage()
//     begin
//         VisibilityField();
//     end;

//     local procedure VisibilityField()
//     var
//         RSCPermission: Record "User Record Permission IT";
//     begin
//         NoPPIVisible := false;
//         RSCPermission.Reset();
//         RSCPermission.SetRange(User, UserId);
//         RSCPermission.SetRange("Table Id", Rec.RecordId.TableNo);
//         if RSCPermission.FindFirst() then begin
//             NoPPIVisible := true;
//         end;
//     end;
// }