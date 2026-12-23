Field-by-Field Filling Method and Validation Rules

Customs Office Code

- Data Type: Alphanumeric string ( text , 5 characters).
- Filling Method: Auto-populated from the SAD header (e.g., KHSHV , KHPNH , KHPAP , KHBVT , KHPPT ).
- Validation: Must be an active GDCE customs office code in the ASYCUDA World reference table.

Customs Office Name

- Data Type: Text string ( text ).
- Filling Method: Auto-populated official name of the customs office corresponding to the Customs Office Code .

Model of Declaration

- Data Type: Alphabetic string ( text , 2 characters).
- Filling Method: Auto-populated from Box 1 ( IM for Import, EX for Export).

General Regime

- Data Type: Single-digit numeric string ( text , 1 character).
- Filling Method: Auto-populated from Box 1 ( 4 for Home Use, 1 for Outright Export, 5 for Temporary Admission, 7 for Customs Warehousing / SEZ, 8 for Transit).

Registration Year

- Data Type: 4-digit integer ( number , YYYY ).
- Filling Method: System-generated calendar year when the SAD is officially registered.

Registration Serial

- Data Type: Single uppercase character ( text ).
- Filling Method: System-generated registration series code (standard 'C' ).

Registration Number

- Data Type: Positive integer ( number ).
- Filling Method: System-generated sequential registration number assigned by the customs office.

Registration Date

- Data Type: Date string ( text , DD/MM/YYYY ).
- Filling Method: System-generated date of official declaration registration.

Declarant Reference Year

- Data Type: 4-digit integer ( number , YYYY ).
- Filling Method: Auto-populated from Box 7 (Declarant's Reference Year).

Declarant Reference Number

- Data Type: Alphanumeric string ( text ).
- Filling Method: Auto-populated from Box 7 (Declarant's internal commercial job or file reference number).

Assessment Year

- Data Type: 4-digit integer ( number , YYYY ).
- Filling Method: System-generated year of customs duty assessment.

Assessment Serial

- Data Type: Single uppercase character ( text ).
- Filling Method: System-generated assessment series code (standard 'A' ).

Assessment Number

- Data Type: Positive integer ( number ).
- Filling Method: System-generated sequential assessment number assigned upon validation/assessment.

Post Entry Amendment Number

- Data Type: Non-negative integer ( number ).
- Filling Method: System-generated ( 0 for original assessment; 1 , 2 , etc. for sequential Post-Entry amendments).

Assessment Date

- Data Type: Date string ( text , DD/MM/YYYY ).
- Filling Method: System-generated date of duty assessment or latest post-entry amendment.

Number of Items

- Data Type: Positive integer ( number ).
- Filling Method: System-calculated total count of commodity items declared in Box 5.

Declarant Name

- Data Type: Text string ( text ).
- Filling Method: Auto-populated registered legal name of the licensed customs broker or authorized declarant from Box 14.

Technical Validation Rules for Uploaded Files

When uploading digital files through the SAD - Upload File interface, ASYCUDA World enforces the following technical constraints: - Permitted File Formats: \.pdf (preferred for multi-page commercial/regulatory documents), \.jpg / \.jpeg / \.png (for container/cargo photographs), and \.xml / \.xls / \.xlsx (for structured ASYCUDA data import templates). - File Naming Convention: File names must use standard ASCII alphanumeric characters, hyphens ( - ), and underscores ( \_ ) without special reserved characters ( / , \\ , : , \* , ? , “ , \< , \> , | ). - Resolution & Size: Scanned documents should be scanned at 150--300 DPI in clear grayscale or color so that all stamps, signatures, HS codes, and invoice figures are legible without exceeding the per-file size limit configured on the GDCE ASYCUDA World server.
