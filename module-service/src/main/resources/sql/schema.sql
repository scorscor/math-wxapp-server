-- 如果表已存在，添加新字段
ALTER TABLE sys_menu ADD COLUMN IF NOT EXISTS path VARCHAR(100) COMMENT '路径（URL的最后一部分）';
ALTER TABLE sys_menu ADD COLUMN IF NOT EXISTS no_cache TINYINT(1) DEFAULT 0 COMMENT '是否缓存（0：不缓存，1：缓存）';
ALTER TABLE sys_menu ADD COLUMN IF NOT EXISTS affix TINYINT(1) DEFAULT 0 COMMENT '是否固定在标签栏（0：不固定，1：固定）';
ALTER TABLE sys_menu ADD COLUMN IF NOT EXISTS title VARCHAR(100) COMMENT '菜单标题（显示名称）';

-- 更新path字段，从url中提取最后一部分
UPDATE sys_menu SET path = SUBSTRING_INDEX(url, '/', -1) WHERE path IS NULL AND url IS NOT NULL;

-- 将当前name字段的值复制到title字段
UPDATE sys_menu SET title = name WHERE title IS NULL;

-- 更新name字段，根据url处理（例如：/system/admin 处理为 system admin）
UPDATE sys_menu SET name = REPLACE(
    TRIM(
        CONCAT(
            IF(SUBSTRING(url, 1, 1) = '/', 
               SUBSTRING(url, 2), 
               url
            )
        )
    ), 
    '/', 
    ' '
) WHERE url IS NOT NULL; 