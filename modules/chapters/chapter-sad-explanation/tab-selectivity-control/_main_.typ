#import "../../../../lib/text.typ": *

#import "part/segment-01.typ": content as segment-01

#let node = "sad/tab-selectivity-control"
#let meta = node-meta(node)
#let title = meta.title
#let body = node-md(node, "introduction")
#let content = [
  == #{title}
  #body
  // #pagebreak()

  #segment-01
  #pagebreak()
]