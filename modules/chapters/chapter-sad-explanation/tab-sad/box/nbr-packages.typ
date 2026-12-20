#import "../../../../../lib/sad-box.typ": *

#let title = [ប្រអប់ទី៦ - សរុបចំនួនភណ្ឌិកា]
#let overview = [
    ចំនួនភណ្ឌិកាសរុប សំដៅលើចំនួនសរុបនៃកញ្ចប់ទំនិញ ធុង កេស បាវ ឬដុំទាំងអស់ដែលត្រូវបានដឹកជញ្ជូនជាក់ស្តែងនៅក្នុងប្រតិវេទន៍គយនោះ ដោយមិនគិតទៅលើចំនួនមុខទំនិញឡើយ។ ការប្រកាសចំនួនកញ្ចប់សរុបបានត្រឹមត្រូវ គឺជួយឱ្យមន្ត្រីគយផ្ទៀងផ្ទាត់បរិមាណវេចខ្ចប់ជាក់ស្តែងបានយ៉ាងសុក្រឹត និងជួយធុរជនក្នុងការបញ្ចៀសបញ្ហា សំដៅពន្លឿនកិច្ចសម្រួលពាណិជ្ជកម្មក្នុងការបញ្ចេញទំនិញ។
]
#let filling-condition = [#filling-condition-option.required]
#let filling-method = [
  ប្រតិវេទករត្រូវវាយបញ្ចូលចំនួនលេខសរុបនៃកញ្ចប់ទំនិញ ដោយផ្អែកលើទិន្នន័យជាក់ស្តែងដែលមានបញ្ជាក់នៅលើបញ្ជីវេចខ្ចប់ និងលិខិតដឹកជញ្ជូន
]
#let cross-field = []
#let reference-code = []
#let example = [
  - ឧទាហរណ៍ទី១៖ #text(tracking:-0.0em)[ទំនិញត្រូវបានវេចខ្ចប់ជាកេសសរុបមានចំនួន ១៥០ កេស ត្រូវបញ្ចូលលេខ 150]
  #align(center)[#nbr-packages-box(number-of-packages: "150")]
  - ឧទាហរណ៍ទី២៖ ទំនិញជាប្រភេទធ្យូងថ្មដែលត្រូវបានដឹកជញ្ជូនដោយមិនមានកាវវេចខ្ចប់ ត្រូវបញ្ចូលលេខ ១
  #align(center)[#nbr-packages-box(number-of-packages: "1")]
]
#let common-error = [
  កំហុសដែលកើតមានជាចំបង
]
#let note = [ក្នុងករណីជាទំនិញចាក់ធា (ទំនិញរាយ) ដែលគ្មានការវេចខ្ចប់ ឬមិនអាចរាប់បាន ប្រតិវេទករត្រូវវាយបញ្ចូលលេខ ១ ទៅក្នុងប្រអប់នេះ។]
#let reference-document = []

// ============ Content Generation ============

#let content = [
  === #{title}
  #overview
  #align(center)[#nbr-packages-box()]
  #generate-sad-explanation(filling-condition, filling-method, cross-field, reference-code, example, common-error, note, reference-document)
  #pagebreak()
]