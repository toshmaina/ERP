table 50101 "Vehicle Register"
{
    Caption = 'Vehicle Register';
    DataClassification = ToBeClassified;
    DataCaptionFields = "No.", "Vehicle Type Name", "Registration No.";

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
    begin
        // Confirm to proceed with deletion
        if not (Confirm('Are you sure you want to delete this record?')) then begin
            // Confirm - No
            Error('Record deletion has been cancelled');
        end else begin
            // Confirm - Yes
            Message('Record will be deleted!');
        end;
        ;
    end;
}
