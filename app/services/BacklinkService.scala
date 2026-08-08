package services

import repositories.{LinkRepository, PageRepository}
import javax.inject._
import scala.concurrent.{ExecutionContext, Future}

@Singleton
class BacklinkService @Inject() (
  pageRepo: PageRepository,
  linkRepo: LinkRepository
)(implicit ec: ExecutionContext) {

  /**
   * Rebuild links for a page: delete existing links, extract wiki links
   * from content, and insert new links.
   */
  def rebuildLinksForPage(pageId: Long, content: String, markdownService: MarkdownService): Unit = {
    linkRepo.deleteBySourcePageId(pageId)
    val targets = markdownService.extractWikiLinks(content)
    targets.foreach { slug =>
      linkRepo.insert(pageId, slug)
    }
  }

  /**
   * Retroactively populate backlinks: scan all pages for wiki links
   * pointing to `targetSlug`, and create Link records for any that don't already exist.
   * Call this after creating a new page or renaming a page.
   */
  def populateRetroactiveBacklinks(targetSlug: String, markdownService: MarkdownService): Unit = {
    val allPages = pageRepo.findAll()

    // For renaming: also check old slug (passed separately)
    allPages.foreach { page =>
      val extractedSlugs = markdownService.extractWikiLinks(page.content)
      if (extractedSlugs.contains(targetSlug)) {
        // Check if link already exists
        val existingLinks = linkRepo.findBySourcePageId(page.id)
        val alreadyLinked = existingLinks.exists(_.targetSlug == targetSlug)
        if (!alreadyLinked) {
          linkRepo.insert(page.id, targetSlug)
        }
      }
    }
  }
}
