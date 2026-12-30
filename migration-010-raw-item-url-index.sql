-- 取り込み時の重複確認を全件読みからインデックス検索に変えるため、item_url にインデックスを張る。
-- (source_id, external_id) は既存の UNIQUE 制約のインデックスを使う。
CREATE INDEX IF NOT EXISTS idx_raw_item_url ON raw_items(item_url);
