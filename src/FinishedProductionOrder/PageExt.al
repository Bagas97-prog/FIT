pageextension 50223 "Finished Production Orders Ext" extends "Finished Production Orders"
{
    layout
    {
        addafter(Quantity)
        {
            field("Bom Version"; GetBomVersion())
            {
                Caption = 'BOM Version';
                ApplicationArea = All;
            }

        }
    }
    local procedure GetBomVersion(): Text
    var
        result: Text[500];
        ProdOrdLine: Record "Prod. Order Line";
    begin
        result := '';
        ProdOrdLine.Reset();
        ProdOrdLine.SetRange(Status, Enum::"Production Order Status"::Finished);
        ProdOrdLine.SetRange("Prod. Order No.", Rec."No.");
        if ProdOrdLine.FindSet() then begin
            repeat
                result := result + ProdOrdLine."Production BOM Version Code" + ';';
            until ProdOrdLine.Next() = 0;
        end;
        if StrLen(result) > 0 then
            result := DelStr(result, StrLen(result), 1);
        exit(result);
    end;
}