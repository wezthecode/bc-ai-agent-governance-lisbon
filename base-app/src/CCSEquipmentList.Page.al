page 50000 "CCS Equipment List"
{
    Caption = 'Equipment';
    PageType = List;
    SourceTable = "CCS Equipment";
    CardPageId = "CCS Equipment Card";
    ApplicationArea = All;
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the equipment number.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies what the equipment is.';
                }
                field(Model; Rec.Model)
                {
                    ToolTip = 'Specifies the model.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the customer the equipment is installed at.';
                }
                field("Install Date"; Rec."Install Date")
                {
                    ToolTip = 'Specifies when the equipment was installed.';
                }
                field("Service Zone Code"; Rec."Service Zone Code")
                {
                    ToolTip = 'Specifies the service zone.';
                }
            }
        }
    }
}
