codeunit 50201 "Settlement Format"
{
    Permissions = tabledata "Settlement Report" = RIMD;

    var
        CusLeEnt: Record "Cust. Ledger Entry";
        // CLECM: Record "Cust. Ledger Entry";
        Settlement: Record "Settlement Report";
        DetailedCustLedEnt: Record "Detailed Cust. Ledg. Entry";
        // DetailedCustLedEntCM: Record "Detailed Cust. Ledg. Entry";
        StrangeDetailEntry: Record "Detailed Cust. Ledg. Entry";
        FoundStrangeDetailEntry: Record "Detailed Cust. Ledg. Entry";
        i: Integer;
        Amount: Decimal;

    trigger OnRun();
    begin
        InsertDataSettlement();
    end;

    procedure InsertDataSettlement()
    begin
        Settlement.DeleteAll(true);
        IF CusLeEnt.FINDSET THEN BEGIN
            REPEAT
                if CusLeEnt."Document Type" = Enum::"Gen. Journal Document Type"::Invoice then begin
                    DetailedCustLedEnt.Reset();
                    DetailedCustLedEnt.SetRange("Cust. Ledger Entry No.", CusLeEnt."Entry No.");
                    DetailedCustLedEnt.SetRange("Entry Type", Enum::"Detailed CV Ledger Entry Type"::"Initial Entry");
                    DetailedCustLedEnt.FindFirst();
                    Amount := DetailedCustLedEnt."Amount (LCY)";
                    DetailedCustLedEnt.Reset();
                    DetailedCustLedEnt.SetRange("Cust. Ledger Entry No.", CusLeEnt."Entry No.");
                    if DetailedCustLedEnt.FindSet then begin
                        repeat
                            Settlement.Init();
                            i := i + 1;
                            Settlement."Entry No." := i;
                            Settlement."Posting Date" := CusLeEnt."Posting Date";
                            Settlement."Document Date" := CusLeEnt."Document Date";
                            Settlement."Document Type" := CusLeEnt."Document Type";
                            Settlement."Principal Code" := CusLeEnt."Global Dimension 1 Code";
                            Settlement."Cust Posting Group" := CusLeEnt."Customer Posting Group";
                            Settlement."Document No" := CusLeEnt."Document No.";
                            Settlement."Invoice Amount" := Amount;
                            Settlement."Cust No" := CusLeEnt."Customer No.";
                            Settlement."Cust Name" := CusLeEnt."Customer Name";
                            Settlement."Posting Date Settlement" := DetailedCustLedEnt."Posting Date";
                            Settlement."Document Type Settlement" := DetailedCustLedEnt."Document Type";
                            Settlement."Document No Settlement" := DetailedCustLedEnt."Document No.";
                            Settlement."Amount LCY Settlement" := DetailedCustLedEnt."Amount (LCY)";
                            if (DetailedCustLedEnt."Entry Type" <> Enum::"Detailed CV Ledger Entry Type"::"Initial Entry") AND (DetailedCustLedEnt."Document Type" = Enum::"Gen. Journal Document Type"::Invoice) then begin
                                StrangeDetailEntry.Reset();
                                StrangeDetailEntry.SetRange("Document Type", DetailedCustLedEnt."Document Type");
                                StrangeDetailEntry.SetRange("Document No.", DetailedCustLedEnt."Document No.");
                                StrangeDetailEntry.SetFilter("Cust. Ledger Entry No.", '<>%1', CusLeEnt."Entry No.");
                                StrangeDetailEntry.FindFirst();
                                FoundStrangeDetailEntry.Reset();
                                FoundStrangeDetailEntry.SetRange("Entry Type", Enum::"Detailed CV Ledger Entry Type"::"Initial Entry");
                                FoundStrangeDetailEntry.SetRange("Cust. Ledger Entry No.", StrangeDetailEntry."Cust. Ledger Entry No.");
                                FoundStrangeDetailEntry.FindFirst();
                                Settlement."Document No Settlement" := FoundStrangeDetailEntry."Document No.";
                                Settlement."Document Type Settlement" := FoundStrangeDetailEntry."Initial Document Type";
                            end;
                            Settlement.Insert();
                        until DetailedCustLedEnt.NEXT = 0;
                    end;
                end;

            // if CusLeEnt."Document Type" = Enum::"Gen. Journal Document Type"::"Credit Memo" then begin
            //     if CusLeEnt."Closed by Entry No." = 0 then begin

            //     end
            //     else begin
            //         CLECM.Reset();
            //         CLECM.SetRange("Entry No.", CusLeEnt."Closed by Entry No.");
            //         if CLECM.FindFirst then begin
            //             DetailedCustLedEnt.Reset();
            //             DetailedCustLedEnt.SetRange("Cust. Ledger Entry No.", CLECM."Entry No.");
            //             DetailedCustLedEnt.SetRange("Entry Type", Enum::"Detailed CV Ledger Entry Type"::"Initial Entry");
            //             DetailedCustLedEnt.FindFirst();
            //             Settlement.Init();
            //             i := i + 1;
            //             Settlement."Entry No." := i;
            //             Settlement."Posting Date" := CLECM."Posting Date";
            //             Settlement."Document Date" := CLECM."Document Date";
            //             Settlement."Document Type" := CLECM."Document Type";
            //             Settlement."Principal Code" := CLECM."Global Dimension 1 Code";
            //             Settlement."Cust Posting Group" := CLECM."Customer Posting Group";
            //             Settlement."Document No" := CLECM."Document No.";
            //             Settlement."Invoice Amount" := DetailedCustLedEnt."Amount (LCY)";
            //             Settlement."Cust No" := CLECM."Customer No.";
            //             Settlement."Cust Name" := CLECM."Customer Name";
            //             DetailedCustLedEntCM.Reset();
            //             DetailedCustLedEntCM.SetRange("Cust. Ledger Entry No.", CusLeEnt."Entry No.");
            //             DetailedCustLedEntCM.FindFirst();
            //             Settlement."Posting Date Settlement" := DetailedCustLedEntCM."Posting Date";
            //             Settlement."Document Type Settlement" := DetailedCustLedEntCM."Document Type";
            //             Settlement."Document No Settlement" := DetailedCustLedEntCM."Document No.";
            //             Settlement."Amount LCY Settlement" := DetailedCustLedEntCM."Amount (LCY)";
            //             Settlement.Insert();
            //         end;
            //     end;
            // end
            UNTIL CusLeEnt.NEXT = 0;
        END;
        // Page.Run(50200);
        // Message('Report has been updated, please open settlement report');
    end;
}