DELETE FROM `module_string` WHERE `module` = 'mod-crossfaction-toc';
INSERT INTO `module_string` (`module`, `id`, `string`) VALUES
('mod-crossfaction-toc', 1, 'Show me the gear I can exchange.'),
('mod-crossfaction-toc', 2, 'You carry no items of the other faction that can be exchanged. Items with an enchantment or gem do not qualify.'),
('mod-crossfaction-toc', 3, 'That item can no longer be exchanged.');

DELETE FROM `module_string_locale` WHERE `module` = 'mod-crossfaction-toc';
INSERT INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('mod-crossfaction-toc', 1, 'koKR', '교환할 수 있는 장비를 보여 주십시오.'),
('mod-crossfaction-toc', 1, 'frFR', 'Montrez-moi l''équipement que je peux échanger.'),
('mod-crossfaction-toc', 1, 'deDE', 'Zeigt mir, welche Ausrüstung ich eintauschen kann.'),
('mod-crossfaction-toc', 1, 'zhCN', '让我看看我可以兑换的装备。'),
('mod-crossfaction-toc', 1, 'zhTW', '讓我看看我可以兌換的裝備。'),
('mod-crossfaction-toc', 1, 'esES', 'Muéstrame el equipo que puedo intercambiar.'),
('mod-crossfaction-toc', 1, 'esMX', 'Muéstrame el equipo que puedo intercambiar.'),
('mod-crossfaction-toc', 1, 'ruRU', 'Покажите снаряжение, которое я могу обменять.'),

('mod-crossfaction-toc', 2, 'koKR', '교환할 수 있는 다른 진영의 아이템을 가지고 있지 않습니다. 마법부여나 보석이 있는 아이템은 교환할 수 없습니다.'),
('mod-crossfaction-toc', 2, 'frFR', 'Vous ne portez aucun objet de l''autre faction pouvant être échangé. Les objets portant un enchantement ou une gemme ne sont pas acceptés.'),
('mod-crossfaction-toc', 2, 'deDE', 'Ihr tragt keine Gegenstände der anderen Fraktion bei Euch, die eingetauscht werden können. Gegenstände mit einer Verzauberung oder einem Edelstein sind ausgeschlossen.'),
('mod-crossfaction-toc', 2, 'zhCN', '你没有可以兑换的另一阵营物品。带有附魔或宝石的物品不符合条件。'),
('mod-crossfaction-toc', 2, 'zhTW', '你沒有可以兌換的另一陣營物品。帶有附魔或寶石的物品不符合條件。'),
('mod-crossfaction-toc', 2, 'esES', 'No llevas objetos de la otra facción que se puedan intercambiar. Los objetos con un encantamiento o una gema no valen.'),
('mod-crossfaction-toc', 2, 'esMX', 'No llevas objetos de la otra facción que se puedan intercambiar. Los objetos con un encantamiento o una gema no valen.'),
('mod-crossfaction-toc', 2, 'ruRU', 'У вас нет предметов другой фракции, которые можно обменять. Предметы с чарами или самоцветами не подходят.'),

('mod-crossfaction-toc', 3, 'koKR', '이 아이템은 더 이상 교환할 수 없습니다.'),
('mod-crossfaction-toc', 3, 'frFR', 'Cet objet ne peut plus être échangé.'),
('mod-crossfaction-toc', 3, 'deDE', 'Dieser Gegenstand kann nicht mehr eingetauscht werden.'),
('mod-crossfaction-toc', 3, 'zhCN', '该物品已无法兑换。'),
('mod-crossfaction-toc', 3, 'zhTW', '該物品已無法兌換。'),
('mod-crossfaction-toc', 3, 'esES', 'Ese objeto ya no se puede intercambiar.'),
('mod-crossfaction-toc', 3, 'esMX', 'Ese objeto ya no se puede intercambiar.'),
('mod-crossfaction-toc', 3, 'ruRU', 'Этот предмет больше нельзя обменять.');
