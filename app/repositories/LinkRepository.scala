package repositories

import anorm._
import anorm.SqlParser._
import models.{Link, Backlink}
import javax.inject._
import play.api.db.Database

@Singleton
class LinkRepository @Inject() (db: Database) {

  private val linkParser: RowParser[Link] =
    (long("id") ~ long("source_page_id") ~ str("target_slug")).map {
      case id ~ source ~ target => Link(id, source, target)
    }

  private val backlinkParser: RowParser[Backlink] =
    (long("id") ~ str("title") ~ str("slug")).map {
      case sourceId ~ title ~ slug => Backlink(sourceId, title, slug)
    }

  def findBySourcePageId(sourcePageId: Long): List[Link] = db.withConnection { implicit conn =>
    SQL("SELECT * FROM links WHERE source_page_id = {id}")
      .on("id" -> sourcePageId)
      .as(linkParser.*)
  }

  /** Get all incoming backlinks for a given target slug (pages that link TO this slug). */
  def findBacklinksByTargetSlug(targetSlug: String): List[Backlink] = db.withConnection { implicit conn =>
    SQL("""
      SELECT p.id, p.title, p.slug
      FROM links l
      JOIN pages p ON p.id = l.source_page_id
      WHERE l.target_slug = {slug}
      ORDER BY p.title
    """).on("slug" -> targetSlug).as(backlinkParser.*)
  }

  def insert(sourcePageId: Long, targetSlug: String): Option[Long] = db.withConnection { implicit conn =>
    SQL("INSERT INTO links (source_page_id, target_slug) VALUES ({sid}, {slug})")
      .on("sid" -> sourcePageId, "slug" -> targetSlug)
      .executeInsert()
  }

  def deleteBySourcePageId(sourcePageId: Long): Int = db.withConnection { implicit conn =>
    SQL("DELETE FROM links WHERE source_page_id = {id}")
      .on("id" -> sourcePageId)
      .executeUpdate()
  }

  /** Count backlinks for each page slug — used for homepage listing. */
  def backlinkCounts(): Map[String, Int] = db.withConnection { implicit conn =>
    val rows = SQL("""
      SELECT target_slug, COUNT(*) as cnt
      FROM links
      GROUP BY target_slug
    """).as((str("target_slug") ~ int("cnt")).*)
    rows.map { case slug ~ cnt => slug -> cnt }.toMap
  }
}
