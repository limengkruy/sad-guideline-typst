#import "../../../../../lib/sad-box.typ": *

#let title = [ប្រអប់ទី១៦ - ប្រទេសដើមកំណើតទំនិញ]
#let overview = [
  #text(tracking:0.02em)[
    ប្រទេសដើមកំណើត ជាប្រទេសដែលទំនិញត្រូវបានផលិត ឬកែច្នៃស្របតាមលក្ខណៈវិនិច្ឆ័យដែលមានចែង សម្រាប់ជាគោលបំណងនៃការប្រើប្រាស់តារាងពន្ធគយ ស្របតាមការកម្រិតកំណត់លើបរិមាណ ឬករណីផ្សេងទៀតដែលពាក់ព័ន្ធនឹងវិស័យពាណិជ្ជកម្ម។
  ]
]
#let filling-condition = [#filling-condition-option.required]
#let filling-method = [
  ការបំពេញប្រអប់នេះត្រូវបែងចែកជា២ករណី៖
  - #text(tracking:-0.02em)[ករណីទី១ រាល់ទំនិញនៅក្នុងប្រតិវេទន៍មានដើមកំណើតពីប្រទេសដូចគ្នា ដូចនេះត្រូវជ្រើសរើសប្រទេសនោះជាប្រទេសដើមកំណើតទំនិញ]
  - #text(tracking:-0.02em)[ករណីទី២ រាល់ទំនិញនៅក្នុងប្រតិវេទន៍មានដើមកំណើតពីប្រទេសផ្សេងៗគ្នា ត្រូវជ្រើសរើសយក MANY]
]
#let cross-field = []
#let reference-code = []
#let example = [
  - ឧទាហរណ៍ទី១៖ ក្រុមហ៊ុននៅក្នុងប្រទេសកម្ពុជានាំចេញអង្ករ២ប្រភេទដែលបានដាំដុះនៅប្រទេសកម្ពុជា ដូចនេះប្រអប់ទី១៦ ត្រូវតែជ្រើសរើស ប្រទេសកម្ពុជា
  #align(center)[#country-of-origin-box(country-name: "Cambodia")]

  - ឧទាហរណ៍ទី២៖ ក្រុមហ៊ុននៅក្នុងប្រទេសកម្ពុជានាំចូលទំនិញពីប្រទេសវៀតណាម ដែលទំនិញក្នុងប្រតិវេទន៍មាន២ប្រភេទ ដោយប្រភេទទី១មានដើមកំណើតនៅប្រទេសប្រទេសចិន និងប្រភេទទី២មានដើមកំណើតនៅប្រទេសវៀតណាម ដូចនេះប្រអប់ទី១៦ ត្រូវតែជ្រើសរើស MANY
  #align(center)[#country-of-origin-box(country-name: "MANY")]
]
#let common-error = [
  ប្រតិវេទករជ្រើសររើសយកប្រទេសណាមួយជំនួសជមម្រើស MANY ក្នុងករណីដែលទំនិញមានដើមកំណើតពីប្រទេសផ្សេងៗគ្នាក្នុងប្រតិវេទន៍តែមួយ
]
#let note = [
  ប្រទេសដើមកំណើតនឹងត្រូវបំពេញដោយឡែកម្ដងទៀតតាមទៅតាមមុខទំនិញនីមួយៗ។
]
#let reference-document = []

// ============ Content Generation ============

#let content = [
  === #{title}
  #overview
  #align(center)[#country-of-origin-box()]
  #generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document)
  #pagebreak()
]