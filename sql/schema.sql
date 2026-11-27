CREATE TABLE IF NOT EXISTS exome_variants (
  id BIGINT AUTO_INCREMENT PRIMARY KEY,
  chr VARCHAR(10), start_pos INT, end_pos INT,
  ref VARCHAR(500), alt VARCHAR(500),
  func VARCHAR(60), gene VARCHAR(200), exonic_func VARCHAR(60), aachange TEXT,
  af DOUBLE NULL, af_popmax DOUBLE NULL,
  clnsig VARCHAR(120), clnrevstat VARCHAR(120), clndn TEXT,
  gt VARCHAR(5), dp INT, gq INT, ab DOUBLE NULL, qual DOUBLE NULL,
  INDEX idx_gene (gene), INDEX idx_af (af_popmax), INDEX idx_clnsig (clnsig), INDEX idx_pos (chr, start_pos)
);
