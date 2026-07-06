table 50210 "User Record Permission IT"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }

        field(2; "User"; Code[50])
        {
            Caption = 'User';
            DataClassification = ToBeClassified;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(3; "Full name"; Text[80])
        {
            Caption = 'Full name';
            FieldClass = FlowField;
            CalcFormula = lookup(User."Full Name" where("User Name" = field(User)));
        }
        field(4; "Table Id"; Integer)
        {
            Caption = 'Table Id';
            DataClassification = ToBeClassified;
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(5; "Table Name"; Text[50])
        {
            Caption = 'Table Name';
            FieldClass = FlowField;
            CalcFormula = lookup(AllObjWithCaption."Object Name" where("Object ID" = field("Table Id"), "Object Type" = CONST(Table)));
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

}