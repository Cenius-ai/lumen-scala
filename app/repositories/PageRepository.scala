package repositories

import anorm._
import anorm.SqlParser._
import models.Page
import java.time.Instant
import javax.inject._
import play.api.db.Database

@Singleton
class PageRepository @Inject() (db: Database) {

  private val pageParser: RowParser[Page] =
    (long("id") ~ str("slug") ~ str("title") ~ str("content") ~
      get[java.time.Instant]("created_at") ~ get[java.time.Instant]("updated_at")).map {
      case id ~ slug ~ title ~ content ~ createdAt ~ updatedAt =>
        Page(id, slug, title, content, createdAt, updatedAt)
    }

  def findAll(): List[Page] = db.withConnection { implicit conn =>
    SQL("SELECT * FROM pages ORDER BY updated_at DESC").as(pageParser.*)
  }

  def findBySlug(slug: String): Option[Page] = db.withConnection { implicit conn =>
    SQL("SELECT * FROM pages WHERE slug = {slug}")
      .on("slug" -> slug)
      .as(pageParser.singleOpt)
  }

  def findById(id: Long): Option[Page] = db.withConnection { implicit conn =>
    SQL("SELECT * FROM pages WHERE id = {id}")
      .on("id" -> id)
      .as(pageParser.singleOpt)
  }

  def existsBySlug(slug: String): Boolean = db.withConnection { implicit conn =>
    SQL("SELECT COUNT(*) FROM pages WHERE slug = {slug}")
      .on("slug" -> slug)
      .as(scalar[Long].single) > 0
  }

  def existsBySlugExcludingId(slug: String, excludeId: Long): Boolean = db.withConnection { implicit conn =>
    SQL("SELECT COUNT(*) FROM pages WHERE slug = {slug} AND id <> {id}")
      .on("slug" -> slug, "id" -> excludeId)
      .as(scalar[Long].single) > 0
  }

  def insert(slug: String, title: String, content: String, now: Instant): Option[Long] = db.withConnection { implicit conn =>
    SQL("""
      INSERT INTO pages (slug, title, content, created_at, updated_at)
      VALUES ({slug}, {title}, {content}, {createdAt}, {updatedAt})
    """).on(
      "slug" -> slug,
      "title" -> title,
      "content" -> content,
      "createdAt" -> now,
      "updatedAt" -> now
    ).executeInsert()
  }

  def update(id: Long, slug: String, title: String, content: String, now: Instant): Int = db.withConnection { implicit conn =>
    SQL("""
      UPDATE pages SET slug = {slug}, title = {title}, content = {content}, updated_at = {updatedAt}
      WHERE id = {id}
    """).on(
      "slug" -> slug,
      "title" -> title,
      "content" -> content,
      "updatedAt" -> now,
      "id" -> id
    ).executeUpdate()
  }

  def delete(id: Long): Int = db.withConnection { implicit conn =>
    SQL("DELETE FROM pages WHERE id = {id}")
      .on("id" -> id)
      .executeUpdate()
  }
}
