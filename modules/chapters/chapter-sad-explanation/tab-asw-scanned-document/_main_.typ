
#import "../../../../lib/text.typ": *

#import "part/general-segment.typ": content as general-segment
#import "part/item.typ": content as item

#let node = "sad/tab-asw-scanned-document"
#let meta = node-meta(node)
#let title = meta.title
#let body = node-md(node, "introduction")
#let content = [
  == #{title}
  #body

  #general-segment
  #item
  #pagebreak()
]