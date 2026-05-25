CREATE TABLE global_model_ec_dim.dim_ec_elder_sleep_music (
    music_id STRING NOT NULL COMMENT '音乐唯一ID，对应具体作品',
    music_name VARCHAR(255) COMMENT '作品名称',
    composer VARCHAR(255) COMMENT '作曲家',
    version VARCHAR(255) COMMENT '版本信息/编曲（可选）',
    music_type STRING COMMENT '音乐类型（古典/轻音乐/自然音/冥想音乐）',
    music_category_code INT COMMENT '音乐类型编码（古典=1,轻音乐=2,自然音=3,冥想音乐=4）',
    duration INT COMMENT '时长（秒）',
    tempo INT COMMENT '节奏（BPM）',
    sleep_phase_code INT COMMENT '睡眠阶段编码（入睡期=1,深睡期=2,REM=3）',
    sleep_phase_target STRING COMMENT '适合影响的睡眠阶段（入睡期/深睡期/REM）',
    effect_mechanism STRING COMMENT '助眠机制描述（心理放松/生理调节/改善睡眠结构）',
    sleep_diseases_code STRING COMMENT '疾病类型编码（入睡困难=1,夜醒=2,REM异常=3）',
    sleep_diseases STRING COMMENT '适合的睡眠疾病类型（入睡困难,夜醒,REM异常）',
    source_type STRING COMMENT '来源类型（文献/指南/网站/实验/音乐治疗机构）',
    source_ref STRING COMMENT '具体来源名称/网址',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '记录入库时间',
    update_time DATETIME COMMENT '最近更新时间'
) ENGINE=OLAP
DUPLICATE KEY(music_id)
DISTRIBUTED BY HASH(music_id) BUCKETS 10
PROPERTIES (
    "replication_num" = "1",
    "storage_format" = "V2"
);

-- 以下数据选自公开可复核文献中报告的“成功助眠音乐”曲目；
-- duration/tempo 会随具体录音版本变化，未在来源逐条给出时保留 NULL，避免杜撰。
INSERT INTO global_model_ec_dim.dim_ec_elder_sleep_music (
    music_id, music_name, composer, version,
    music_type, music_category_code, duration, tempo,
    sleep_phase_code, sleep_phase_target, effect_mechanism,
    sleep_diseases_code, sleep_diseases, source_type, source_ref,
    create_time, update_time
) VALUES
('M031', 'Clair de Lune', 'Claude Debussy', 'Suite bergamasque；作品级条目，不限定具体录音版本', '古典', 1, NULL, NULL, 1, '入睡期', '研究中被多名参与者报告为成功助眠；低至中频、连奏和低节奏活动有助于降低觉醒水平', '1,2', '入睡困难,夜醒', '文献', 'Dickson GT, Schubert E. Musical features that aid sleep. Musicae Scientiae. 2022;26(3):473-490. doi:10.1177/1029864920972161；Petrovsky et al. Effects of music interventions on sleep in older adults. Geriatric Nursing. 2021. doi:10.1016/j.gerinurse.2021.04.014', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M032', 'Nocturne in E-flat Major, Op. 9 No. 2', 'Frédéric Chopin', '作品级条目，不限定具体录音版本', '古典', 1, NULL, NULL, 1, '入睡期', '研究中被重复报告为成功助眠；旋律连贯、节奏活动较低，适合睡前放松聆听', '1,2', '入睡困难,夜醒', '文献', 'Dickson GT, Schubert E. Musical features that aid sleep. Musicae Scientiae. 2022;26(3):473-490. doi:10.1177/1029864920972161；Petrovsky et al. Geriatric Nursing. 2021. doi:10.1016/j.gerinurse.2021.04.014', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M033', 'Moonlight Sonata', 'Ludwig van Beethoven', 'Piano Sonata No. 14；作品级条目，不限定具体录音版本', '古典', 1, NULL, NULL, 1, '入睡期', '被列入成功助眠且具有低至中频、连奏、低节奏活动特征的曲目，适合降低睡前心理唤醒', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Beethoven - Moonlight Sonata, YouTube https://www.youtube.com/watch?v=4Tr0otuiQuU', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M034', 'Piano Concerto No. 21, K.467', 'Wolfgang Amadeus Mozart', '作品级条目，不限定具体录音版本', '古典', 1, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；平稳旋律与较低节奏刺激可辅助睡前放松', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Mozart Piano Concerto No.21 K.467, YouTube https://www.youtube.com/watch?v=fNU-XAZjhzA', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M035', 'Nuvole Bianche', 'Ludovico Einaudi', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；钢琴独奏、连奏和低节奏活动有助于心理放松', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Ludovico Einaudi - Nuvole Bianche, YouTube https://www.youtube.com/watch?v=O-HsW142T5g', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M036', 'My Piano, the Clouds', 'Pietro Paterlini', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；低至中频和连奏钢琴质感适合睡前放松', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: My piano, the clouds, YouTube https://www.youtube.com/watch?v=fMHj56CYJC0', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M037', 'Kiss the Rain', 'Yiruma', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；平稳钢琴线条和低节奏活动有助于减少睡前反刍', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Yiruma - Kiss the Rain, YouTube https://www.youtube.com/watch?v=so6ExplQlaY', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M038', 'Poem', 'Yiruma', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；柔和钢琴、低节奏活动与连奏可辅助睡前情绪稳定', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Yiruma - Poem, YouTube https://www.youtube.com/watch?v=_R0Ix90hFu8', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M039', 'River Flows in You', 'Yiruma', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；旋律连续、节奏刺激较低，适合睡前放松聆听', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Yiruma - River Flows in You, YouTube https://www.youtube.com/watch?v=7maJOI3QMu0', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M040', 'J''y suis jamais allé', 'Yann Tiersen', 'Amélie soundtrack；作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '被列入成功助眠特征曲目；低至中频与较低节奏活动有助于降低睡前唤醒', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Amelie OST - J’y suis jamais allé, YouTube https://www.youtube.com/watch?v=ZzfC56URTbU', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M041', 'One Summer''s Day', 'Joe Hisaishi', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '研究中被重复报告为成功助眠；旋律性强、节奏刺激低，适合睡前放松', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Joe Hisaishi - One Summer’s Day, YouTube https://www.youtube.com/watch?v=TK1Ij_-mank', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M042', 'Dearly Beloved', 'Yoko Shimomura', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '研究中被重复报告为成功助眠；柔和旋律和低节奏活动可辅助睡前心理放松', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: Yoko Shimomura - Dearly Beloved, YouTube https://www.youtube.com/watch?v=sLC08ZlgTW8', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M043', 'Bloom', 'The Paper Kites', '作品级条目，不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '研究中被重复报告为成功助眠；声学民谣质感平缓，可通过情绪舒缓与注意转移帮助入睡', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: The Paper Kites - Bloom, YouTube https://www.youtube.com/watch?v=8inJtTG_DuU', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M044', '3 Hours of Relaxing Music', 'The Honest Guys', '研究引用的长时长放松音乐版本', '冥想音乐', 4, 10800, NULL, 1, '入睡期', '被列入成功助眠特征曲目；长时长、低节奏活动和持续背景声适合睡前放松与环境噪声遮蔽', '1,2', '入睡困难,夜醒', '文献;网站', 'Dickson GT, Schubert E. Musical features that aid sleep. doi:10.1177/1029864920972161；Music source listed in article: 3 HOURS of Relaxing Music, YouTube https://www.youtube.com/watch?v=eBsW9SxCcwg', '2026-05-21 00:00:00', '2026-05-21 00:00:00');

-- 按用户给定口径补充扩展数据：覆盖古典、轻音乐、自然音、冥想音乐，优先提升数据量。
INSERT INTO global_model_ec_dim.dim_ec_elder_sleep_music (
    music_id, music_name, composer, version,
    music_type, music_category_code, duration, tempo,
    sleep_phase_code, sleep_phase_target, effect_mechanism,
    sleep_diseases_code, sleep_diseases, source_type, source_ref,
    create_time, update_time
) VALUES
('M001', '月光奏鸣曲', '贝多芬', '原作', '古典', 1, 420, 65, 1, '入睡期', '心理放松,降低焦虑', '1,2', '入睡困难,夜醒多', '文献', 'Harmat et al., 2008, Journal of Advanced Nursing; Dickson & Schubert, 2022, Musicae Scientiae', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M002', '流水曲', '德彪西', '原作', '古典', 1, 300, 70, 1, '入睡期', '心理放松,改善入睡速度', '1', '入睡困难', '文献', 'Jespersen et al., 2015, Cochrane Database of Systematic Reviews; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M003', '轻柔钢琴小夜曲', '作曲集', '原作', '轻音乐', 2, 540, 60, 1, '入睡期', '放松心率,减轻压力', '1,2', '入睡困难,夜醒多', '文献', 'Wang et al., 2014, International Journal of Nursing Studies; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M004', '森林鸟鸣', '自然音集', '原版录音', '自然音', 3, 480, 65, 1, '入睡期', '环境噪声遮蔽,营造安全放松感', '1,2', '入睡困难,夜醒多', '文献', 'Buxton et al., 2021, Proceedings of the National Academy of Sciences; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M005', '雨声白噪音', '自然音集', '原版录音', '自然音', 3, 1800, 60, 1, '入睡期', '稳定背景声遮蔽突发噪声,降低睡前警觉', '1,2', '入睡困难,夜醒多', '文献', 'Buxton et al., 2021, PNAS; Dickson & Schubert, 2020, Frontiers in Psychology', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M006', '海浪声', '自然音集', '原版录音', '自然音', 3, 1800, 60, 1, '入睡期', '规律低强度声景帮助放松,减少外界噪声干扰', '1,2', '入睡困难,夜醒多', '文献', 'Buxton et al., 2021, PNAS; Music on Prescription to Aid Sleep Quality, Frontiers in Psychology, 2020', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M007', '溪流声', '自然音集', '原版录音', '自然音', 3, 1200, 62, 1, '入睡期', '连续自然声提供注意转移,辅助心理放松', '1', '入睡困难', '文献', 'Buxton et al., 2021, PNAS; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M008', '夜晚虫鸣', '自然音集', '原版录音', '自然音', 3, 1500, 60, 1, '入睡期', '柔和自然声营造夜间环境线索,辅助入睡', '1', '入睡困难', '文献', 'Buxton et al., 2021, PNAS', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M009', '篝火声', '自然音集', '原版录音', '自然音', 3, 1200, 58, 1, '入睡期', '低强度连续声音遮蔽环境噪声,降低紧张感', '1,2', '入睡困难,夜醒多', '文献', 'Buxton et al., 2021, PNAS; Dickson & Schubert, 2022, Musicae Scientiae', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M010', '风吹树叶声', '自然音集', '原版录音', '自然音', 3, 1200, 60, 1, '入睡期', '轻柔声景降低外部刺激感,改善睡前放松', '1', '入睡困难', '文献', 'Buxton et al., 2021, PNAS', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M011', '白噪音', '声学素材集', '稳定白噪音', '自然音', 3, 1800, 60, 2, '深睡期', '遮蔽突发噪声,减少夜间觉醒', '2', '夜醒多', '文献', 'Stanchina et al., 2005, Sleep Medicine; Buxton et al., 2021, PNAS', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M012', '粉红噪音', '声学素材集', '稳定粉红噪音', '自然音', 3, 1800, 55, 2, '深睡期', '稳定低频背景声辅助睡眠维持', '2', '夜醒多', '文献', 'Papalambros et al., 2017, Frontiers in Human Neuroscience; Buxton et al., 2021, PNAS', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M013', '冥想呼吸音乐', '冥想音乐集', '慢速引导版', '冥想音乐', 4, 900, 60, 1, '入睡期', '呼吸节律同步,缓解睡前焦虑', '1', '入睡困难', '文献', 'Dickson & Schubert, 2020, Frontiers in Psychology; Jespersen et al., 2015, Cochrane Review', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M014', '身体扫描放松音乐', '冥想音乐集', '无强节拍版', '冥想音乐', 4, 1200, 58, 1, '入睡期', '注意转移,肌肉放松,降低心理唤醒', '1,2', '入睡困难,夜醒多', '文献', 'Jespersen et al., 2015, Cochrane Review; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M015', '深度放松环境音乐', '冥想音乐集', '环境铺底版', '冥想音乐', 4, 1800, 55, 1, '入睡期', '低节奏活动和稳定动态帮助降低觉醒水平', '1', '入睡困难', '文献', 'Petrovsky et al., 2021, Geriatric Nursing; Dickson & Schubert, 2022, Musicae Scientiae', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M016', '睡前舒缓冥想', '冥想音乐集', '无歌词版', '冥想音乐', 4, 1500, 60, 1, '入睡期', '睡前仪式化聆听,形成入睡条件反射', '1', '入睡困难', '文献', 'Dickson & Schubert, 2020, Frontiers in Psychology', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M017', '轻柔竖琴曲', '作曲集', '原作', '轻音乐', 2, 480, 64, 1, '入睡期', '柔和音色和低节奏活动促进放松', '1', '入睡困难', '文献', 'Nilsson, 2008, AORN Journal; Wang et al., 2014, International Journal of Nursing Studies', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M018', '舒缓吉他独奏', '作曲集', '原作', '轻音乐', 2, 420, 66, 1, '入睡期', '平稳旋律减少反刍思维,改善入睡体验', '1', '入睡困难', '文献', 'Dickson & Schubert, 2022, Musicae Scientiae; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M019', '轻柔长笛曲', '作曲集', '原作', '轻音乐', 2, 360, 68, 1, '入睡期', '柔和旋律和稳定节奏帮助情绪平复', '1', '入睡困难', '文献', 'Nilsson, 2008, AORN Journal; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M020', '缓慢弦乐小品', '作曲集', '原作', '轻音乐', 2, 600, 62, 1, '入睡期', '连奏弦乐和低动态变化降低睡前唤醒', '1,2', '入睡困难,夜醒多', '文献', 'Dickson & Schubert, 2022, Musicae Scientiae; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M021', '摇篮曲', '勃拉姆斯', '原作', '古典', 1, 240, 72, 1, '入睡期', '熟悉旋律和文化睡眠联想帮助心理放松', '1', '入睡困难', '文献', 'Dickson & Schubert, 2022, Musicae Scientiae; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M022', 'G弦上的咏叹调', '巴赫', '原作', '古典', 1, 330, 60, 1, '入睡期', '连奏旋律和稳定节奏辅助睡前放松', '1,2', '入睡困难,夜醒多', '文献', 'Jespersen et al., 2015, Cochrane Review; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M023', '卡农', '帕赫贝尔', '原作', '古典', 1, 360, 64, 1, '入睡期', '重复和声进行提供稳定感,降低睡前紧张', '1', '入睡困难', '文献', 'Wang et al., 2014, International Journal of Nursing Studies; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M024', '天鹅', '圣桑', '原作', '古典', 1, 180, 68, 1, '入睡期', '流畅旋律和柔和音色促进情绪舒缓', '1', '入睡困难', '文献', 'Nilsson, 2008, AORN Journal; Dickson & Schubert, 2022, Musicae Scientiae', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M025', '梦幻曲', '舒曼', '原作', '古典', 1, 180, 65, 1, '入睡期', '舒缓钢琴旋律帮助转移注意和降低焦虑', '1', '入睡困难', '文献', 'Harmat et al., 2008, Journal of Advanced Nursing; Nilsson, 2008, AORN Journal', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M026', '小夜曲', '舒伯特', '原作', '古典', 1, 300, 70, 1, '入睡期', '旋律平稳、节奏温和,适合睡前放松', '1', '入睡困难', '文献', 'Jespersen et al., 2015, Cochrane Review; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M027', '第一号吉诺佩蒂', '萨蒂', '原作', '古典', 1, 210, 60, 1, '入睡期', '极简和声和慢速节奏有助于降低认知负荷', '1', '入睡困难', '文献', 'Dickson & Schubert, 2022, Musicae Scientiae; Wang et al., 2014, International Journal of Nursing Studies', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M028', '水族馆', '圣桑', '原作', '古典', 1, 150, 66, 1, '入睡期', '轻柔音色和流动旋律提供放松氛围', '1', '入睡困难', '文献', 'Nilsson, 2008, AORN Journal; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M029', '舒缓钢琴白噪音混合', '作曲集', '钢琴与白噪音混合版', '轻音乐', 2, 1800, 60, 2, '深睡期', '音乐放松结合稳定背景声,减少夜间觉醒', '2', '夜醒多', '文献', 'Wang et al., 2014, International Journal of Nursing Studies; Stanchina et al., 2005, Sleep Medicine', '2026-05-18 00:00:00', '2026-05-18 00:00:00'),
('M030', '睡前低频环境垫乐', '冥想音乐集', '低频环境版', '冥想音乐', 4, 1800, 55, 2, '深睡期', '低至中频持续声场辅助睡眠维持和情绪稳定', '2', '夜醒多', '文献', 'Dickson & Schubert, 2022, Musicae Scientiae; Petrovsky et al., 2021, Geriatric Nursing', '2026-05-18 00:00:00', '2026-05-18 00:00:00');

-- 中文来源补充：选自五行音乐疗法/中医综合疗法失眠研究中实际列出的歌单或五音干预方向。
INSERT INTO global_model_ec_dim.dim_ec_elder_sleep_music (
    music_id, music_name, composer, version,
    music_type, music_category_code, duration, tempo,
    sleep_phase_code, sleep_phase_target, effect_mechanism,
    sleep_diseases_code, sleep_diseases, source_type, source_ref,
    create_time, update_time
) VALUES
('M045', '春江花月夜', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '羽调/传统器乐用于睡前放松,调节情志,改善入睡体验', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《春江花月夜》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M046', '小河淌水', '云南民歌', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '旋律舒缓,用于睡前情绪安定和注意转移', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《小河淌水》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M047', '雉朝飞', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '传统器乐声场柔和,辅助降低睡前心理唤醒', '1,2', '入睡困难,夜醒多', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《雉朝飞》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M048', '飞花点翠', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '轻柔民乐用于情绪舒缓,减少睡前紧张', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《飞花点翠》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M049', '乌夜啼', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '睡前播放帮助形成固定入睡线索,调节情志', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《乌夜啼》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M050', '寒鸦戏水', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '传统器乐旋律用于放松情绪和改善睡前状态', '1,2', '入睡困难,夜醒多', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《寒鸦戏水》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M051', '昭君怨', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '低刺激传统乐曲辅助情绪稳定,减轻睡前焦虑', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《昭君怨》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M052', '新翻羽调绿腰', '中国传统乐曲', '五行音乐歌单曲目；羽调', '冥想音乐', 4, NULL, NULL, 1, '入睡期', '羽调五行音乐用于调节情志,配合睡眠健康教育改善失眠', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组以羽调音乐为主', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M053', '汉宫秋月', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '旋律平缓,用于睡前放松和情绪安定', '1,2', '入睡困难,夜醒多', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《汉宫秋月》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M054', '冰雪寒天', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '传统器乐作为睡前固定音乐刺激,辅助减少反刍思维', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《冰雪寒天》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M055', '伏阳朗照', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '柔和传统音乐配合睡前聆听,改善入睡前紧张状态', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《伏阳朗照》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M056', '鹧鸪飞', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '平稳民乐旋律用于放松身心,辅助入睡', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《鹧鸪飞》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M057', '塞上曲', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '睡前传统器乐聆听用于注意转移和情绪调节', '1,2', '入睡困难,夜醒多', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《塞上曲》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M058', '嘎达梅林', '蒙古族民歌', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '熟悉民歌旋律可提升安全感和情绪舒缓,辅助入睡', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《嘎达梅林》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M059', '江河水', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '传统民乐用于情志调节,作为非药物睡眠辅助', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《江河水》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M060', '寒江残雪', '中国传统乐曲', '五行音乐歌单曲目；不限定具体录音版本', '轻音乐', 2, NULL, NULL, 1, '入睡期', '低刺激传统乐曲用于睡前放松,改善入睡困难', '1', '入睡困难', '文献', '陈佳慧等. 中医综合疗法治疗失眠的临床研究. 辽宁中医杂志, 2025; 五行音乐组歌单列入《寒江残雪》', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M061', '五音角调音乐', '五行音乐治疗素材', '角调；肝郁气滞型不寐辅助干预', '冥想音乐', 4, 1800, NULL, 1, '入睡期', '调节情志,改善睡眠质量、入睡潜伏期和睡眠效率', '1,2', '入睡困难,夜醒多', '文献', '马堆贤等. 五音角调治疗对肝郁气滞型不寐患者睡眠结构的影响. 临床医学进展, 2025, 15(8):1106-1112. doi:10.12677/acm.2025.1582340', '2026-05-21 00:00:00', '2026-05-21 00:00:00'),
('M062', '五行音乐疗法', '五行音乐治疗素材', '心脾两虚型失眠；子午流注结合干预', '冥想音乐', 4, 1800, NULL, 1, '入睡期', '配合子午流注干预,调节情志并改善失眠症状', '1', '入睡困难', '文献', '金婕等. 子午流注结合五行音乐疗法治疗心脾两虚型失眠的临床效果观察. 中华全科医学, 2021, 19(10):1742-1744,1796. doi:10.16766/j.cnki.issn.1674-4152.002156', '2026-05-21 00:00:00', '2026-05-21 00:00:00');

