table 50000 "CCS Equipment"
{
    Caption = 'Equipment';
    DataClassification = CustomerContent;
    LookupPageId = "CCS Equipment List";
    DrillDownPageId = "CCS Equipment List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; Model; Text[50])
        {
            Caption = 'Model';
        }
        field(4; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
        }
        field(5; "Install Date"; Date)
        {
            Caption = 'Install Date';
        }
        field(6; "Service Zone Code"; Code[10])
        {
            Caption = 'Service Zone Code';
            TableRelation = "CCS Service Zone".Code;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Description, Model)
        {
        }
    }
}
