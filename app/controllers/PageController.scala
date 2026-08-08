package controllers

import models.Page
import play.api.data._
import play.api.data.Forms._
import play.api.mvc._
import play.api.libs.json._
import repositories.{PageRepository, LinkRepository}
import services.{MarkdownService, BacklinkService}
import java.time.Instant
import javax.inject._

case class PageFormData(title: String, content: String)

@Singleton
class PageController @Inject() (
  val controllerComponents: ControllerComponents,
  pageRepo: PageRepository,
  linkRepo: LinkRepository,
  markdownService: MarkdownService,
  backlinkService: BacklinkService
) extends BaseController {

  private val pageForm: Form[PageFormData] = Form(
    mapping(
      "title"   -> nonEmptyText,
      "content" -> nonEmptyText
    )(PageFormData.apply)(PageFormData.unapply)
  )

  // ---------------------------------------------------------------
  // Slug helpers
  // ---------------------------------------------------------------

  private def slugify(title: String): String =
    title.trim.toLowerCase
      .replaceAll("\\s+", "-")
      .replaceAll("[^a-z0-9-]", "")
      .replaceAll("-+", "-")
      .replaceAll("^-|-$", "")

  // ---------------------------------------------------------------
  // GET /pages/new
  // ---------------------------------------------------------------
  def newPage(): Action[AnyContent] = Action { implicit request =>
    Ok(views.html.create(pageForm))
  }

  // ---------------------------------------------------------------
  // POST /pages
  // ---------------------------------------------------------------
  def create(): Action[AnyContent] = Action { implicit request =>
    pageForm.bindFromRequest().fold(
      formWithErrors => BadRequest(views.html.create(formWithErrors)),
      formData => {
        val slug = slugify(formData.title)
        if (slug.isEmpty) {
          val errForm = pageForm.fill(formData).withGlobalError("Title must contain at least one letter or number.")
          BadRequest(views.html.create(errForm))
        } else if (pageRepo.existsBySlug(slug)) {
          val errForm = pageForm.fill(formData).withError("title", "A page with this title already exists. Please choose a different title.")
          BadRequest(views.html.create(errForm))
        } else {
          val now = Instant.now()
          pageRepo.insert(slug, formData.title, formData.content, now) match {
            case Some(pageId) =>
              backlinkService.rebuildLinksForPage(pageId, formData.content, markdownService)
              backlinkService.populateRetroactiveBacklinks(slug, markdownService)
              Redirect(routes.PageController.show(slug))
                .flashing("success" -> "Page created successfully.")
            case None =>
              InternalServerError("Failed to create page.")
          }
        }
      }
    )
  }

  // ---------------------------------------------------------------
  // GET /pages/:slug
  // ---------------------------------------------------------------
  def show(slug: String): Action[AnyContent] = Action { implicit request =>
    pageRepo.findBySlug(slug) match {
      case Some(page) =>
        val htmlContent = markdownService.renderMarkdown(page.content)
        val backlinks = linkRepo.findBacklinksByTargetSlug(slug)
        Ok(views.html.page(page, htmlContent, backlinks))
      case None =>
        // Check if any page links to this slug (orphan target)
        val orphanBacklinks = linkRepo.findBacklinksByTargetSlug(slug)
        if (orphanBacklinks.nonEmpty) {
          Ok(views.html.create(
            pageForm.fill(PageFormData(titleToSlugReverse(slug), "")),
            Some(s"Page '$slug' does not exist yet, but ${orphanBacklinks.size} page(s) link here. Create it below."),
            prefillSlug = Some(slug)
          ))
        } else {
          NotFound(views.html.notFound(slug))
        }
    }
  }

  // ---------------------------------------------------------------
  // GET /pages/:slug/edit
  // ---------------------------------------------------------------
  def edit(slug: String): Action[AnyContent] = Action { implicit request =>
    pageRepo.findBySlug(slug) match {
      case Some(page) =>
        val filledForm = pageForm.fill(PageFormData(page.title, page.content))
        Ok(views.html.edit(filledForm, page))
      case None =>
        NotFound(views.html.notFound(slug))
    }
  }

  // ---------------------------------------------------------------
  // POST /pages/:slug/update
  // ---------------------------------------------------------------
  def update(slug: String): Action[AnyContent] = Action { implicit request =>
    pageRepo.findBySlug(slug) match {
      case None =>
        NotFound(views.html.notFound(slug))
      case Some(page) =>
        pageForm.bindFromRequest().fold(
          formWithErrors => BadRequest(views.html.edit(formWithErrors, page)),
          formData => {
            val newSlug = slugify(formData.title)
            if (newSlug.isEmpty) {
              val errForm = pageForm.fill(formData).withGlobalError("Title must contain at least one letter or number.")
              BadRequest(views.html.edit(errForm, page))
            } else if (newSlug != slug && pageRepo.existsBySlugExcludingId(newSlug, page.id)) {
              val errForm = pageForm.fill(formData).withError("title", "A page with this title already exists. Please choose a different title.")
              BadRequest(views.html.edit(errForm, page))
            } else {
              val now = Instant.now()
              pageRepo.update(page.id, newSlug, formData.title, formData.content, now)
              backlinkService.rebuildLinksForPage(page.id, formData.content, markdownService)

              // If slug changed, retroactively repopulate for new slug
              if (newSlug != slug) {
                backlinkService.populateRetroactiveBacklinks(newSlug, markdownService)
              }

              Redirect(routes.PageController.show(newSlug))
                .flashing("success" -> "Page updated successfully.")
            }
          }
        )
    }
  }

  // ---------------------------------------------------------------
  // GET /pages/:slug/delete
  // ---------------------------------------------------------------
  def deleteConfirm(slug: String): Action[AnyContent] = Action { implicit request =>
    pageRepo.findBySlug(slug) match {
      case Some(page) => Ok(views.html.delete(page))
      case None => NotFound(views.html.notFound(slug))
    }
  }

  // ---------------------------------------------------------------
  // POST /pages/:slug/delete
  // ---------------------------------------------------------------
  def delete(slug: String): Action[AnyContent] = Action { implicit request =>
    pageRepo.findBySlug(slug) match {
      case Some(page) =>
        linkRepo.deleteBySourcePageId(page.id)
        pageRepo.delete(page.id)
        Redirect(routes.HomeController.index())
          .flashing("success" -> s"Page '${page.title}' deleted.")
      case None =>
        NotFound(views.html.notFound(slug))
    }
  }

  // ---------------------------------------------------------------
  // GET /api/pages — JSON list
  // ---------------------------------------------------------------
  def listJson(): Action[AnyContent] = Action {
    val pages = pageRepo.findAll()
    val counts = linkRepo.backlinkCounts()
    val json = Json.toJson(pages.map { p =>
      Json.obj(
        "id"         -> p.id,
        "slug"       -> p.slug,
        "title"      -> p.title,
        "updatedAt"  -> p.updatedAt.toString,
        "backlinks"  -> BigDecimal(counts.getOrElse(p.slug, 0))
      )
    })
    Ok(json)
  }

  // ---------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------

  /** Rough reverse of slugify for the "create this missing page" hint. */
  private def titleToSlugReverse(slug: String): String =
    slug.split("-").map(_.capitalize).mkString(" ")
}
