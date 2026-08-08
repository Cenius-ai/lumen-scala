package models

import java.time.Instant

case class Page(
  id: Long,
  slug: String,
  title: String,
  content: String,
  createdAt: Instant,
  updatedAt: Instant
)

case class Link(
  id: Long,
  sourcePageId: Long,
  targetSlug: String
)

/** Backlink view — a page that links TO the current page. */
case class Backlink(
  sourcePageId: Long,
  sourceTitle: String,
  sourceSlug: String
)

case class PageListItem(
  slug: String,
  title: String,
  updatedAt: Instant,
  backlinkCount: Int
)
