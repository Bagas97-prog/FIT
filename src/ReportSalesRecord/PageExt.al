pageextension 50221 "Report Sales Record Ext" extends "Sales Record List 2"
{
    trigger OnOpenPage()
    begin
        ModulePermission();
    end;

    local procedure ModulePermission()
    var
        RSCPermission: Record "User Record Permission IT";
    begin
        RSCPermission.Reset();
        RSCPermission.SetRange(User, UserId);
        RSCPermission.SetRange("Table Id", Rec.RecordId.TableNo);
        if not RSCPermission.FindFirst() then begin
            Error('User %1 tidak memiliki akses ke table no %2', UserId, Rec.RecordId.TableNo);
        end;
    end;
}