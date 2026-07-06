query 50200 "Batch Stock & Aging Report"
{

    Permissions = tabledata AgeTable = rimd;
    elements
    {
        dataitem(ILEReport; "AgeTable")
        {
            DataItemTableFilter = "Lot No." = filter(<> '');
            SqlJoinType = LeftOuterJoin;
            column(ItemNo; "Item No.")
            {
                Caption = 'Item No.';
            }
            column(Description; "Description")
            {
                Caption = 'Description';
            }
            column(Item_Category; "Item Category")
            {
                Caption = 'Item Category';
            }
            column(Location; "Location Code")
            {
                Caption = 'Location Code';
            }
            column(Lot; "Lot No.")
            {
                Caption = 'Batch No.';
            }
            column(Quantity; Quantity)
            {
                Method = Sum;
                ColumnFilter = Quantity = filter(>= 0);
            }
            dataitem(Item_Ledger_Entry; "AgeTable")
            {
                DataItemLink = "Item No." = ILEReport."Item No.", "Lot No." = ILEReport."Lot No.";
                DataItemTableFilter = "Document Type" = filter('Purchase receipt' | 'Posted Assembly');
                SqlJoinType = LeftOuterJoin;

                column(Posting_Date; "Posting Date")
                {
                    Caption = 'Batch Birth Date';
                }
                column(Age; Age)
                {
                    Caption = 'Age In Days';
                }
                column(Ageless1; "Age < 1 Month")
                {
                    Caption = 'Age < 1 Month';
                }
                column(Ageless3; "Age 1-3 Months")
                {
                    Caption = 'Age 1-3 Months';
                }
                column(Ageless6; "Age 3-6 Months")
                {
                    Caption = 'Age 3-6 Months';
                }
                column(Ageless9; "Age 6-9 Months")
                {
                    Caption = 'Age 6-9 Months';
                }
                column(Agemore9; "Age >9 Months")
                {
                    Caption = 'Age > 9 Months';
                }

                dataitem(LocationMD; Location)
                {
                    DataItemLink = Code = ILEReport."Location Code";
                    column(Location_Name; Name)
                    {
                        Caption = 'Location Name';
                    }
                    dataitem(Items; Item)
                    {
                        DataItemLink = "No." = ILEReport."Item No.";
                        column(Item_Category_Code; "Item Category Code")
                        {
                            Caption = 'Item Category';
                        }
                    }
                }
            }
        }
    }
    trigger OnBeforeOpen()
    var
        CodeUnit: Codeunit "Cal Age";
    begin
        CodeUnit.Run();
    end;
}