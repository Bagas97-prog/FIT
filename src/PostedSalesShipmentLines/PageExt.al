pageextension 50237 "Pstd Sales Shipment Lines Ext" extends "Posted Sales Shipment Lines"
{
    layout
    {
        addafter("Location Code")
        {
            field("Posting Date"; Rec."Posting Date")
            {
                ApplicationArea = All;
            }
            field("SO No."; Rec."Order No.")
            {
                ApplicationArea = All;
            }
            field(ExtDocNoDOHead; ExtDocNoDOHead)
            {
                ApplicationArea = All;
                Caption = 'External Document No. (Header)';
            }
            field("PO No. BST"; Rec."PO No. BST")
            {
                ApplicationArea = All;
                Caption = 'External Document No. (Lines)';
            }
            field("Unit Cost"; Rec."Unit Cost")
            {
                ApplicationArea = All;
            }
            field("Unit Price"; Rec."Unit Price")
            {
                ApplicationArea = All;
            }
        }
        modify(Type)
        {
            Visible = true;
        }
        modify("No.")
        {
            Caption = 'Item Code';
        }
        modify("Shortcut Dimension 1 Code")
        {
            Visible = true;
            Caption = 'Global Dimension 1 Code';
        }
    }
    Var
        ExtDocNoDOHead: Code[50];
        NoPOL: Code[20];
        NoContainer: Text[50];
        CustName: Text[100];

    procedure GetRelatedData()
    var
        PSSH: Record "Sales Shipment Header";
        Cust: Record Customer;
    begin
        BlankAllVar();
        if PSSH.Get(Rec."Document No.") then begin
            ExtDocNoDOHead := PSSH."External Document No.";
            NoPOL := PSSH."No. Polisi";
            NoContainer := PSSH."Container No.";
        end;
        if Cust.Get(Rec."Sell-to Customer No.") then CustName := Cust.Name;
    end;

    procedure BlankAllVar()
    begin
        ExtDocNoDOHead := '';
        NoPOL := '';
        NoContainer := '';
        CustName := '';
    end;

    trigger OnAfterGetRecord()
    begin
        GetRelatedData();
    end;
}