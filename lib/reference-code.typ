#import "../layout/theme.typ": *
#import "../layout/template.typ": *
#import "text.typ": *
#import "area.typ": *
#import table: cell, header

#let table-header-text(_text) = {
  text(
    font: header-font, 
    size: body-font-size,
    fill: body-font-color, 
    style: body-font-style, 
    weight: body-font-weight, 
    stroke: if body-font-weight == "bold" { (paint: body-font-color, thickness: bold-thickness) } else { none }
  )[#_text]
}

// Trade Flow Code
#let trade-flow-code-table() = {
  show table.cell: set text(
    font: body-font-no-auto,
    size: body-font-size,
    weight: body-font-weight,
    fill: body-font-color,
  )
  v(small-v-gap-table)
  table(
    stroke: none,
    columns: (10%, 90%),
    rows: cell-height-2x,
    
    // first row
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: center + horizon
      )[#table-header-text("កូដ")],
    cell(
      stroke: (
        top: table-border-size + sad-table-border-color,
        bottom: table-border-size + sad-table-border-color,
        left: none,
        right: table-border-size + sad-table-border-color,
      ),
      align: center + horizon
      )[#table-header-text("ពិពណ៌នា")],

    // second row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      colspan: 2,
      align: left + horizon
      )[#table-header-text("ប្រភេទប្រតិវេទន៍នាំចេញ")],

    // third row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[EX1],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចេញស្ថាពរ],
    
    // fourth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[EX2],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចេញបណ្តោះអាសន្ន],

    // fifth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[EX3],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចេញទៅវិញនូវទំនិញដែលបាននាំចូលបណ្ដោះអាសន្ន],

    // sixth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      colspan: 2,
      align: left + horizon
      )[#table-header-text("ប្រភេទប្រតិវេទន៍នាំចូល")],

    // seventh row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[IM4],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចូលស្ថាពរ ឬការនាំចូលដើម្បីប្រើប្រាស់ក្នុងស្រុក],
    
    // eighth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[IM5],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចូលបណ្ដោះអាសន្នសម្រាប់ការកែច្នៃ],

    // ninth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[IM6],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចូលមកវិញនូវទំនិញដែលបាននាំចេញបណ្ដោះអាសន្ន],

    // tenth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[IM7],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចូលដាក់ក្នុងភណ្ឌាគារគយ],

    // eleventh row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[IM8],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការដឹកជញ្ជូន],
    
    // twelfth row
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: none,
      ),
      align: left + horizon
      )[IM9],
    cell(
      stroke: (
        top: none,
        bottom: table-border-size + sad-table-border-color,
        left: table-border-size + sad-table-border-color,
        right: table-border-size + sad-table-border-color,
      ),
      align: left + horizon
      )[ការនាំចូលដាក់ក្នុងតំបន់រួចពន្ធ ឬតំបន់សេដ្ឋកិច្ចពិសេស],
    
  )
  v(small-v-gap-table)
}
