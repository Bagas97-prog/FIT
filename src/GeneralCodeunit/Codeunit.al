codeunit 50206 "General Codeunit IT"
{
    Permissions =
        tabledata "Registered Whse. Activity Hdr." = RM;

    procedure RegisterPickUpdate(RegWhseNo: Code[50]; SPPBNo: Code[50])
    var
        RegWhseHdr: Record "Registered Whse. Activity Hdr.";
        WSHeader: Record "Warehouse Shipment Header";
        SPPBHeader: Record "SPPB Header";
    begin
        SPPBHeader.Get(SPPBNo);
        WSHeader.Get(SPPBHeader."WS No.");
        RegWhseHdr.Get(RegWhseHdr.Type::Pick, RegWhseNo);
        RegWhseHdr."SPPB No" := SPPBNo;
        RegWhseHdr.Modify(true);
        WSHeader."SPPB No" := SPPBNo;
        WSHeader.Modify(true);
        SPPBHeader."Registered Pick No." := RegWhseNo;
        SPPBHeader.Modify(true);
    end;
}