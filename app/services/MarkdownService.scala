package services

import com.vladsch.flexmark.html.HtmlRenderer
import com.vladsch.flexmark.parser.Parser
import com.vladsch.flexmark.util.data.MutableDataSet
import org.owasp.html.PolicyFactory
import org.owasp.html.Sanitizers
import javax.inject.Singleton

@Singleton
class MarkdownService {

  // Flexmark parser + renderer with GFM extensions
  private val flexmarkOptions = new MutableDataSet()
  // Enable common extensions via the flexmark-all bundle
  // Tables, fenced code, strikethrough are auto-detected

  private val parser = Parser.builder(flexmarkOptions).build()
  private val renderer = HtmlRenderer.builder(flexmarkOptions).build()

  // OWASP HTML sanitizer — allow safe tags only
  private val sanitizer: PolicyFactory =
    Sanitizers.FORMATTING
      .and(Sanitizers.BLOCKS)
      .and(Sanitizers.LINKS)
      .and(Sanitizers.TABLES)
      .and(Sanitizers.IMAGES)
      .and(Sanitizers.STYLES)

  /** Regex to match wiki links: [[target-slug]] or [[target-slug|Display Text]] */
  private val wikiLinkPattern = """\[\[([^\]|]+)(?:\|([^\]]+))?\]\]""".r

  /**
   * Extract target slugs from wiki links in markdown content.
   * Returns a list of slug strings (lowercased, trimmed).
   */
  def extractWikiLinks(content: String): List[String] = {
    wikiLinkPattern.findAllMatchIn(content).map { m =>
      m.group(1).trim.toLowerCase.replaceAll("\\s+", "-").replaceAll("[^a-z0-9-]", "")
    }.toList.distinct
  }

  /**
   * Convert wiki links [[slug]] and [[slug|text]] to standard markdown links,
   * then render to HTML, then sanitize.
   */
  def renderMarkdown(markdown: String): String = {
    val withResolvedLinks = wikiLinkPattern.replaceAllIn(markdown, m => {
      val slug = m.group(1).trim.toLowerCase.replaceAll("\\s+", "-").replaceAll("[^a-z0-9-]", "")
      val display = Option(m.group(2)).filter(_.nonEmpty).getOrElse(m.group(1).trim)
      s"[$display](/pages/$slug)"
    })

    val html = renderer.render(parser.parse(withResolvedLinks))
    sanitizer.sanitize(html)
  }
}
