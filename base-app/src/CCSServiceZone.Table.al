table 50001 "CCS Service Zone"
{
    Caption = 'Service Zone';
    DataClassification = CustomerContent;
    LookupPageId = "CCS Service Zones";
    DrillDownPageId = "CCS Service Zones";

    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(PK; Code)
        {
            Clustered = true;
        }
    }
}
