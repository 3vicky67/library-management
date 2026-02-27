# library-management
to know books available in library
This project is a modern, web-based Library Book Management application built using the ABAP RESTful Application Programming (RAP) Model. It provides a comprehensive solution for librarians and administrators to manage book inventory and track borrower details in a single, streamlined interface.

The front end is powered by SAP Fiori Elements, ensuring a responsive, enterprise-grade user experience with built-in draft capabilities.

Key Features
Full CRUD Operations: Create, Read, Update, and Delete book and borrower records.

Draft Handling: Unsaved changes are automatically kept in a draft state, allowing users to safely pause and resume data entry without losing progress.

Unified Data Model: Tracks both book metadata (Title, Author, Category, Publish Year) and active borrower information (Name, Contact Info, Address, Borrow Date) simultaneously.

Fiori Elements UI: Out-of-the-box List Report and Object Page layouts with advanced search, filtering, and optimized data facets.

Automated Administrative Tracking: Automatically records who created or changed a record and when.

Technical Stack
Backend: SAP S/4HANA or SAP BTP ABAP Environment

Programming Framework: ABAP RESTful Application Programming (RAP) - Managed Scenario

Database: SAP HANA (Transparent Tables)

Data Modeling: Core Data Services (ABAP CDS)

Frontend: SAP Fiori Elements (OData UI Service)

IDE: Eclipse with ABAP Development Tools (ADT)

Data Model & Repository Objects
This application follows a strict RAP architecture from the database layer up to the UI layer.

1. Dictionary Objects
ZCIT_BOOK: Main transparent database table storing active library and borrower records.

ZCIT_BOOK_D: Draft database table matching the main table structure, used for temporary data storage.

Domains & Data Elements: Custom types like ZCIT_CATEGORY (with fixed values for Fiction, Non-Fiction, Sci-Fi) and ZCIT_PUBLISH_YEAR.

2. Core Data Services (CDS)
ZR_CIT_BOOK (Base View): The root view entity that reads directly from ZCIT_BOOK and aliases database fields (snake_case) into UI-friendly names (CamelCase).

ZC_CIT_BOOK (Projection View): The consumption view that projects data to the Fiori UI and handles search/filtering annotations.

3. Business Logic (Behavior)
ZR_CIT_BOOK (Behavior Definition): Defines the transactional capabilities (Create, Update, Delete, Draft actions) and maps the UI fields back to the database fields.

ZBP_R_CIT_BOOK (Behavior Implementation): ABAP Class for executing custom validations, determinations (like auto-filling dates), and actions.

4. UI & Service Exposure
ZC_CIT_BOOK (Metadata Extension): Controls the Fiori UI layout, defining facets, line items, and identification fields.

Service Definition & Binding: Exposes the CDS projection as an OData service for Fiori consumption.

Installation & Setup
Prerequisites: Ensure you have Eclipse installed with the latest ABAP Development Tools (ADT) plugin and are connected to an active ABAP system.

Pull the Code: Clone or import the repository objects into a custom package (e.g., ZCIT_BOOK_MANAGEMENT).

Activate Dictionary Objects: First, activate the Domains, Data Elements, and Database Tables (ZCIT_BOOK, ZCIT_BOOK_D).

Activate CDS Views: Activate ZR_CIT_BOOK followed by ZC_CIT_BOOK.

Activate Behaviors: Activate the Behavior Definitions and Implementation Classes.

Publish the Service: Navigate to your Service Binding, click Publish, and use the Preview button to launch the Fiori Elements application in your browser.

Troubleshooting common issues
Fields not saving: Ensure the mapping for ZCIT_BOOK block in the Behavior Definition (ZR_CIT_BOOK) accurately maps the CamelCase projection fields to the exact database field names.

Fields missing on UI: Verify that the fields are present in the Metadata Extension (ZC_CIT_BOOK), and perform a hard refresh (Ctrl + F5) in the browser to clear Fiori cache.

Draft Activation Errors: Ensure the structure of ZCIT_BOOK perfectly matches ZCIT_BOOK_D.

<img width="1326" height="431" alt="image" src="https://github.com/user-attachments/assets/4c4aef7b-7aa1-4259-bfe4-609bb5d3dcb5" />

