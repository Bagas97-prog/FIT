pageextension 50235 "Item Usage Lines Ext" extends "Item Usage Lines"
{
    layout
    {
        addafter("Posting Date")
        {
            field(DimArea; DimArea)
            {
                Caption = 'AREA';
                ApplicationArea = All;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        GetDetailData();
    end;

    var
        DimArea: Text[100];

    procedure GetDetailData()
    var
        ItemUsage: Record "Item Usage";
        DimSetEnt: Record "Dimension Set Entry";
    begin
        DimArea := '';
        if ItemUsage.Get('ITEMUSG', 'DEFAULT', Rec."Line No.") then begin
            if DimSetEnt.Get(ItemUsage."Dimension Set ID", 'AREA') then DimArea := DimSetEnt."Dimension Value Code";
        end
    end;
}