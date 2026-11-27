page 50001 "CCS Equipment Card"
{
    Caption = 'Equipment Card';
    PageType = Card;
    SourceTable = "CCS Equipment";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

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
