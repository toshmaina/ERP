page 50100 "Vehicle Types"
{
    ApplicationArea = All;
    Caption = 'Vehicle Types';
    PageType = List;
    SourceTable = "Vehicle Types";
    UsageCategory = Lists;
    CardPageId = "Vehicle Types Card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Brand Name"; Rec."Brand Name")
                {
                    ToolTip = 'Specifies the value of the Brand Name field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Parent Brand Name"; Rec."Parent Brand Name")
                {
                    ToolTip = 'Specifies the value of the Parent Brand Name field.', Comment = '%';
                }
                field("Parent No."; Rec."Parent No.")
                {
                    ToolTip = 'Specifies the value of the Parent No. field.', Comment = '%';
                }
                field("Updated By"; Rec."Updated By")
                {
                    ToolTip = 'Specifies the value of the Updated By field.', Comment = '%';
                }
                field("Created By"; Rec."Created By")
                {
                    ToolTip = 'Specifies the value of the Created By field.', Comment = '%';
                }
            }
        }
    }
}
