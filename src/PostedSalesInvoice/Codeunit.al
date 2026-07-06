codeunit 50205 "Posted Sales Invoice CU"
{
    Permissions = tabledata "Sales Invoice Header" = RIMD;
    procedure AddSuratJalatFIT(NoSI: Code[30]; SJFIT: Text[200]) dfo: Text
    var
        PSI: Record "Sales Invoice Header";
    begin
        if PSI.Get(NoSI) then begin
            PSI."Surat jalan FIT" := SJFIT;
            PSI.Modify();
        end;
    end;
}