#import "../layout/theme.typ": *
#import "../layout/template.typ": *
#import "text.typ": *
#import "area.typ": *
#import table: cell, header

// Box A - Office of Lodgement-Destination
#let office-of-lodgement-destination-box(
  office-code: "",
  office-name: "",
  pre-lodged-flag: false,
  pre-lodged-serial: "",
  pre-lodged-number: "",
  pre-lodged-date: "",
  arrival-departure-flag: false,
  arrival-date: "",
  register-serial: "",
  register-number: "",
  register-date: "",
  manifest: "",
) = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )

  if office-code == "" {
    office-code = gray-out-text("(1)")
  }
  if office-name == "" {
    office-name = gray-out-text("(2)")
  }
  if pre-lodged-serial == "" {
    pre-lodged-serial = gray-out-text("(3)")
  }
  if pre-lodged-number == "" {
    pre-lodged-number = gray-out-text("(4)")
  }
  if pre-lodged-date == "" {
    pre-lodged-date = gray-out-text("(5)")
  }
  if arrival-date == "" {
    arrival-date = gray-out-text("(6)")
  }
  if register-serial == "" {
    register-serial = gray-out-text("(7)")
  }
  if register-number == "" {
    register-number = gray-out-text("(8)")
  }
  if register-date == "" {
    register-date = gray-out-text("(9)")
  }
  if manifest == "" {
    manifest = gray-out-text("(10)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-8x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[A OFFICE OF LODGEMENT / DESTINATION],

    // second row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(office-code, 20%)
        #blank-box(1mm)
        #filling-area(office-name, 75%)
      ],
    
    // third row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[
        #checkbox(checked: pre-lodged-flag)
        #blank-box(1mm)
        #filling-area(pre-lodged-serial, 5%)
        #blank-box(1mm)
        #filling-area(pre-lodged-number, 22%)
        #blank-box(1mm)
        #filling-area(pre-lodged-date, 23%)
        #blank-box(1mm)
        #checkbox(checked: arrival-departure-flag)
        #blank-box(1mm)
        #filling-area(arrival-date, 23%)
      ],

    // fourth row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        Customs Reference
      ],

    // fifth row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(register-serial, 5%)
        #blank-box(1mm)
        #filling-area(register-number, 43%)
        #blank-box(1mm)
        #filling-area(register-date, 43%)
      ],

    // sixth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        Manifest
        #blank-box(1mm)
        #filling-area(manifest, 78%)
      ],
  )
  v(small-v-gap-table)
}

// Box 1 - Declaration
#let declaration-box(declaration-type: "", procedure-code: "", transit-document-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )

  if declaration-type == "" {
    declaration-type = gray-out-text("(1)")
  }
  if procedure-code == "" {
    procedure-code = gray-out-text("(2)")
  }
  if transit-document-code == "" {
    transit-document-code = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1x, cell-width-1x, cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[1],
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: center + horizon
      )[DECLARATION],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      fill: sad-table-cell-background-color,
      align: left + horizon
    )[#filling-area(declaration-type, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(procedure-code, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      fill: sad-table-cell-background-color,
      align: left + horizon
      )[#filling-area(transit-document-code, 100%)],
  )
  v(small-v-gap-table)
}

// Box 2 - Exporter / Consignor
#let exporter-consignor-box(exporter-code: "", exporter-name-address: "", acr-type: "", acr-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  
  if exporter-code == "" {
    exporter-code = gray-out-text("(1)")
  }
  if exporter-name-address == "" {
    exporter-name-address = gray-out-text("(2)")
  }
  if acr-type == "" {
    acr-type = gray-out-text("(3)")
  }
  if acr-code == "" {
    acr-code = gray-out-text("(4)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x, cell-width-5x),
    rows: (cell-height-1-and-half-x, cell-height-4x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[2 Exporter/Consignor],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        No.
        #blank-box(1mm)
        #filling-area(exporter-code, 80%)
      ],

    // second row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(exporter-name-address, 100%)
      ],
    
    // third row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(acr-type, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(acr-code, 100%)
      ],
  )
}

// Box 3 - Forms
#let forms-box(number-of-form: "", total-number-of-forms: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if number-of-form == "" {
    number-of-form = gray-out-text("(1)")
  }
  if total-number-of-forms == "" {
    total-number-of-forms = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[3 Forms],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(number-of-form, 100%)
      ],
      cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(total-number-of-forms, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 4 - Load List
#let load-list-box(number-of-list: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if number-of-list == "" {
    number-of-list = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[4 Load List],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(number-of-list, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 5 - Items
#let items-box(number-of-items: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if number-of-items == "" {
    number-of-items = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[5 Items],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(number-of-items, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 6 - Number of Packages
#let nbr-packages-box(number-of-packages: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if number-of-packages == "" {
    number-of-packages = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[6 Nbr Packages],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(number-of-packages, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 7 - Reference Number
#let reference-number-box(reference-year: "", reference-number: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if reference-year == "" {
    reference-year = gray-out-text("(1)")
  }
  if reference-number == "" {
    reference-number = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x, cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[7 Reference Number],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(reference-year, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(reference-number, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 8 - Importer / Consignee
#let importer-consignee-box(importer-code: "", importer-name-address: "", acr-type: "", acr-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if importer-code == "" {
    importer-code = gray-out-text("(1)")
  }
  if importer-name-address == "" {
    importer-name-address = gray-out-text("(2)")
  }
  if acr-type == "" {
    acr-type = gray-out-text("(3)")
  }
  if acr-code == "" {
    acr-code = gray-out-text("(4)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x, cell-width-5x),
    rows: (cell-height-1-and-half-x, cell-height-4x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[8 Importer/Consignee],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        No.
        #blank-box(1mm)
        #filling-area(importer-code, 80%)
      ],

    // second row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(importer-name-address, 100%)
      ],
    
    // third row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(acr-type, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(acr-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 9 - Occasional Consignee
#let occasional-consignee-box(financial-settlement-code: "", nationality: "", id-number: "", id-validity-date: "", info: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if( financial-settlement-code == "") {
    financial-settlement-code = gray-out-text("(1)")
  }
  if( nationality == "") {
    nationality = gray-out-text("(2)")
  }
  if( id-number == "") {
    id-number = gray-out-text("(3)")
  }
  if( id-validity-date == "") {
    id-validity-date = gray-out-text("(4)")
  }
  if( info == "") {
    info = gray-out-text("(5)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x, cell-width-3x, cell-width-3x, cell-width-3x),
    rows: (cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-3-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[9 Occasional Consignee/Exporter],
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(financial-settlement-code, 100%)],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        ID
        ],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(nationality, 21%)
        #blank-box(1mm)
        #filling-area(id-number, 36%)
        #blank-box(1mm)
        #filling-area(id-validity-date, 36%)
      ],

    // third row
    
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        Name#linebreak()
        Address
      ],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(info, 100%)]
  )
  v(small-v-gap-table)
}

// Box 10 - Country of Last Clearance / First Destination
#let country-lc-fd-box(country-code: "", box_x: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if country-code == "" {
    country-code = gray-out-text("(1)")
  }
  if box_x == "" {
    box_x = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[10 Country LC/FD],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(country-code, 100%)
      ],
      cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        // #filling-area(box_x, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 11 - Trading Country
#let trading-country-box(country-code: "", box_x: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if country-code == "" {
    country-code = gray-out-text("(1)")
  }
  if box_x == "" {
    box_x = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[11 Trading Country],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(country-code, 100%)
      ],
      cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        // #filling-area(box_x, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 12 - Value Details
#let value-details-box(value: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if value == "" {
    value = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[12 Value Details],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(value, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 13 - Special Condition
#let special-condition-box(condition-code: "", return-date: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if condition-code == "" {
    condition-code = gray-out-text("(1)")
  }
  if return-date == "" {
    return-date = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-3x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[13 Special Condition],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(condition-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(return-date, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 14 - Declarant
#let declarant-box(declarant-code: "", declarant-name-address: "", acr-type: "", acr-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if declarant-code == "" {
    declarant-code = gray-out-text("(1)")
  }
  if declarant-name-address == "" {
    declarant-name-address = gray-out-text("(2)")
  }
  if acr-type == "" {
    acr-type = gray-out-text("(3)")
  }
  if acr-code == "" {
    acr-code = gray-out-text("(4)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x, cell-width-5x),
    rows: (cell-height-1-and-half-x, cell-height-4x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[14 Declarant],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        No.
        #blank-box(1mm)
        #filling-area(declarant-code, 80%)
      ],

    // second row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(declarant-name-address, 100%)
      ],
    
    // third row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(acr-type, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(acr-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 15 - Country of Export
#let country-of-export-box(country-name: "", country-code: "", region-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if country-name == "" {
    country-name = gray-out-text("(1)")
  }
  if country-code == "" {
    country-code = gray-out-text("(2)")
  }
  if region-code == "" {
    region-code = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x, cell-width-2x, cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      fill: sad-table-cell-background-color,
      )[15 Country of Export],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[15 C.E.],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#align(right)[Code]],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      fill: sad-table-cell-background-color,
      )[
        #filling-area(country-name, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        a
        #blank-box(1mm)
        #filling-area(country-code, 65%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        b
        #blank-box(1mm)
        #filling-area(region-code, 65%)
      ],
  )
  v(small-v-gap-table)
}

// Box 16 - Country of Origin
#let country-of-origin-box(country-name: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if country-name == "" {
    country-name = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[15 Country of Origin],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[
        #filling-area(country-name, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 17 - Country of Destination
#let country-of-destination-box(country-name: "", country-code: "", region-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if country-name == "" {
    country-name = gray-out-text("(1)")
  }
  if country-code == "" {
    country-code = gray-out-text("(2)")
  }
  if region-code == "" {
    region-code = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x, cell-width-2x, cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x, cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(rowspan: 2)[],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[17 C.D.],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#align(right)[Code]],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        a
        #blank-box(1mm)
        #filling-area(country-code, 65%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        b
        #blank-box(1mm)
        #filling-area(region-code, 65%)
      ],

    
    // third row
    cell(
      colspan: 3,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      fill: sad-table-cell-background-color,
      )[17 Country of Destination],

    // fourth row
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      fill: sad-table-cell-background-color,
      )[
        #filling-area(country-name, 100%)
      ],
    
  )
  v(small-v-gap-table)
}

// Box 18 - IDT MOT at Arrival / Departure
#let idt-mot-at-arrival-departure-box(identity: "", nationality-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if identity == "" {
    identity = gray-out-text("(1)")
  }
  if nationality-code == "" {
    nationality-code = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-10x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[18 Identity and nationality of Means of Transport at Arrival/Departure],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(identity, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(nationality-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 19 - Containerize
#let containerize-box(containerized-check: false) = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[19 Ctr.],
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #align(center)[#checkbox(checked: containerized-check)]
      ],
  )
  v(small-v-gap-table)
}

// Box 20 - Delivery Terms
#let delivery-terms-box(delivery-term-code: "", delivery-term-place: "", delivery-situation-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if delivery-term-code == "" {
    delivery-term-code = gray-out-text("(1)")
  }
  if delivery-term-place == "" {
    delivery-term-place = gray-out-text("(2)")
  }
  if delivery-situation-code == "" {
    delivery-situation-code = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1x, cell-width-10x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 3,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[20 Delivery Terms],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(delivery-term-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(delivery-term-place, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(delivery-situation-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 21 - Identity of Means of Transport Crossing the Border
#let idt-mot-crossing-the-border-box(identity: "", number-of-truck: "", nationality-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if identity == "" {
    identity = gray-out-text("(1)")
  }
  if number-of-truck == "" {
    number-of-truck = gray-out-text("(2)")
  }
  if nationality-code == "" {
    nationality-code = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-10x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[21 Identity of Means of Transport Crossing the Border],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(identity, 80%)
        #blank-box(2mm)
        #filling-area(number-of-truck, 15%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(nationality-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 22 - Currency of Total Invoice Amount
#let currency-total-invoice-amount-box(currency-code: "", total-amount: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if currency-code == "" {
    currency-code = gray-out-text("(1)")
  }
  if total-amount == "" {
    total-amount = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-5x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[22 Cur. & Tot. Invoice Amount],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(currency-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(total-amount, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 23 - Exchange Rate
#let exchange-rate-box(exchange-rate: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if exchange-rate == "" {
    exchange-rate = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[23 Exchange Rate],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(exchange-rate, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 24 - Nature of Transactions
#let nature-of-transactions-box(code-1: "", code-2: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if code-1 == "" {
    code-1 = gray-out-text("(1)")
  }
  if code-2 == "" {
    code-2 = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1x, cell-width-1x, cell-width-3x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 3,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[24 Nature of Transactions],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(code-1, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(code-2, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[]
  )
  v(small-v-gap-table)
}

// Box 25 - Mode of Transport at the Border
#let mode-of-transport-at-border-box(mot-border-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if mot-border-code == "" {
    mot-border-code = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[25 Mode of Transport at the Border],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(mot-border-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 26 - Inland Mode of Transport
#let inland-mode-of-transport-box(mot-inland-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if mot-inland-code == "" {
    mot-inland-code = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[26 Inland Mode of Transport],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(mot-inland-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 27 - Place of Loading / Discharge
#let place-of-loading-discharge-box(place-code: "", place-name: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if place-code == "" {
    place-code = gray-out-text("(1)")
  }
  if place-name == "" {
    place-name = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[27 Place of Loading / Discharge],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(place-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(place-name, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 28 - Financial and Banking Data
#let financial-and-banking-data-box(bank-code: "", term-of-payment-code: "", term-of-payment-description: "", bank-name: "", bank-branch-code: "", bank-file-number: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if bank-code == "" {
    bank-code = gray-out-text("(1)")
  }
  if term-of-payment-code == "" {
    term-of-payment-code = gray-out-text("(2)")
  }
  if term-of-payment-description == "" {
    term-of-payment-description = gray-out-text("(3)")
  }
  if bank-name == "" {
    bank-name = gray-out-text("(4)")
  }
  if bank-branch-code == "" {
    bank-branch-code = gray-out-text("(5)")
  }
  if bank-file-number == "" {
    bank-file-number = gray-out-text("(6)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x, cell-width-2x, cell-width-3x, cell-width-5x),
    rows: (cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[28 Financial and banking data],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#align(right)[Bank Code]],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(bank-code, 100%)
      ],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Term of payment],
    cell(
      align: left + horizon
      )[
        #filling-area(term-of-payment-code, 100%)
      ],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(term-of-payment-description, 100%)
      ],

    // third row
    cell(
      colspan: 4,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(bank-name, 100%)
      ],
    
    // fourth row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(bank-branch-code, 100%)
      ],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(bank-file-number, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 29 - Office of Entry / Exit
#let office-of-entry-exit-box(office-code: "", office-name: "",) = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if office-code == "" {
    office-code = gray-out-text("(1)")
  }
  if office-name == "" {
    office-name = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[29 Office of Entry / Exit],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(office-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(office-name, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 30 - Location of Goods
#let location-of-goods-box(location: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if location == "" {
    location = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-6x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[30 Location of Goods],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(location, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 31 - Packages and Description of Goods
#let packages-and-description-of-goods-box(mark-and-number-package-1: "", mark-and-number-package-2: "", number-of-package: "", package-code: "", package-name: "", description-of-goods: "", commercial-description-of-goods: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if mark-and-number-package-1 == "" {
    mark-and-number-package-1 = gray-out-text("(1)")
  }
  if mark-and-number-package-2 == "" {
    mark-and-number-package-2 = gray-out-text("(2)")
  }
  if number-of-package == "" {
    number-of-package = gray-out-text("(3)")
  }
  if package-code == "" {
    package-code = gray-out-text("(4)")
  }
  if package-name == "" {
    package-name = gray-out-text("(5)")
  }
  if description-of-goods == "" {
    description-of-goods = gray-out-text("(6)")
  }
  if commercial-description-of-goods == "" {
    commercial-description-of-goods = gray-out-text("(7)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (auto, cell-width-2x, cell-width-3x, cell-width-7x),
    rows: (cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      rowspan: 8,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left
      )[31],
    cell(
      rowspan: 8,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left
      )[Packages#linebreak()and#linebreak()Description#linebreak()of Goods],
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Marks on Packages],

    // second row
    cell(
      align: left + horizon
      )[Marks & no],
    cell(
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(mark-and-number-package-1, 100%)
      ],

    // third row
    cell(
      align: left + horizon
      )[of packages],
    cell(
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(mark-and-number-package-2, 100%)
      ],

    // fourth row
    cell(
      align: left + horizon
      )[Nbr & Kind],
    cell(
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(number-of-package, 20%)
        #blank-box(2mm)
        #filling-area(package-code, 75%)
      ],
    
    // fifth row
    cell(
      align: left + horizon
      )[],
    cell(
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #blank-box(19mm)
        #filling-area(package-name, 75%)
      ],

    // sixth row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Containers No(s)],

    // seventh row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        Goods Description as Per Tariff
        #blank-box(2mm)
        #filling-area(description-of-goods, 48%)
      ],
    
    // eighth row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        Commercial Description
        #blank-box(2mm)
        #filling-area(commercial-description-of-goods, 58%)
      ],
  )
  v(small-v-gap-table)
}

// Box 32 - Item No.
#let item-no-box(item-number: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if item-number == "" {
    item-number = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1-and-half-x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[32 Item No.],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(item-number, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 33 - Commodity Code
#let commodity-code-box(hs-code: "", code-national-precision-2: "", code-national-precision-3: "", code-national-precision-4: "", code-national-precision-5: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if hs-code == "" {
    hs-code = gray-out-text("(1)")
  }
  if code-national-precision-2 == "" {
    code-national-precision-2 = gray-out-text("(2)")
  }
  if code-national-precision-3 == "" {
    code-national-precision-3 = gray-out-text("(3)")
  }
  if code-national-precision-4 == "" {
    code-national-precision-4 = gray-out-text("(4)")
  }
  if code-national-precision-5 == "" {
    code-national-precision-5 = gray-out-text("(5)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x, cell-width-1x, cell-width-1-and-half-x, cell-width-1-and-half-x, cell-width-1-and-half-x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 1,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon,
      fill: sad-table-cell-background-color,
      )[33 Commodity Code],
    cell(
      colspan: 1,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon,
      )[],
    cell(
      colspan: 1,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[],
    cell(
      colspan: 1,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[],
    cell(
      colspan: 1,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      fill: sad-table-cell-background-color
      )[
        #filling-area(hs-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(code-national-precision-2, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(code-national-precision-3, 100%)],
    cell(
      colspan: 1,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[#filling-area(code-national-precision-4, 100%)],
    cell(
      colspan: 1,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[#filling-area(code-national-precision-5, 100%)],
  )
  v(small-v-gap-table)
}

// Box 34 - Country of Origin Code
#let country-of-origin-code-box(country-code: "", region-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if country-code == "" {
    country-code = gray-out-text("(1)")
  }
  if region-code == "" {
    region-code = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-1-and-half-x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[34 Cty. orig. Code],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        a
        #blank-box(1mm)
        #filling-area(country-code, 65%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        b
        #blank-box(1mm)
        #filling-area(region-code, 65%)
      ],
  )
  v(small-v-gap-table)
}

// Box 35 - Gross Mass
#let gross-mass-box(gross-mass: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if gross-mass == "" {
    gross-mass = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[35 Gross mass (kg)],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(gross-mass, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 36 - Preference
#let preference-box(preference-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if preference-code == "" {
    preference-code = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[36 Preference],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(preference-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 37 - Procedure
#let procedure-box(extend-procedure-code: "", national-procedure-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if extend-procedure-code == "" {
    extend-procedure-code = gray-out-text("(1)")
  }
  if national-procedure-code == "" {
    national-procedure-code = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-1-and-half-x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon,
      )[37 Procedure],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(extend-procedure-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(national-procedure-code, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 38 - Net Mass
#let net-mass-box(net-mass: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if net-mass == "" {
    net-mass = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[38 Net mass (kg)],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(net-mass, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 39 - Quota
#let quota-box(quota-reference: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if quota-reference == "" {
    quota-reference = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[39 xxx],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(quota-reference, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 40 - Transport Document / Previous Declaration
#let transport-doc-previous-declaration-box(transport-document-number: "", transport-document-issue-date: "", s-l: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if transport-document-number == "" {
    transport-document-number = gray-out-text("(1)")
  }
  if transport-document-issue-date == "" {
    transport-document-issue-date = gray-out-text("(2)")
  }
  if s-l == "" {
    s-l = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-9x, cell-width-1-and-half-x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[40 Transport Document / Previous Declaration],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[S/L],
    
    
    // second row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(transport-document-number, 60%)
        #blank-box(1mm)
        #filling-area(transport-document-issue-date, 23%)
        #blank-box(1mm)
        #filling-area(s-l, 12%)
      ],    
  )
  v(small-v-gap-table)
}

// Box 41 - Supplementary Units
#let supplementary-units-box(supplementary-unit-code: "", supplementary-unit-quantity: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if supplementary-unit-code == "" {
    supplementary-unit-code = gray-out-text("(1)")
  }
  if supplementary-unit-quantity == "" {
    supplementary-unit-quantity = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1-and-half-x, cell-width-3x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[32 Supplementary units],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(supplementary-unit-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(supplementary-unit-quantity, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 42 - Item Price  
#let item-price-box(item-price: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if item-price == "" {
    item-price = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[32 Item Price],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(item-price, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 43 - Valuation Method
#let valuation-method-box(valuation-method-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if valuation-method-code == "" {
    valuation-method-code = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1x, cell-width-1x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[43 V.M.],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(valuation-method-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 44 - Additional Information
#let additional-info-box(license-reference-number: "", deducted-value: "", deducted-quantity: "", value-detail-item: "", attached-document-code: "", previous-document-reference: "", additional-warehouse-code: "", reserved-field: "", free-text: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if license-reference-number == "" {
    license-reference-number = gray-out-text("(1)")
  }
  if deducted-value == "" {
    deducted-value = gray-out-text("(2)")
  }
  if deducted-quantity == "" {
    deducted-quantity = gray-out-text("(3)")
  }
  if value-detail-item == "" {
    value-detail-item = gray-out-text("(4)")
  }
  if attached-document-code == "" {
    attached-document-code = gray-out-text("(5)")
  }
  if previous-document-reference == "" {
    previous-document-reference = gray-out-text("(6)")
  }
  if additional-warehouse-code == "" {
    additional-warehouse-code = gray-out-text("(7)")
  }
  if reserved-field == "" {
    reserved-field = gray-out-text("(8)")
  }
  if free-text == "" {
    free-text = gray-out-text("(9)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (auto, cell-width-2x, cell-width-1-and-half-x, cell-width-8x),
    rows: cell-height-1-and-half-x,
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      rowspan: 5,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left
      )[44],
    cell(
      rowspan: 5,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left
      )[Add. info#linebreak()Documents#linebreak()Produced#linebreak()Certificates#linebreak()and authorizations],
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        License No
        #filling-area(license-reference-number, 28%)
        #blank-box(2mm)
        DV
        #filling-area(deducted-value, 15%)
        #blank-box(2mm)
        DQ
        #filling-area(deducted-quantity, 15%)
      ],

    // second row
    cell(
      rowspan: 2,
      align: left + horizon
      )[Attac.],
    cell(
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(value-detail-item, 100%)
      ],

    // third row
    cell(
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(attached-document-code, 100%)
      ],

    // fourth row
    cell(
      colspan: 2,
      align: left + horizon,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(previous-document-reference, 65%)
        #blank-box(1mm)
        #filling-area(additional-warehouse-code, 32%)
      ],

    // fifth row
    cell(
      colspan: 2,
      align: left + horizon,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      )[
        #filling-area(reserved-field, 65%)
        #blank-box(1mm)
        #filling-area(free-text, 32%)
      ],
  )
  v(small-v-gap-table)
}

// Box 45 - Adjustment
#let adjustment-box(rate-of-adjustment: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if rate-of-adjustment == "" {
    rate-of-adjustment = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-6x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[45 Adjustment],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(rate-of-adjustment, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 46 - Customs Value
#let customs-value-box(statistical-value: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if statistical-value == "" {
    statistical-value = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-7x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[46 Customs Value],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: right + horizon
      )[
        #filling-area(statistical-value, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 47 - Calculation of Taxes
#let calculation-of-taxes-box(
  tax-list: (),
  total-tax-amount: "",
  total-tax-mp: "",
) = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if tax-list.len() == 0 {
    tax-list = (
      (gray-out-text("(1)"), gray-out-text("(2)"), gray-out-text("(3)"), gray-out-text("(4)"), gray-out-text("(5)")),
    )
  }
  if total-tax-amount == "" { total-tax-amount = gray-out-text("(6)") }
  if total-tax-mp == "" { total-tax-mp = gray-out-text("(7)") }

  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (auto, cell-width-1-and-half-x, cell-width-1-and-half-x, cell-width-3x, cell-width-3x, cell-width-3x, cell-width-1x),
    rows: cell-height-1-and-half-x,
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      rowspan: 9,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left
      )[47],
    cell(
      rowspan: 9,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left
      )[Calc. of taxes],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Type],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Tax Base],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Rate],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Amount],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[MP],
    
    // second row - tax 1
    
  )
  v(small-v-gap-table)
}

// Box 48 - Deferred Payment
#let deferred-payment-box(deferred-payment-reference: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if deferred-payment-reference == "" {
    deferred-payment-reference = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-6x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[48 Deferred payment],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(deferred-payment-reference, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box 49 - Identification of Warehouse
#let identification-of-warehouse-box(identification-of-warehouse: "", warehouse-time-delay: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if identification-of-warehouse == "" {
    identification-of-warehouse = gray-out-text("(1)")
  }
  if warehouse-time-delay == "" {
    warehouse-time-delay = gray-out-text("(2)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4x, cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[49 Identification of warehouse],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(identification-of-warehouse, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(warehouse-time-delay, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box B - Accounting Details
#let accounting-details-box(
  total-taxes-amount-manual-input: "", 
  mode-of-payment-name: "", 
  assessment-serial: "", assessment-number: "", post-entry-number: "", assessment-date: "",
  receipt-serial: "", receipt-number: "", receipt-date: "",
  guarantee-amount: "", guarantee-date: "",
  amount-of-global-taxes: "", total-amount-of-duty-and-tax: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if total-taxes-amount-manual-input == "" { total-taxes-amount-manual-input = gray-out-text("(1)") }
  if mode-of-payment-name == "" { mode-of-payment-name = gray-out-text("(2)") }
  if assessment-serial == "" { assessment-serial = gray-out-text("(3)") }
  if assessment-number == "" { assessment-number = gray-out-text("(4)") }
  if post-entry-number == "" { post-entry-number = gray-out-text("(5)") }
  if assessment-date == "" { assessment-date = gray-out-text("(6)") }
  if receipt-serial == "" { receipt-serial = gray-out-text("(7)") }
  if receipt-number == "" { receipt-number = gray-out-text("(8)") }
  if receipt-date == "" { receipt-date = gray-out-text("(9)") }
  if guarantee-amount == "" { guarantee-amount = gray-out-text("(10)") }
  if guarantee-date == "" { guarantee-date = gray-out-text("(11)") }
  if amount-of-global-taxes == "" { amount-of-global-taxes = gray-out-text("(12)") }
  if total-amount-of-duty-and-tax == "" { total-amount-of-duty-and-tax = gray-out-text("(13)") }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-4-and-half-x, cell-width-1x, cell-width-2x, cell-width-1x, cell-width-1x, cell-width-2x),
    rows: cell-height-1-and-half-x,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[B ACCOUNTING DETAILS],
    cell(
      colspan: 5,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(total-taxes-amount-manual-input, 100%)],
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Mode of payment],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(mode-of-payment-name, 100%)],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],

    // third row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Assessment number],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(assessment-serial, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(assessment-number, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(post-entry-number, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[Date],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(assessment-date, 100%)],

    // fourth row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Receipt number],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(receipt-serial, 100%)],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(receipt-number, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[Date],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(receipt-date, 100%)],

    // fifth row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Guarantee],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(guarantee-amount, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[Date],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(guarantee-date, 100%)],
    
    // sixth row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Total fees],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(amount-of-global-taxes, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[KHR],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
    
    // seventh row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Total fees],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(total-amount-of-duty-and-tax, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[KHR],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 50 - Principal
#let principal-box(principal-transit-code: "", principal-transit-name: "", representative-of-principal-for-transit: "", place-of-signature-of-transit: "", date-of-signature-of-transit: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if principal-transit-code == "" { principal-transit-code = gray-out-text("(1)") }
  if principal-transit-name == "" { principal-transit-name = gray-out-text("(2)") }
  if representative-of-principal-for-transit == "" { representative-of-principal-for-transit = gray-out-text("(3)") }
  if place-of-signature-of-transit == "" { place-of-signature-of-transit = gray-out-text("(4)") }
  if date-of-signature-of-transit == "" { date-of-signature-of-transit = gray-out-text("(5)") }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-3x, cell-width-1x, cell-width-1x, cell-width-2x, cell-width-2x, cell-width-2x, cell-width-3x),
    rows: cell-height-1-and-half-x,
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[50 Principal],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[No.],
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(principal-transit-code, 100%)],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Signature],
    
    // second row
    cell(
      colspan: 4,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(principal-transit-name, 100%)],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],

    // third row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Represented by],
    cell(
      colspan: 5,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(representative-of-principal-for-transit, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],

    // fourth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[Place and date],
    cell(
      colspan: 5,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(place-of-signature-of-transit, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(date-of-signature-of-transit, 100%)],
  )
  v(small-v-gap-table)
}

// Box C - Office of Departure
#let office-of-departure-box(note: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-9x),
    rows: (cell-height-1x, cell-height-5x),
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[C OFFICE OF DEPARTURE],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 51 - Intended Offices of Transit and Country
#let intended-offices-of-transit-and-country-box(note: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (auto, cell-width-3x, cell-width-2x, cell-width-2x, cell-width-2x, cell-width-2x),
    rows: cell-height-2x,
    
    // first row
    cell(
      rowspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + top
      )[51],
    cell(
      rowspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + top
      )[Intended offices#linebreak()of transit#linebreak()and country],
    cell(
      colspan: 4,
      align: left + horizon
      )[],
    
    
    // second row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      fill: sad-table-cell-background-color,
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      fill: sad-table-cell-background-color,
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      fill: sad-table-cell-background-color,
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      fill: sad-table-cell-background-color,
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 52 - Guarantee not valid for
#let guarantee-not-valid-for-box(guarantee-reference-code: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if guarantee-reference-code == "" {
    guarantee-reference-code = gray-out-text("(1)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (auto, cell-width-2-and-half-x, cell-width-8x, cell-width-1-and-half-x),
    rows: cell-height-1-and-half-x,
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      rowspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + top
      )[52],
    cell(
      rowspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + top
      )[Guarantee#linebreak()not valid for],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(guarantee-reference-code, 60%)],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Code],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 53 - Office of Destination and Country
#let office-of-destination-and-country-box(customs-office-of-destination-for-transit-code: "", customs-office-of-destination-for-transit-name: "", country-of-customs-office-of-destination-for-transit: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if customs-office-of-destination-for-transit-code == "" {
    customs-office-of-destination-for-transit-code = gray-out-text("(1)")
  }
  if customs-office-of-destination-for-transit-name == "" {
    customs-office-of-destination-for-transit-name = gray-out-text("(2)")
  }
  if country-of-customs-office-of-destination-for-transit == "" {
    country-of-customs-office-of-destination-for-transit = gray-out-text("(3)")
  }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-2x, cell-width-4x, cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    fill: sad-table-cell-background-color,
    
    // first row
    cell(
      colspan: 3,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[53 Office of destination and country],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(customs-office-of-destination-for-transit-code, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[
        #filling-area(customs-office-of-destination-for-transit-name, 100%)
      ],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(country-of-customs-office-of-destination-for-transit, 100%)
      ],
  )
  v(small-v-gap-table)
}

// Box D - Control by Office of Destination
#let control-by-office-of-destination-box(result-of-control: "", seals-affixed-number: "", seals-affixed-identity: "", transit-time-limit: "", customs-officer-name: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if result-of-control == "" { result-of-control = gray-out-text("(1)") }
  if seals-affixed-number == "" { seals-affixed-number = gray-out-text("(2)") }
  if seals-affixed-identity == "" { seals-affixed-identity = gray-out-text("(3)") }
  if transit-time-limit == "" { transit-time-limit = gray-out-text("(4)") }
  if customs-officer-name == "" { customs-officer-name = gray-out-text("(5)") }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-1-and-half-x, cell-width-2x, cell-width-1-and-half-x, cell-width-3x, cell-width-3x, cell-width-1x, cell-width-2x),
    rows: (cell-height-1x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 5,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[D CONTROL BY OFFICE OF DESTINATION],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[Stamp:],
    
    
    // second row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(result-of-control, 100%)],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
    
    // third row
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(seals-affixed-number, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(seals-affixed-identity, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(transit-time-limit, 100%)],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],

    // fourth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[Signature],
    cell(
      colspan: 2,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(customs-officer-name, 100%)],
    cell(
      colspan: 3,
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
  )
  v(small-v-gap-table)
}

// Box 54 - Place and Date
#let place-and-date-box(date-of-declaration: "", name-of-declarant: "", telephone-of-declarant: "", username-of-declarant: "") = {
  show table.cell: set text(
    font: sad-table-font,
    size: sad-table-font-size,
    weight: sad-table-font-weight,
    fill: sad-table-font-color,
  )
  if date-of-declaration == "" { date-of-declaration = gray-out-text("(1)") }
  if name-of-declarant == "" { name-of-declarant = gray-out-text("(2)") }
  if telephone-of-declarant == "" { telephone-of-declarant = gray-out-text("(3)") }
  if username-of-declarant == "" { username-of-declarant = gray-out-text("(4)") }
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (cell-width-5x, cell-width-4x),
    rows: (cell-height-1x, cell-height-1-and-half-x, cell-height-1-and-half-x, cell-height-1-and-half-x),
    
    // first row
    cell(
      colspan: 2,
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[54 Place and date],
    
    
    // second row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[
        #filling-area(date-of-declaration, 100%)
      ],
    
    // third row
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(name-of-declarant, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: none,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[],
    
    // fourth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[#filling-area(telephone-of-declarant, 100%)],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[#filling-area(username-of-declarant, 100%)],
  )
  v(small-v-gap-table)
}