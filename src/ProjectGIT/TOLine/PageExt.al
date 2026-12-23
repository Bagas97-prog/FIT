pageextension 50203 "Additional data TO Line" extends "Transfer Order Subform"
{
    layout
    {
        addafter("Item No.")
        {
            field("No SO"; Rec."No SO")
            {
                Caption = 'No SO';
                ApplicationArea = All;
                trigger OnValidate()
                begin
                    // if Rec."Line No." <> 0 then Error('Hapus SO Line No terlebih dahulu');
                    // if (Rec."Quantity Shipped" > 0) and (Rec."No SO" <> xRec."No SO") then
                    //     Error('No SO tidak bisa diubah karena Quantity Shipped sudah lebih dari 0.');
                    // Rec."No SO Line" := 0;
                end;
            }
            // field("No SO Line"; Rec."No SO Line")
            // {
            //     caption = 'No SO Line';
            //     ApplicationArea = All;
            //     trigger OnValidate()
            //     var
            //         GeneralCodeunitIT: Codeunit "General Codeunit IT";
            //         SOLine: Record "Sales Line";
            //         TOLine: Record "Transfer Line";
            //     begin
            //         if Rec."No SO" <> '' then begin
            //             TOLine.Reset();
            //             TOLine.SetRange("No SO", Rec."No SO");
            //             TOLine.SetRange("No SO Line", Rec."No SO Line");
            //             TOLine.SetFilter("Document No.", '<>%1', Rec."Document No.");
            //             if TOLine.FindFirst() then Error('%1 Line %2 sudah ada di %3 Line %4', TOLine."No SO", TOLine."No SO Line", TOLine."Document No.", TOLine."Line No.");
            //             TOLine.Reset();
            //             TOLine.SetRange("No SO", Rec."No SO");
            //             TOLine.SetRange("No SO Line", Rec."No SO Line");
            //             TOLine.SetRange("Document No.", Rec."Document No.");
            //             TOLine.SetFilter("Line No.", '<>%1', Rec."Line No.");
            //             if TOLine.FindFirst() then Error('%1 Line %2 sudah ada di %3 Line %4', TOLine."No SO", TOLine."No SO Line", TOLine."Document No.", TOLine."Line No.");
            //             if (Rec."Quantity Shipped" > 0) and (Rec."No SO Line" <> xRec."No SO Line") then
            //                 Error('No SO Line tidak bisa diubah karena Quantity Shipped sudah lebih dari 0.');
            //             if SOLine.Get(SOLine."Document Type"::Order, Rec."No SO", Rec."No SO Line") then begin
            //                 Rec.Validate(Quantity, GeneralCodeunitIT.CalculateRemainingGit(SOLine, true, Rec."Document No.", Rec."Line No.", Rec.Quantity, Rec."Quantity Shipped"));
            //             end;
            //         end;
            //     end;
            // }
            // field("Remaining Quantity GIT"; Rec."Remaining Quantity GIT")
            // {
            //     ApplicationArea = All;
            //     editable = false;
            // }
        }
        addafter("Qty. to Ship")
        {
            field("Quantity Per Bag"; Rec."Quantity Per Bag")
            {
                Caption = 'Qty. per Bag';
                ApplicationArea = All;
            }
        }
        addafter(Description)
        {
            field("No PO"; Rec."No PO")
            {
                Caption = 'No PO';
                ApplicationArea = All;
            }
            field("TOP"; Rec."TOP")
            {
                Caption = 'TOP';
                ApplicationArea = All;
            }
        }
        // modify(Quantity)
        // {
        //     trigger OnAfterValidate()
        //     var
        //         GeneralCodeUnitIT: Codeunit "General Codeunit IT";
        //         SOLine: Record "Sales Line";
        //     begin
        //         if (Rec."No SO" <> '') AND (Rec."No SO Line" = 0) then Error('Tolong isi SO Line jika ini TO untuk SO');
        //         if (Rec.Quantity > Rec."Remaining Quantity GIT") AND (Rec."No SO Line" <> 0) then Error('Quantity tidak boleh melebihi remaining %1', Rec."Remaining Quantity GIT");
        //         Rec.Modify();
        //         if SOLine.Get(SOLine."Document Type"::Order, Rec."No SO", Rec."No SO Line") then
        //             GeneralCodeUnitIT.CalculateRemainingGit(SOLine, true, Rec."Document No.", Rec."Line No.", Rec.Quantity, Rec."Quantity Shipped");
        //         CurrPage.Update();
        //     end;
        // }
    }
}