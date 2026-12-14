table 50100 "Vehicle Types"
{
    Caption = 'Vehicle Types';
    DataClassification = ToBeClassified;
    DataCaptionFields = "No.", "Brand Name";

    fields
    {
        field(1; "No."; Integer)
        {
            Caption = 'No.';
            autoIncrement = true;
            editable = false;
        }
        field(2; "Brand Name"; Text[50])
        {
            Caption = 'Brand Name';
        }
        field(3; "Description"; Text[250])
        {
            Caption = 'Description ';
        }
        field(4; "Logo/Image"; Blob)
        {
            Caption = 'Logo/Image';
            Subtype = Bitmap;
        }

        field(5; "Created By"; Code[50])
        {
            Caption = 'Created By';
            editable = false;
        }
        field(6; "Updated By"; Code[50])
        {
            Caption = 'Updated By';
            editable = false;
        }
        field(7; "Parent No."; Integer)
        {
            Caption = 'Parent No.';
            TableRelation = "Vehicle Types"."No." where("Parent No." = const(0));
        }
        field(8; "Parent Brand Name"; Text[50])
        {
            Caption = 'Parent Brand Name';
            FieldClass = FlowField;
            CalcFormula = lookup("Vehicle Types"."Brand Name" where("No." = field("Parent No.")));
        }
        field(9; "Registered Brand Names"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Vehicle Types" where("Parent No." = field("No.")));
        }
        field(10; "Registered Vehicles"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Vehicle Register" where("Vehicle Type No." = field("No.")));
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
        "Created By" := UserId;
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
