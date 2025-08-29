-- InspireCLI Content Database Schema
-- SQLite database for storing inspirational content

-- Main content table for all types of entries
CREATE TABLE content (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category TEXT NOT NULL CHECK (category IN ('quote', 'joke', 'fact')),
    text TEXT NOT NULL,
    author TEXT,
    source TEXT,
    tags TEXT, -- JSON array of tags for better categorization
    created_date TEXT DEFAULT CURRENT_TIMESTAMP,
    updated_date TEXT DEFAULT CURRENT_TIMESTAMP,
    quality_rating INTEGER DEFAULT 5 CHECK (quality_rating >= 1 AND quality_rating <= 5),
    is_active BOOLEAN DEFAULT 1
);

-- Index for fast category lookups
CREATE INDEX idx_content_category ON content(category);
CREATE INDEX idx_content_active ON content(is_active);
CREATE INDEX idx_content_quality ON content(quality_rating);

-- User favorites table
CREATE TABLE favorites (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    content_id INTEGER NOT NULL,
    saved_date TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (content_id) REFERENCES content(id),
    UNIQUE(content_id) -- Prevent duplicate favorites
);

-- Usage statistics table for analytics
CREATE TABLE usage_stats (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    content_id INTEGER NOT NULL,
    display_count INTEGER DEFAULT 1,
    last_displayed TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (content_id) REFERENCES content(id)
);

-- Content sources tracking
CREATE TABLE sources (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,
    url TEXT,
    description TEXT,
    is_active BOOLEAN DEFAULT 1
);

-- Link content to sources
CREATE TABLE content_sources (
    content_id INTEGER NOT NULL,
    source_id INTEGER NOT NULL,
    FOREIGN KEY (content_id) REFERENCES content(id),
    FOREIGN KEY (source_id) REFERENCES sources(id),
    PRIMARY KEY (content_id, source_id)
);

-- Views for easy querying
CREATE VIEW active_content AS 
SELECT * FROM content WHERE is_active = 1;

CREATE VIEW popular_content AS
SELECT c.*, COALESCE(us.display_count, 0) as displays
FROM content c 
LEFT JOIN usage_stats us ON c.id = us.content_id 
WHERE c.is_active = 1
ORDER BY displays DESC;