page 50236 "API PSIL"
{
    PageType = API;

    APIVersion = 'v1.0';
    APIPublisher = 'Bagas';
    APIGroup = 'IT';
    EntitySetName = 'IT_PSIL';

    EntityCaption = 'PSIL';
    EntitySetCaption = 'PSIL';
    EntityName = 'IT_PSIL';

    ODataKeyFields = SystemId;
    SourceTable = "Sales Invoice Line";

    Extensible = false;
    DelayedInsert = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Editable = false;
    DataAccessIntent = ReadOnly;
    SourceTableView = where(Type = filter(<> "Sales Line Type"::" "));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("postingDate"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("documentNo"; Rec."Document No.")
                {
                    ApplicationArea = All;
                }
                field("sellToCustomerNo"; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                }
                field("sellToCustomerName"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                }
                // field(sellToCustomerAddress; xxx)
                // {
                //     ApplicationArea = All;
                // }
                // field(sellToCustomerAddress2; xxx)
                // {
                //     ApplicationArea = All;
                // }
                field("returnReasonCode"; Rec."Return Reason Code")
                {
                    ApplicationArea = All;
                }
                field("itemNo"; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("unitOfMeasureCode"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                }
                field("unitPrice"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                }
                field("lineDiscountAmount"; Rec."Line Discount Amount")
                {
                    ApplicationArea = All;
                }
                field("amount"; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("amountIncludingVAT"; Rec."Amount Including VAT")
                {
                    ApplicationArea = All;
                }
                field("lineAmount"; Rec."Line Amount")
                {
                    ApplicationArea = All;
                }
                field(dimItemGroupCode; DimItemGroupCode)
                {
                    ApplicationArea = All;
                }
                // field(Segmentation; Rec.Segmentation)
                // {
                //     ApplicationArea = All;
                // }                
                field("genProdPostingGroup"; Rec."Gen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(dimArea; DimArea)
                {
                    ApplicationArea = All;
                }
                // field(dimRegion; Rec.dimRegion)
                // {
                //     ApplicationArea = All;
                // }
                field(DimSalesmanCode; DimSalesmanCode)
                {
                    ApplicationArea = All;
                }
                field(DimSalesman; DimSalesman)
                {
                    ApplicationArea = All;
                }
                field(dimBrand; DimBrand)
                {
                    ApplicationArea = All;
                }
                field(dimItemGroup; DimItemGroup)
                {
                    ApplicationArea = All;
                }
                field("volume"; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                }
                field(dimSegmentation; DimSegmentation)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        DimArea: text[100];
        DimSalesman: text[100];
        DimSalesmanCode: code[50];
        DimBrand: text[100];
        DimItemGroup: text[100];
        DimItemGroupCode: code[50];
        DimSegmentation: text[100];

    trigger OnAfterGetRecord()
    var
        DimSetEntry: Record "Dimension Set Entry";
        DimValue: Record "Dimension Value";
    begin
        ClearAllVariable();
        if DimSetEntry.Get(Rec."Dimension Set ID", 'AREA') then begin
            DimValue.Reset();
            DimValue.SetRange("Dimension Code", 'AREA');
            DimValue.SetRange(Code, DimSetEntry."Dimension Value Code");
            if DimValue.FindFirst() then
                DimArea := DimValue.Name;
        end;
        if DimSetEntry.Get(Rec."Dimension Set ID", 'SALESMAN') then begin
            DimSalesmanCode := DimSetEntry."Dimension Value Code";
            DimValue.Reset();
            DimValue.SetRange("Dimension Code", 'SALESMAN');
            DimValue.SetRange(Code, DimSetEntry."Dimension Value Code");
            if DimValue.FindFirst() then
                DimSalesman := DimValue.Name;
        end;
        if DimSetEntry.Get(Rec."Dimension Set ID", 'BRAND') then begin
            DimValue.Reset();
            DimValue.SetRange("Dimension Code", 'BRAND');
            DimValue.SetRange(Code, DimSetEntry."Dimension Value Code");
            if DimValue.FindFirst() then
                DimBrand := DimValue.Name;
        end;
        if DimSetEntry.Get(Rec."Dimension Set ID", 'CATEGORY PRODUCT') then begin
            DimItemGroupCode := DimSetEntry."Dimension Value Code";
            DimValue.Reset();
            DimValue.SetRange("Dimension Code", 'CATEGORY PRODUCT');
            DimValue.SetRange(Code, DimSetEntry."Dimension Value Code");
            if DimValue.FindFirst() then
                DimItemGroup := DimValue.Name;
        end;
        if DimSetEntry.Get(Rec."Dimension Set ID", 'SEGMENTATION') then begin
            DimValue.Reset();
            DimValue.SetRange("Dimension Code", 'SEGMENTATION');
            DimValue.SetRange(Code, DimSetEntry."Dimension Value Code");
            if DimValue.FindFirst() then
                DimSegmentation := DimValue.Name;
        end;
    end;

    procedure ClearAllVariable()
    begin
        DimArea := '';
        DimSalesman := '';
        DimSalesmanCode := '';
        DimBrand := '';
        DimItemGroup := '';
        DimItemGroupCode := '';
        DimSegmentation := '';
    end;
}