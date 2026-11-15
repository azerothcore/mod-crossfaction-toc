SET @ENTRY := 210000;
SET @TEXT  := 210000;

DELETE FROM `creature_template` WHERE `entry` = @ENTRY;
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `IconName`, `gossip_menu_id`, `minlevel`, `maxlevel`, `exp`, `faction`, `npcflag`, `rank`, `dmgschool`, `BaseAttackTime`, `RangeAttackTime`, `unit_class`, `unit_flags`, `type`, `type_flags`, `lootid`, `pickpocketloot`, `skinloot`, `AIName`, `MovementType`, `HoverHeight`, `RacialLeader`, `movementId`, `RegenHealth`, `CreatureImmunitiesId`, `flags_extra`, `ScriptName`) VALUES
(@ENTRY, 'Argent Exchange Officer', 'Crusader Gear Exchange', NULL, 0, 80, 80, 2, 35, 129, 0, 0, 2000, 0, 1, 0, 7, 0, 0, 0, 0, '', 0, 1, 0, 0, 1, 0, 2, 'npc_crossfaction_toc_exchange');

-- Blood elf Argent Peacekeeper model from the Argent Tournament Grounds
DELETE FROM `creature_template_model` WHERE `CreatureID` = @ENTRY;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`) VALUES
(@ENTRY, 0, 28929, 1, 1, 0);

-- Trial of the Crusader entrance hall (Argent Tournament Grounds), in the gap of the east row of champions.
-- No fixed guid so the spawn can't collide with another server's custom spawns.
DELETE FROM `creature` WHERE `id` = @ENTRY;
INSERT INTO `creature` (`id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`) VALUES
(@ENTRY, 571, 1, 1, 8528.9, 716.3, 558.61, 3.14, 300);

DELETE FROM `creature_template_locale` WHERE `entry` = @ENTRY;
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(@ENTRY, 'koKR', '은빛십자군 교환 담당관', '십자군 장비 교환', 0),
(@ENTRY, 'frFR', 'Officier d''échange de la Croisade d''argent', 'Échange d''équipement de croisé', 0),
(@ENTRY, 'deDE', 'Tauschoffizier des Argentumkreuzzugs', 'Tausch von Kreuzfahrerausrüstung', 0),
(@ENTRY, 'zhCN', '银色北伐军兑换官', '十字军装备兑换', 0),
(@ENTRY, 'zhTW', '銀白十字軍兌換官', '十字軍裝備兌換', 0),
(@ENTRY, 'esES', 'Oficial de intercambio de la Cruzada Argenta', 'Intercambio de equipo de cruzado', 0),
(@ENTRY, 'esMX', 'Oficial de intercambio de la Cruzada Argenta', 'Intercambio de equipo de cruzado', 0),
(@ENTRY, 'ruRU', 'Офицер обмена Серебряного Авангарда', 'Обмен снаряжения крестоносцев', 0);

-- Gossip body text. The client requests it by npc_text ID, so it cannot come from module_string.
DELETE FROM `npc_text` WHERE `ID` = @TEXT;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `BroadcastTextID0`, `lang0`, `Probability0`, `VerifiedBuild`) VALUES
(@TEXT,
'Bal''a dash, malanore. Beneath the Crusade''s banner, Horde and Alliance fight as one... yet the Coliseum''s armorers still forge every reward for one side or the other.$B$BIf the Trial granted you gear or recipes meant for the other faction, bring them to me and I shall trade them for their counterparts. I cannot accept anything that bears an enchantment or gem, however.$B$BBe warned: the exchange is final. If the original could still be traded to those who shared in the loot, so can the new item, but only for as long as the original could have been.',
'Bal''a dash, malanore. Beneath the Crusade''s banner, Horde and Alliance fight as one... yet the Coliseum''s armorers still forge every reward for one side or the other.$B$BIf the Trial granted you gear or recipes meant for the other faction, bring them to me and I shall trade them for their counterparts. I cannot accept anything that bears an enchantment or gem, however.$B$BBe warned: the exchange is final. If the original could still be traded to those who shared in the loot, so can the new item, but only for as long as the original could have been.',
0, 0, 1, 0);

DELETE FROM `npc_text_locale` WHERE `ID` = @TEXT;
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`, `Text0_1`) VALUES
(@TEXT, 'koKR',
'발라 다쉬, 말라노레. 십자군의 깃발 아래 호드와 얼라이언스는 하나가 되어 싸우지만... 원형경기장의 무구 제작자들은 여전히 모든 보상을 한쪽 진영만을 위해 만들고 있지요.$B$B시험에서 다른 진영을 위한 장비나 제조법을 얻었다면 제게 가져오십시오. 그에 맞는 것으로 바꿔 드리겠습니다. 단, 마법부여나 보석이 있는 물건은 받을 수 없습니다.$B$B명심하십시오. 교환은 되돌릴 수 없습니다. 원래 아이템을 아직 전리품을 함께 나눈 이들에게 거래할 수 있다면 새 아이템도 거래할 수 있지만, 원래 아이템을 거래할 수 있었던 시간 동안만 가능합니다.',
'발라 다쉬, 말라노레. 십자군의 깃발 아래 호드와 얼라이언스는 하나가 되어 싸우지만... 원형경기장의 무구 제작자들은 여전히 모든 보상을 한쪽 진영만을 위해 만들고 있지요.$B$B시험에서 다른 진영을 위한 장비나 제조법을 얻었다면 제게 가져오십시오. 그에 맞는 것으로 바꿔 드리겠습니다. 단, 마법부여나 보석이 있는 물건은 받을 수 없습니다.$B$B명심하십시오. 교환은 되돌릴 수 없습니다. 원래 아이템을 아직 전리품을 함께 나눈 이들에게 거래할 수 있다면 새 아이템도 거래할 수 있지만, 원래 아이템을 거래할 수 있었던 시간 동안만 가능합니다.'),
(@TEXT, 'frFR',
'Bal''a dash, malanore. Sous la bannière de la Croisade, la Horde et l''Alliance combattent comme un seul homme... et pourtant les armuriers du Colisée forgent chaque récompense pour l''un ou l''autre camp.$B$BSi l''épreuve vous a octroyé de l''équipement ou des recettes destinés à l''autre faction, apportez-les-moi et je les échangerai contre leurs équivalents. Je ne peux toutefois rien accepter qui porte un enchantement ou une gemme.$B$BPrenez garde : l''échange est définitif. Si l''original pouvait encore être échangé avec ceux qui ont partagé le butin, le nouvel objet le pourra aussi, mais seulement tant que l''original aurait pu l''être.',
'Bal''a dash, malanore. Sous la bannière de la Croisade, la Horde et l''Alliance combattent comme un seul homme... et pourtant les armuriers du Colisée forgent chaque récompense pour l''un ou l''autre camp.$B$BSi l''épreuve vous a octroyé de l''équipement ou des recettes destinés à l''autre faction, apportez-les-moi et je les échangerai contre leurs équivalents. Je ne peux toutefois rien accepter qui porte un enchantement ou une gemme.$B$BPrenez garde : l''échange est définitif. Si l''original pouvait encore être échangé avec ceux qui ont partagé le butin, le nouvel objet le pourra aussi, mais seulement tant que l''original aurait pu l''être.'),
(@TEXT, 'deDE',
'Bal''a dash, malanore. Unter dem Banner des Kreuzzugs kämpfen Horde und Allianz Seite an Seite... und doch schmieden die Rüstmeister des Kolosseums jede Belohnung für die eine oder die andere Seite.$B$BHat Euch die Prüfung Ausrüstung oder Rezepte beschert, die für die andere Fraktion bestimmt sind, so bringt sie mir, und ich tausche sie gegen ihr Gegenstück. Was jedoch eine Verzauberung oder einen Edelstein trägt, kann ich nicht annehmen.$B$BSeid gewarnt: Der Tausch ist endgültig. Konntet Ihr den ursprünglichen Gegenstand noch mit jenen handeln, die sich die Beute geteilt haben, so gilt das auch für den neuen, doch nur so lange, wie es mit dem ursprünglichen möglich gewesen wäre.',
'Bal''a dash, malanore. Unter dem Banner des Kreuzzugs kämpfen Horde und Allianz Seite an Seite... und doch schmieden die Rüstmeister des Kolosseums jede Belohnung für die eine oder die andere Seite.$B$BHat Euch die Prüfung Ausrüstung oder Rezepte beschert, die für die andere Fraktion bestimmt sind, so bringt sie mir, und ich tausche sie gegen ihr Gegenstück. Was jedoch eine Verzauberung oder einen Edelstein trägt, kann ich nicht annehmen.$B$BSeid gewarnt: Der Tausch ist endgültig. Konntet Ihr den ursprünglichen Gegenstand noch mit jenen handeln, die sich die Beute geteilt haben, so gilt das auch für den neuen, doch nur so lange, wie es mit dem ursprünglichen möglich gewesen wäre.'),
(@TEXT, 'zhCN',
'Bal''a dash, malanore。在北伐军的旗帜下，部落与联盟并肩作战……然而竞技场的军械师们依然只为其中一方打造每一件奖励。$B$B如果试炼给了你属于另一阵营的装备或配方，就交给我吧，我会把它们换成对应的物品。不过，带有附魔或宝石的物品我无法接受。$B$B注意：兑换无法撤销。如果原物品仍可交易给与你一同分享战利品的人，新物品也可以，但仅限于原物品剩余的交易时限内。',
'Bal''a dash, malanore。在北伐军的旗帜下，部落与联盟并肩作战……然而竞技场的军械师们依然只为其中一方打造每一件奖励。$B$B如果试炼给了你属于另一阵营的装备或配方，就交给我吧，我会把它们换成对应的物品。不过，带有附魔或宝石的物品我无法接受。$B$B注意：兑换无法撤销。如果原物品仍可交易给与你一同分享战利品的人，新物品也可以，但仅限于原物品剩余的交易时限内。'),
(@TEXT, 'zhTW',
'Bal''a dash, malanore。在十字軍的旗幟下，部落與聯盟並肩作戰……然而競技場的軍械師們依然只為其中一方打造每一件獎勵。$B$B如果試煉給了你屬於另一陣營的裝備或配方，就交給我吧，我會把它們換成對應的物品。不過，帶有附魔或寶石的物品我無法接受。$B$B注意：兌換無法撤銷。如果原物品仍可交易給與你一同分享戰利品的人，新物品也可以，但僅限於原物品剩餘的交易時限內。',
'Bal''a dash, malanore。在十字軍的旗幟下，部落與聯盟並肩作戰……然而競技場的軍械師們依然只為其中一方打造每一件獎勵。$B$B如果試煉給了你屬於另一陣營的裝備或配方，就交給我吧，我會把它們換成對應的物品。不過，帶有附魔或寶石的物品我無法接受。$B$B注意：兌換無法撤銷。如果原物品仍可交易給與你一同分享戰利品的人，新物品也可以，但僅限於原物品剩餘的交易時限內。'),
(@TEXT, 'esES',
'Bal''a dash, malanore. Bajo el estandarte de la Cruzada, la Horda y la Alianza luchan codo con codo... y aun así los armeros del Coliseo forjan cada recompensa para un bando u otro.$B$BSi la prueba te ha otorgado equipo o recetas destinados a la otra facción, tráemelos y los cambiaré por sus equivalentes. Eso sí, no puedo aceptar nada que lleve un encantamiento o una gema.$B$BTen en cuenta que el intercambio es definitivo: si el original aún podía comerciarse con quienes compartieron el botín, el nuevo objeto también podrá, pero solo durante el tiempo que le quedaba al original.',
'Bal''a dash, malanore. Bajo el estandarte de la Cruzada, la Horda y la Alianza luchan codo con codo... y aun así los armeros del Coliseo forjan cada recompensa para un bando u otro.$B$BSi la prueba te ha otorgado equipo o recetas destinados a la otra facción, tráemelos y los cambiaré por sus equivalentes. Eso sí, no puedo aceptar nada que lleve un encantamiento o una gema.$B$BTen en cuenta que el intercambio es definitivo: si el original aún podía comerciarse con quienes compartieron el botín, el nuevo objeto también podrá, pero solo durante el tiempo que le quedaba al original.'),
(@TEXT, 'esMX',
'Bal''a dash, malanore. Bajo el estandarte de la Cruzada, la Horda y la Alianza luchan codo con codo... y aun así los armeros del Coliseo forjan cada recompensa para un bando u otro.$B$BSi la prueba te otorgó equipo o recetas destinados a la otra facción, tráemelos y los cambiaré por sus equivalentes. Eso sí, no puedo aceptar nada que lleve un encantamiento o una gema.$B$BTen en cuenta que el intercambio es definitivo: si el original aún podía comerciarse con quienes compartieron el botín, el nuevo objeto también podrá, pero solo durante el tiempo que le quedaba al original.',
'Bal''a dash, malanore. Bajo el estandarte de la Cruzada, la Horda y la Alianza luchan codo con codo... y aun así los armeros del Coliseo forjan cada recompensa para un bando u otro.$B$BSi la prueba te otorgó equipo o recetas destinados a la otra facción, tráemelos y los cambiaré por sus equivalentes. Eso sí, no puedo aceptar nada que lleve un encantamiento o una gema.$B$BTen en cuenta que el intercambio es definitivo: si el original aún podía comerciarse con quienes compartieron el botín, el nuevo objeto también podrá, pero solo durante el tiempo que le quedaba al original.'),
(@TEXT, 'ruRU',
'Бал''а даш, маланор. Под знаменем Авангарда Орда и Альянс сражаются плечом к плечу... и всё же оружейники Колизея куют каждую награду лишь для одной из сторон.$B$BЕсли испытание наградило вас снаряжением или рецептами, предназначенными для другой фракции, принесите их мне, и я обменяю их на равноценные. Однако ничего с чарами или самоцветами я принять не могу.$B$BУчтите: обмен окончателен. Если исходный предмет ещё можно было передать тем, кто делил с вами добычу, то и новый можно будет передать, но лишь пока это можно было сделать с исходным.',
'Бал''а даш, маланор. Под знаменем Авангарда Орда и Альянс сражаются плечом к плечу... и всё же оружейники Колизея куют каждую награду лишь для одной из сторон.$B$BЕсли испытание наградило вас снаряжением или рецептами, предназначенными для другой фракции, принесите их мне, и я обменяю их на равноценные. Однако ничего с чарами или самоцветами я принять не могу.$B$BУчтите: обмен окончателен. Если исходный предмет ещё можно было передать тем, кто делил с вами добычу, то и новый можно будет передать, но лишь пока это можно было сделать с исходным.');
