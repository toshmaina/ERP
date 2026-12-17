# AL Vehicle Management

AL Vehicle Management is a Microsoft Dynamics 365 Business Central application for maintaining vehicle brands, brand models, and individual vehicles. The project includes Business Central pages and tables, XML import ports and sample CSV files, role-center components, reports, reusable codeunits, and Postman workspace configuration.

## Features

- Maintain vehicle brands and child brand models in a hierarchical vehicle-types table.
- Maintain vehicles and link them to a brand model.
- Navigate between brands, models, and registered vehicles from list, card, and role-center pages.
- Import brands, brand models, and vehicle records through XMLports.
- Generate vehicle brand and vehicle register per model reports.
- Use a shared deletion confirmation codeunit.
- Run example calculator and vehicle-management codeunits.
- Expose vehicle types through a Business Central API page.
- Create, update, and delete vehicle records and vehicle types through integration codeunits.
- Use included Postman workspace metadata for API or integration experiments.

## Requirements

- Microsoft Dynamics 365 Business Central development environment compatible with:
  - Platform: `26.0.0.0`
  - Application: `26.0.0.0`
  - Runtime: `15.0`
- AL development tools, such as the Microsoft AL Language extension for Visual Studio Code.
- Access to a Business Central sandbox or on-premises environment for publishing and testing.
- Appropriate permissions to publish extensions and create test data.

The application manifest has no external dependencies and uses object ID range `50100-50149`.

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/toshmaina/ERP.git
   cd ERP
   ```

2. Open the project folder in Visual Studio Code.

3. Configure a Business Central development environment in `.vscode/launch.json` and `.vscode/rad.json` if they are not already present locally.

4. Download symbols and build/download the app using the AL extension.

5. Publish the app to your target Business Central environment.

6. Assign the **Vehicle Manager** profile and open the **Vehicle Management Role Center**.

> Local `.vscode/rad.json`, `.vscode/launch.json`, `.alpackages/`, `.snapshots/`, and `*.app` artifacts are excluded by `.gitignore`.

## Project Structure

| Path | Purpose |
| --- | --- |
| `app.json` | Application manifest and target platform metadata |
| `Tab50100.VehicleTypes.al` | Vehicle brands and brand models |
| `Tab50101.VehicleRegister.al` | Registered vehicle records |
| `Tab50102.VehicleManagementRCCue.al` | Role-center cue data |
| `Pag50100-50105*.al` | Vehicle list, card, role-center, and supporting pages |
| `Pag50106-50108*.al` | Vehicle role center and headline/cue components |
| `Pag50109.VehicleTypesAPI.al` | OData/API page for vehicle types |
| `Cod50100-50102*.al` | Shared deletion, calculator, and vehicle-management codeunits |
| `Xml50100-50102*.al` | XMLports for brands, brand models, and vehicles |
| `Rep50100-50101*.al` / `.rdl` | Vehicle reports and layouts |
| `Sample*.csv` | Example import data |
| `.postman/` and `postman/` | Postman workspace metadata |

## Main Data Model

### Vehicle Types

The `Vehicle Types` table represents both brands and models:

- A root vehicle type has `Parent No.` set to `0` and is treated as a vehicle brand.
- A child vehicle type has `Parent No.` pointing to a brand.
- Flow fields provide parent brand name, registered model count, and registered vehicle count.
- Records capture the creating user in `Created By`.
- Deletion is routed through `Global Functions`.

### Vehicle Register

The `Vehicle Register` table stores:

- A related vehicle type/model number.
- A vehicle type name flow field.
- Description.
- Registration number.
- Creating and updating user fields.

The vehicle type relation is restricted to child vehicle types (records with a parent number).

## Pages and Role Center

The application includes:

- Vehicle Types list and card pages.
- Vehicle Register list and card pages.
- Supporting image and list-part pages.
- Vehicle Management Role Center.
- Brand/model sections and vehicle navigation actions.
- Vehicle reporting actions.
- Role-center headline and cue components.

The `VehicleManagerProfile` profile points to the Vehicle Management Role Center.

## Importing Data

The project includes XMLports and sample CSV files for:

| Data | XMLport | Sample file |
| --- | --- | --- |
| Vehicle brands | `Vehicle Brands` | `SampleVehicleBrands.csv` |
| Vehicle brand models | `Vehicle Brand Models` | `SampleVehicleBrandModels.csv` |
| Vehicle register | `Vehicle Register` | `SampleVehicleRegister.csv` |

To import from the application pages:

1. Open **Vehicle Types**.
2. Use **Import Brands** for root brands or **Import Brand Models** for models.
3. Open **Vehicle Register** and use **Import Vehicles**.

Review the XMLport field mappings and import source format before running an import in a production environment.

## Reports

The application includes:

- **Vehicle Brands** (`Rep50100.VehicleBrands.al`)
- **Vehicle Register Per Model** (`Rep50101.VehicleRegisterPerModel.al`)

Both reports have associated RDLC layout files. The Role Center provides actions for opening these reports.

## Codeunits

### `Global Functions`

Provides shared deletion confirmation behavior used by the vehicle tables.

### `Calculator Service`

Provides example procedures for:

- Addition
- Subtraction
- Multiplication
- Division
- Power
- Modulus

Division and modulus procedures reject a zero divisor.

### `Vehicle Management Service`

Provides procedures for creating, updating, and deleting vehicle types/models and vehicles from AL code:

- `CreateVehicleType` creates a vehicle type or model and supports optional base64 logo content and parent brand numbers.
- `UpdateVehicleType` updates an existing vehicle type or model.
- `CreateVehicle` creates a vehicle record.
- `UpdateVehicle` updates an existing vehicle record.
- `DeleteVehicleType` deletes an existing vehicle type.

Update and delete procedures return an error when the referenced record does not exist. The vehicle type update supports optional base64 logo content and optional parent brand numbers.

## API

`Vehicle Types API` is an API page for the `Vehicle Types` table. It is published with:

- Group: `vehicleManagement`
- Publisher: `vehiclePublisher`
- Version: `v1.0`
- Entity name: `vehicleType`
- Entity set name: `vehicleTypes`

These codeunits are library examples rather than a complete public API; procedure exposure and integration security should be reviewed before production use.

## Postman Workspace

The repository contains Postman Local View workspace metadata under `.postman/` and `postman/`. Open or import the workspace in Postman where appropriate. The checked-in configuration is currently minimal and does not itself document a complete collection or environment.

## Development Notes

- Object names and IDs should remain consistent with references in pages, tables, XMLports, codeunits, and reports.
- The manifest is configured with source download/debugging and source in symbols enabled.
- `NoImplicitWith` is enabled.
- There is no automated test project in the repository at present.
- Validate changes in a sandbox before publishing to other environments.
- Before production deployment, review data classification, permissions, error handling, deletion behavior, and integration exposure.

## Repository

- GitHub: https://github.com/toshmaina/ERP
- Publisher: James Maina
- Application: ALProject1
- Version: `1.0.0.0`

## Contributing

1. Create a feature branch from `main`.
2. Follow the repository's existing AL naming and object-number conventions.
3. Keep object references and manifest metadata synchronized.
4. Build and test the app in a Business Central environment.
5. Open a pull request with a concise description and test notes.

## License

No license file is currently included in this repository. Add a license before stating that third parties may reuse or distribute the project.
