page 50207 "Item Aging"
{
    Caption = 'Item Aging & Batch Stock Report';
    PageType = List;
    UsageCategory = Lists;
    ApplicationArea = All;
    SourceTable = AgeTable;
    Permissions = tabledata AgeTable = rimd;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                }
                field("Item Category"; Rec."Item Category")
                {
                    ApplicationArea = All;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Lot Date';
                    ApplicationArea = All;
                }
                field(Age; Rec.Age)
                {
                    Caption = 'Age in Days';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Age < 1 Month"; Rec."Age < 1 Month")
                {
                    ApplicationArea = All;
                }
                field("Age 1-3 Months"; Rec."Age 1-3 Months")
                {
                    ApplicationArea = All;
                }
                field("Age 3-6 Months"; Rec."Age 3-6 Months")
                {
                    ApplicationArea = All;
                }
                field("Age 6-9 Months"; Rec."Age 6-9 Months")
                {
                    ApplicationArea = All;
                }
                field("Age >9 Months"; Rec."Age >9 Months")
                {
                    ApplicationArea = All;
                }
            }
        }
    }


    actions
    {
        area(processing)
        {
            action("Run Filter")
            {
                Caption = 'Run Filter';
                Image = GetEntries;
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Filter Item Ledger Entries based on Item No and End Date';

                trigger OnAction()
                var
                    ItemCategory: Code[20];
                    EndDate: Date;
                begin
                    if not GenerateData.InputForm(ItemCategory, EndDate) then
                        exit;

                    GenerateData.FilterAndInsertEntries(ItemCategory, EndDate);
                end;
            }
        }
    }
    // actions
    // {
    //     area(Creation)
    //     {
    //         action("Generate New Data")
    //         {
    //             Caption = 'Generate New Data';
    //             ApplicationArea = All;

    //             trigger OnAction()
    //             begin
    //                 GenerateData.CopyILE();
    //             end;
    //         }
    //         action("ShowDateForm")
    //         {
    //             Caption = 'Show Date Form';
    //             ApplicationArea = All;

    //             trigger OnAction()
    //             begin
    //                 ShowDateInputForm();
    //             end;
    //         }
    //     }
    // }

    // procedure ShowDateInputForm()
    // var
    //     DateInputPage: Page "Date Input Page";
    //     SelectedDate: Date;
    //     SelectedCategory: Code[20];
    // begin
    //     if DateInputPage.RunModal() = Action::OK then begin
    //         SelectedDate := DateInputPage.GetSelectedDate();
    //         SelectedCategory := DateInputPage.GetSelectedCategory();
    //         // FilterDataByDate(SelectedDate, SelectedCategory);
    //         GenerateData.FilterDataByDate(SelectedDate, SelectedCategory);
    //     end;
    // end;

    // procedure FilterDataByDate(UserDateRequest: date; UserCategoryRequest: code[20])
    // var
    //     PK: Integer;
    // begin
    //     ItemAgingData.DeleteAll();
    //     ILE.Reset();
    //     ILE.SetRange("Posting Date", 0D, UserDateRequest);
    //     ILE.SetFilter(Quantity, '>0');
    //     ILE.SetFilter("Item Category Code", UserCategoryRequest);
    //     if ILE.FindSet() then begin
    //         repeat
    //             ItemAgingData.Init();
    //             PK := PK + 1;
    //             ItemAgingData."Entry No." := PK;
    //             ItemAgingData."Item No." := ILE."Item No.";
    //             ItemAgingData.Description := ILE.Description;
    //             ItemAgingData."Location Code" := ILE."Location Code";
    //             ItemAgingData."Lot No." := ILE."Lot No.";
    //             ItemAgingData."Document Type" := ILE."Document Type";
    //             ItemAgingData.Quantity := ILE."Remaining Quantity";
    //             ItemAgingData."Posting Date" := ILE."Posting Date";
    //             ItemAgingData.Age := WorkDate() - ILE."Posting Date";
    //             if ItemAgingData.Age < 30 then
    //                 ItemAgingData."Age < 1 Month" := true
    //             else if ItemAgingData.Age < 91 then
    //                 ItemAgingData."Age 1-3 Months" := true
    //             else if ItemAgingData.Age < 181 then
    //                 ItemAgingData."Age 3-6 Months" := true
    //             else if ItemAgingData.Age < 271 then
    //                 ItemAgingData."Age 6-9 Months" := true
    //             else if ItemAgingData.Age > 270 then
    //                 ItemAgingData."Age >9 Months" := true
    //             else begin
    //                 ItemAgingData."Age < 1 Month" := false;
    //                 ItemAgingData."Age 1-3 Months" := false;
    //                 ItemAgingData."Age 3-6 Months" := false;
    //                 ItemAgingData."Age 6-9 Months" := false;
    //                 ItemAgingData."Age >9 Months" := false;
    //             end;
    //             ItemAgingData.Insert();
    //         until ILE.Next() = 0;
    //     end;
    //     ItemAgingData.Reset();
    //     ILE.Reset();
    //     if ItemAgingData.FindSet() then begin
    //         repeat

    //         until ItemAgingData.Next() = 0;
    //     end;

    //     Message('Report has been update as of', Format(UserDateRequest));
    // end;
    trigger OnOpenPage()
    begin
        GenerateData.CopyILE();
    end;

    var
        // ItemAgingData: Record AgeTable;
        GenerateData: Codeunit "Cal Age";
    // ILE: Record "Item Ledger Entry";

}