# --- !Ups

CREATE TABLE pages (
  id         BIGINT AUTO_INCREMENT PRIMARY KEY,
  slug       VARCHAR(255) NOT NULL,
  title      VARCHAR(512) NOT NULL,
  content    CLOB NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX idx_pages_slug ON pages(slug);

CREATE TABLE links (
  id              BIGINT AUTO_INCREMENT PRIMARY KEY,
  source_page_id  BIGINT NOT NULL,
  target_slug     VARCHAR(255) NOT NULL,
  CONSTRAINT fk_links_source FOREIGN KEY (source_page_id) REFERENCES pages(id) ON DELETE CASCADE
);

CREATE INDEX idx_links_source ON links(source_page_id);
CREATE INDEX idx_links_target ON links(target_slug);

# --- !Downs

DROP INDEX IF EXISTS idx_links_target;
DROP INDEX IF EXISTS idx_links_source;
DROP TABLE IF EXISTS links;
DROP INDEX IF EXISTS idx_pages_slug;
DROP TABLE IF EXISTS pages;
