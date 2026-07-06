pageextension 50218 "Output Journal Ext IT" extends "Output Journal"
{
    layout
    {
        modify("Output Quantity")
        {
            trigger OnAfterValidate()
            var
                RPOL: Record "Prod. Order Line";
            begin
                RPOL.Reset();
                RPOL.SetRange("Prod. Order No.", Rec."Order No.");
                RPOL.SetRange("Line No.", Rec."Order Line No.");
                if RPOL.FindFirst() then begin
                    if Rec."Output Quantity" > RPOL.Quantity then Message('Are you sure want to Output journal quantity more than RPO quantity?');
                end;
            end;
        }
    }
}