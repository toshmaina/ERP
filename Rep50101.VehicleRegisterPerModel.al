report 50101 "Vehicle Register Per Model"
{
    ApplicationArea = All;
    Caption = 'Vehicle Register Per Model';
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = 'Rep50101.VehicleRegisterPerModel.rdl';

    dataset
    {
        dataitem(VehicleRegister; "Vehicle Register")
        {
            RequestFilterFields = "Vehicle Type No.";
            column(VehicleTypeNo; "Vehicle Type No.")
            {
            }
            column(VehicleRegisterDescription; Description)
            {
            }
            column(VehicleRegisterRegNo; "Registration No.")
            {
            }
            column(VehicleRegisterCreatedBy; "Created By ")
            {
            }
            column(VehicleRegisterCreatedAt; SystemCreatedAt)
            {
            }
            column(UpdatedBy; "Updated By")
            {
            }
            column(VehicleRegisterUpdatedAt; SystemModifiedAt)
            {
            }
            dataitem(VehicleTypes; "Vehicle Types")
            {
                DataItemLink = "No." = field("Vehicle Type No.");
                column(No; "No.")
                {
                }
                column(BrandName; "Brand Name")
                {
                }
                column(Description; Description)
                {
                }
                column(LogoImage; "Logo/Image")
                {
                }
                column(ParentBrandName; "Parent Brand Name")
                {
                }
                column(RegisteredVehicles; "Registered Vehicles")
                {
                }
            }
        }
    }
    requestpage
    {
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
}
