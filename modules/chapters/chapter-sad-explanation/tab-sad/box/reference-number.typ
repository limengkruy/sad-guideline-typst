#import "../../../../../lib/sad-box.typ": *

#let title = [ប្រអប់ទី៧ - លេខយោងប្រតិវេទករ]
#let overview = [
  #text(tracking:0.0em)[
    លេខយោងប្រតិវេទករផ្តល់លទ្ធភាពជូនប្រតិវេទករក្នុងការកត់ត្រានូវលេខកូដសម្គាល់ ឬលេខយោងផ្ទាល់ខ្លួន ដើម្បីភាពងាយស្រួលក្នុងការគ្រប់គ្រង តាមដាន និងទាញយកទិន្នន័យឯកសារ។
  ]
]
#let filling-condition = [#filling-condition-option.optional]
#let filling-method = [
  #text(tracking:-0.01em)[ប្រតិវេទករអាចវាយបញ្ចូលលេខកូដដែលបង្កើតឡើងសម្រាប់ចងចាំដោយខ្លួនឯង ឬកំណត់ដោយក្រុមហ៊ុនផ្ទាល់]
]
#let cross-field = []
#let reference-code = []
#let example = [
  #align(center)[#reference-number-box(reference-year: "2026", reference-number: "EXP2026-0042")]
  #align(center)[#reference-number-box(reference-year: "2026", reference-number: "JOB-OCT-09")]
]
#let common-error = [
  - ការភាន់ច្រឡំយកលេខយោងប្រតិវេទករ ទៅប្រើប្រាស់ជំនួសឱ្យលេខបញ្ជិកាគយ (ក្នុងប្រអប់ A) នៅពេលធ្វើទំនាក់ទំនង ឬសាកសួរឯកសារជាមួយមន្រ្តីគយ
  - ការបញ្ចូលតួអក្សរពិសេសមួយចំនួនដែលប្រព័ន្ធមិនគាំទ្រ អាចបង្កជាកំហុសពេលចុះបញ្ជិកា
]
#let note = [
  - ទិន្នន័យក្នុងប្រអប់នេះមិនអនុញ្ញាតឱ្យបញ្ចូលស្ទួនបានឡើយ សម្រាប់ក្រុមហ៊ុនប្រតិវេទករតែមួយ និងក្នុងឆ្នាំតែមួយ។
  - #text(tracking:-0.01em)[ទិន្នន័យនៅក្នុងប្រអប់នេះគ្រាន់តែជាព័ត៌មានយោងសម្រាប់ប្រើប្រាស់ផ្ទាល់ខ្លួនរបស់ប្រតិវេទករប៉ុណ្ណោះ វាមិនមានអានុភាពគតិយុត្ត ឬជះឥទ្ធិពលដល់ការគណនាពន្ធ-អាករ និងការវិភាគហានិភ័យនៃប្រតិវេទន៍គយឡើយ។]
]
#let reference-document = []

// ============ Content Generation ============

#let content = [
  === #{title}
  #overview
  #align(center)[#reference-number-box()]
  #generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document)
  #pagebreak()
]