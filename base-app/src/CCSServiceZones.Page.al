page 50002 "CCS Service Zones"
{
    Caption = 'Service Zones';
    PageType = List;
    SourceTable = "CCS Service Zone";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(Code; Rec.Code)
                {
                    ToolTip = 'Specifies the service zone code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the service zone.';
                }
            }
        }
    }
}
