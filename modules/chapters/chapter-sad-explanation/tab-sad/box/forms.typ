#import "../../../../../lib/sad-box.typ": *

#let title = [ប្រអប់ទី៣ - ទម្រង់]
#let overview = [
  #text(tracking:0.0em)[
    ប្រអប់នេះប្រើប្រាស់សម្រាប់បញ្ជាក់អំពីចំនួនសន្លឹក និងទំព័រនៃប្រតិវេទន៍គយ ដែលត្រូវប្រើប្រាស់ក្នុងប្រតិបត្តិការប្រកាសទំនិញជាក់ស្តែង។ នៅក្នុងប្រព័ន្ធស្វ័យប្រវត្តកម្ម ទោះបីជាឯកសារត្រូវបានរៀបចំជាទម្រង់អេឡិចត្រូនិកក៏ដោយ ប៉ុន្តែរចនាសម្ព័ន្ធទិន្នន័យនៃការរាប់សន្លឹកនៅតែមានសារៈសំខាន់ជាគោលការណ៍បច្ចេកទេស ដើម្បីកំណត់សមាមាត្ររវាងសន្លឹកដើម និងសន្លឹកបន្ត។ ការកំណត់ទិន្នន័យសន្លឹកទម្រង់បានត្រឹមត្រូវ ជួយរក្សាគុណភាពទិន្នន័យនៃរចនាសម្ព័ន្ធឯកសារសម្រាប់រដ្ឋបាលគយ និងជួយឱ្យធុរជនមានភាពងាយស្រួលក្នុងការផ្ទៀងផ្ទាត់ចំនួនមុខទំនិញសរុប និងចាត់ចែងឯកសាររដ្ឋបាល។
  ]
]
#let filling-condition = [#filling-condition-option.not-available]
#let filling-method = []
#let cross-field = []
#let reference-code = []
#let example = [
  ប្រតិវេទន៍គយមាន៥សន្លឹក ហើយទំព័រដែលកំពុងបើកបង្ហាញគឺទំព័រទី២
  #align(center)[#forms-box(number-of-form: "2", total-number-of-forms: "5")]
]
#let common-error = []
#let note = []
#let reference-document = []

// ============ Content Generation ============

#let content = [
  === #{title}
  #overview
  #align(center)[#forms-box()]
  #generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document)
  #pagebreak()
]