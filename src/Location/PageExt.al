pageextension 50222 "Location Card Ext" extends "Location Card"
{
    layout
    {
        addafter("In-Transit")
        {
            field("Warehouse Area"; Rec."Warehouse Area")
            {
                ApplicationArea = All;
                trigger OnValidate()
                var
                    DefDim: Record "Default Dimension";
                begin
                    DefDim.Reset();
                    DefDim.SetRange("Table ID", Database::Location);
                    DefDim.SetRange("No.", Rec.Code);
                    DefDim.SetRange("Dimension Code", 'WAREHOUSE AREA');
                    if Rec."Warehouse Area" = '' then begin
                        if DefDim.FindFirst() then
                            DefDim.Delete();
                    end else begin
                        if DefDim.FindFirst() then begin
                            DefDim."Dimension Value Code" := Rec."Warehouse Area";
                            DefDim.Modify();
                        end else begin
                            DefDim.Init();
                            DefDim.Validate("Table ID", Database::Location);
                            DefDim.Validate("No.", Rec.Code);
                            DefDim.Validate("Dimension Code", 'WAREHOUSE AREA');
                            DefDim.Validate("Dimension Value Code", Rec."Warehouse Area");
                            DefDim.Insert();
                        end;
                    end;
                end;
            }
        }
        addafter("Bin Policies")
        {
            part(LocationAddress; "Location Address Part")
            {
                ApplicationArea = All;
                SubPageLink = "Location Code" = field("Code");
            }
        }
    }
}