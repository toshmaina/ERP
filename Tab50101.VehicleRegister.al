table 50101 "Vehicle Register"
{
    Caption = 'Vehicle Register';
    DataClassification = ToBeClassified;
    DataCaptionFields = "No.", "Vehicle Type Name", "Registration No.";
    LookupPageId = "Vehicle Register"; // List page
    DrillDownPageId = "Vehicle Register"; // List page

    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
            autoIncrement = true;
            editable = false;
        }
        field(2; "Vehicle Type No."; Integer)
        {
            Caption = 'Vehicle Type No.';
            TableRelation = "Vehicle Types"."No." where("Parent No." = filter(<> 0));
        }
        field(3; "Vehicle Type Name"; Text[250])
        {
            Caption = 'Vehicle Type Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Vehicle Types"."Brand Name" where("No." = field("Vehicle Type No.")));
        }
        field(4; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(5; "Registration No."; Code[20])
        {
            Caption = 'Registration No.';
            trigger OnValidate()
            begin
                // Validate that "Registration No." is not empty
                TestField("Registration No.");
            end;
        }
        field(6; "Created By "; Code[50])
        {
            Caption = 'Created By';
            editable = false;
        }
        field(7; "Updated By"; Code[50])
        {
            Caption = 'Updated By';
            editable = false;
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        // Populate the Created By field with the current user
        "Created By " := UserId;
    end;

    trigger OnDelete()
    var
        GlobalFunctions: Codeunit "Global Functions";
    begin
        GlobalFunctions.ConfirmRecordDeletion();
    end;
}
