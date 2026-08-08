package controllers

import models.PageListItem
import play.api.mvc._
import repositories.{PageRepository, LinkRepository}
import javax.inject._

@Singleton
class HomeController @Inject() (
  val controllerComponents: ControllerComponents,
  pageRepo: PageRepository,
  linkRepo: LinkRepository
) extends BaseController {

  def index(): Action[AnyContent] = Action { implicit request: Request[AnyContent] =>
    val pages = pageRepo.findAll()
    val counts = linkRepo.backlinkCounts()

    val items = pages.map { p =>
      PageListItem(
        slug = p.slug,
        title = p.title,
        updatedAt = p.updatedAt,
        backlinkCount = counts.getOrElse(p.slug, 0)
      )
    }

    Ok(views.html.index(items))
  }
}
