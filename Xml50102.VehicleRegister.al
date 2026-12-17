xmlport 50102 "Vehicle Register"
{
    Caption = 'Vehicle Register';
    Format = VariableText;
    schema
    {
        textelement(RootNodeName)
        {
            tableelement(VehicleRegister; "Vehicle Register")
            {
                fieldelement(VehicleTypeNo; VehicleRegister."Vehicle Type No.")
                {
                }
                fieldelement(RegistrationNo; VehicleRegister."Registration No.")
                {
                }
                fieldelement(Description; VehicleRegister.Description)
                {
                }
            }
        }
    }
    requestpage
    {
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
