local ENV = (type(getgenv) == "function" and getgenv()) or _G
ENV.Halloween = {

	-- ========== SETTING ==========
	Setting = {
		["Language"] = "Tiếng Việt", -- Options: "Tiếng Việt" | "English"
		["Auto Translate"] = true,
		["Auto Load Script"] = false, -- tự chạy lại script sau khi đổi server / teleport
		["Script URL"] = "", -- link raw của script (loadstring); để trống nếu dùng file
		["Script File"] = "Halowinscript_beta.lua", -- tên file trong thư mục workspace của executor
		["Auto rejoin Disconnect"] = false,
		["Auto Reset Character"] = false,
		["Boost Fps"] = false, -- đồ họa nhẹ hơn: vật liệu đơn giản, bỏ decal/texture
		["Fix Lag"] = false, -- bỏ hiệu ứng (particle, trail, beam), tắt bóng đổ, giảm chất lượng đồ họa
		["White Screen"] = false,
		["Black Screen"] = false,
		["Clear Map"] = false, -- ẩn đá / tảng đá trên map (chỉ ẩn hình, va chạm giữ nguyên)
		["Remove Notifications"] = false,
		["Item Notifications"] = true, -- thông báo khi nhận vật phẩm mới
		["Event Notifications"] = true, -- thông báo khi có đảo / boss / sự kiện xuất hiện
		["Event Fly To Island"] = false, -- bật + đang hop server tìm đảo (Auto Find ...) = mới có thông báo đảo / Leviathan và tự bay ra chỗ đó
		["Noti Profile"] = false,
		["Full Bright"] = false,
		["No Fog"] = false, -- xoá sương mù (Fog + Atmosphere) để nhìn xa
		["Interface Theme"] = "Halloween",
		["Menu Keybind"] = "LeftControl",
	},

	-- ========== CUSTOMIZE (vị trí menu / logo) ==========
	Customize = {
		["Menu Position"] = "Center", -- Center | Top Left | Top | Top Right | Bottom Left | Bottom | Bottom Right
		["Menu Offset X"] = 0,
		["Menu Offset Y"] = 0,
		["Menu Scale"] = 100, -- % (50 - 130)
		["Logo Position"] = "Left", -- Left | Right | Top | Bottom
		["Logo Size"] = 44,
		["Logo Draggable"] = true,
		["Logo Spin"] = true,
		["Logo Glow"] = true,
	},

	-- ========== FARM ==========
	Farm = {
		["Auto Farm Level"] = false, -- cày cấp độ: tự nhận nhiệm vụ theo cấp (hoặc theo quái đã chọn ở "Select Monster")
		["Auto Quest"] = true, -- tự nhận nhiệm vụ (công tắc nhận nhiệm vụ duy nhất của Farm)
		["Accept Quest Once"] = true, -- nhận nhiệm vụ 1 lần, vừa farm quái vừa giữ nhiệm vụ đó; hoàn thành xong mới nhận nhiệm vụ khác
		["Reaccept Quest After Done"] = false, -- tắt (mặc định) = nhận nhiệm vụ 1 lần rồi cứ ở lại đánh quái, KHÔNG bay về NPC mỗi khi xong 8 con; bật = xong nhiệm vụ thì bay về NPC nhận lại
		["Select Monster"] = "Auto (by level)", -- Auto = theo cấp; hoặc chọn 1 loại quái của sea đang đứng
		["Select Method Farm"] = "Level Farm", -- chọn 1 kiểu: Level Farm | Farm Bones | Farm Katakuri | Farm Tyrant of the Skies | Farm Dough King | Farm Boss (boss đã chọn) | Aura Farm
		["Start Farm"] = false, -- bật để chạy đúng kiểu đã chọn (mỗi lúc chỉ chạy 1 kiểu)
		["Auto Accept Quest Level"] = true, -- tự nhận nhiệm vụ theo cấp (Level / Mastery; công tắc chính, các công tắc nhiệm vụ khác cần nó bật)
		["Ignore Summon and Attack Katakuri"] = false, -- bật = không cày quái Cake để gọi Katakuri, chỉ đánh khi Cake Prince đã xuất hiện
		["Ignore Summon and Attack Tyrant of the sky"] = false,
		["Tyrant Force Break Vases"] = false, -- BẢN 22: bật = đập bình dù script chưa đọc được trạng thái 4 mắt tượng -- bật = chỉ đánh Tyrant khi đã xuất hiện, không cày quái chờ
		["Bring Mob"] = true,
		["Bring Mob Count"] = 12, -- BẢN 34: gom nhiều quái hơn (trước là 6)
		["Pull To Open Spot"] = true, -- BẢN 34: kéo quái ra điểm đứng trống (ít vật cản, xa quái loại khác) thay vì đứng ngay chỗ con quái đầu tiên
		["Rotate Quest NPCs"] = true, -- BẢN 33: Bones / Katakuri / Tyrant: xong nhiệm vụ thì sang NPC nhiệm vụ kế tiếp thay vì nhận lại 1 NPC
		["Kill Gathered Before Quest"] = true, -- BẢN 31: đánh hết quái đã gom rồi mới đổi sang nhận nhiệm vụ / đánh boss
		["Pull Only Free Mobs"] = true, -- BẢN 31: chỉ kéo quái chưa bị server kéo ngược về nơi spawn (bỏ qua quái đang bị kéo về)
		["Farm Multi Spots"] = true, -- Farm Bones / Katakuri / Tyrant: đã nhận nhiệm vụ là farm luôn, hết quái ở bãi này thì sang bãi khác; tắt = hết quái thì đứng yên 1 chỗ
		["Farm At One Spot"] = true, -- đứng yên 1 điểm, gom quái về điểm đó rồi đánh (cần bật Bring Mob); tắt = đuổi theo từng con
		["Auto Collect Berry"] = false,
		["Auto Farm Ken"] = false,
		["Hop Server When No Mob"] = false,
		["Farm Level Quest Fly"] = true,
		-- Tab riêng trong tab Farm: Nguyên liệu + Thông thạo (mỗi cái có công tắc bật riêng; "Start Farm" ở tab chính được ưu tiên trước)
		["Select Material"] = "Magma Ore", -- danh sách nguyên liệu theo sea đang đứng
		["Start Farm Material"] = false,
		["Select Mastery Weapon"] = "Blox Fruit", -- Blox Fruit (trái) | Gun (súng)
		["Mastery Health %"] = 40, -- máu người chơi thấp hơn mức này thì bay lên cao hồi máu
		["Start Farm Mastery"] = false,
		["Mastery Farm Spot"] = "Level", -- nơi farm thông thạo: Level (theo cấp) | Katakuri | Bones | Tyrant of the Skies
		["Auto Farm 600 Mastery Melee"] = false, -- farm quái bằng Võ đang có cho tới khi thông thạo đạt 600
		["Auto Farm 600 Mastery Sword"] = false, -- farm quái bằng Kiếm trong kho cho tới khi thông thạo đạt 600
	},

	-- Các loại vũ khí được chọn để đánh (chọn nhiều loại thì xoay vòng) — hiện ở đầu tab Setting Farm
	WeaponSet = { ["Melee"] = true, ["Sword"] = false, ["Gun"] = false, ["Blox Fruit"] = false },

	-- ========== SETTING FARM ==========
	["Setting Farm"] = {
		["Select Weapon"] = "Melee", -- Melee | Blox Fruit | Sword | Gun (bấm để đổi)
		["Auto Equip Selected Weapon"] = true, -- tự cầm loại vũ khí đã chọn
		["Keep Weapon Equipped"] = true, -- BẢN 29: đánh hết quái vẫn cầm vũ khí (không cất) khi farm còn chạy
		["M1 No Click"] = true, -- đánh thường (M1) bằng remote + tool:Activate(), KHÔNG click chuột ảo lên màn hình
		["M1 Click"] = false, -- bật = M1 bằng click chuột ảo thật (VirtualInputManager) ở giữa màn hình; tắt = dùng M1 No Click
		["Auto Click"] = true, -- tự động click đánh liên tục khi đang cầm vũ khí (Võ / Kiếm / Súng / Trái), chỉ dùng tool:Activate()
		["M1 Continuous"] = true, -- M1 đánh liên tục: cứ có quái trong tầm 80 stud (hoặc đang bám quái) là đánh MỖI KHUNG HÌNH, không bị nghỉ theo nhịp
		["Rotate Weapons"] = false, -- xoay vòng các loại vũ khí trong "Rotate List" (không phụ thuộc ô chọn 1 loại trong menu)
		["Rotate List"] = { "Blox Fruit", "Melee", "Sword", "Gun" },
		["Rotate Interval"] = 1.5, -- giây giữ mỗi loại trước khi đổi
		["Attack Enemies"] = false, -- bật = tự đánh mọi quái trong tầm "Distance Farm Aura" quanh chỗ đang đứng (kiểu aura), không cần chạy farm
		["Attack without animation"] = true, -- tắt hoạt ảnh khi đánh (nhân vật đứng yên, không múa)
		["Use Skills + M1"] = true, -- trái đánh bằng kỹ năng (phím), không cần chạm màn hình
		["Use skill fast dont hold"] = false,
		["Auto Dodge Skill Mobs"] = true, -- né đòn quái và boss: thấy ra đòn / mất máu đột ngột thì lách sang bên rồi quay lại điểm đánh
		["Dodge No CD"] = false, -- bật = né gần như liên tục (rủi ro)
		["Dodge Cooldown"] = 1.2, -- giây nghỉ giữa 2 lần né
		["Dodge Range"] = 60, -- quái / boss trong tầm này mới được theo dõi
		["Dodge Distance"] = 25, -- khoảng lách ra (stud)
		["Fast Attack"] = true, -- đánh nhanh
		["Fast Attack Delay"] = 0.03, -- giây giữa 2 nhịp đánh (nhỏ = nhanh, tối thiểu 0.01); chỉ dùng khi "Attack Speed" = Custom
		["Attack Speed"] = "Max", -- bấm để đổi: Custom (theo ô Fast Attack Delay) | Slow 0.15s | Normal 0.08s | Fast 0.03s | Max (mỗi khung hình, 3 lần/nhịp) | Turbo (mỗi khung hình, 5 lần/nhịp)
		["Skill Delay"] = 0, -- giây nghỉ giữa 2 kỹ năng khi bật "Use Skills + M1" (0 = tự động theo Fast Attack)
		["Kill Aura With DragonStorm"] = false,
		["Fast Kill Aura Dragon Storm (RISK)"] = false,
		["Kill Aura Only Raid And Volcano"] = false,
		["Distance Farm Aura"] = 300,
		["Time Delay Kill"] = 5,
		["Health %"] = 40,
		["Attack By DragonStorm"] = false,
		["Attack By Soul Guitar"] = false,
		["Attack M1 Fruits"] = true,
		["Double Attack"] = true,
		["Distance X"] = 0, -- lệch ngang so với quái khi đánh (stud); 0 = ngay trên đầu quái
		["Distance Y"] = 15,
		["Distance Z"] = 0,
		["Kill At"] = 25,
		["Auto Farm Portal Sea 3"] = true, -- Sử dụng cổng: Sea 3 quãng đường xa thì dùng cổng dịch chuyển / Home Teleport thay vì bay
	},

	-- ========== PVP ==========
	PvP = {
		["Auto Aimbot"] = false,
		["Auto Aimbot Gun"] = false,
		["Aim Soru Body"] = false,
		["Use Skill when Kill Player"] = false,
		["Just Use Skill when Player Active Ken"] = false,
		["Kill players When complete Trial"] = false,
		["% Health Player"] = 40,
		["Aimbot Skill"] = false,
		["Allow Attack Players"] = true,
		["Auto Kill Player V4"] = false,
		["Auto Turn On PvP"] = false,
	},

	-- ========== MELEE STYLE ==========
	Melee = {
		["Auto Death Step"] = false,
		["Auto Dragon Talon"] = false,
		["Auto Electric Claw"] = false,
		["Auto Godhuman"] = false,
		["Auto Superhuman"] = false,
		["Auto Sharkman Karate"] = false,
	},

	-- ========== ESCAPE ==========
	Escape = {
		["Escape Dungeon Skills"] = true,
		["Escape Rough Sea"] = true,
		["Escape Sea Beast"] = true,
		["Escape Terror Shark"] = false,
		["Escape Tyrant Skills"] = true,
	},

	-- ========== SKILLS ==========
	Skills = {
		["Select Skills Blox Fruit"] = {
			["X"] = true,
			["C"] = true,
			["Z"] = true,
			["V"] = false,
			["F"] = true
		},
		["Select Skills Melee"] = {
			["X"] = true,
			["C"] = true,
			["Z"] = true
		},
		["Select Skills Sword"] = {
			["Z"] = true,
			["X"] = true
		},
		["Select Skills Gun"] = {
			["Z"] = true,
			["X"] = true
		},
		["Hold Z"] = 0,
		["Hold X"] = 0,
		["Hold C"] = 0,
		["Hold V"] = 0,
		["Holding Skill"] = false,
	},

	-- ========== STATS ==========
	Stats = {
		["Auto Stats"] = true,
		["Stat Melee"] = false, ["Stat Defense"] = true, ["Stat Sword"] = false, ["Stat Gun"] = false, ["Stat Fruit"] = false,
		["Select Stats"] = {
			["Defense"] = true
		},
	},

	-- ========== PLAYER ==========
	Player = {
		["Change WalkSpeed"] = false,
		["Input WalkSpeed"] = 200,
		["Change JumpPower"] = false,
		["Input JumpPower"] = 200,
		["Walk On Water "] = true,
		["Noclip"] = false,
		["Fly"] = false,
		["Inf Geppo"] = false,
		["Inf Soru"] = false,
	},

	-- ========== TELEPORT / MOVEMENT ==========
	Movement = {
		["Use Portal"] = true,
		["Use Home Point"] = true, -- dùng nút về nhà (Home Point) mặc định của game để rút ngắn quãng bay
		["Reset Character"] = true, -- reset nhân vật để hồi sinh ở khu vực gần mục tiêu nhất (điểm nhà đã đặt)
		["Cancel Fly Button"] = false, -- (đã xoá nút Hủy bay)
		["Use Method Teleport"] = false,
		["Teleport Player"] = false,
		["Teleport Y"] = false,
		["Distance Teleport Y"] = 800,
		["Teleport Frozen Dimension"] = false,
		["Tween Safe if have Items"] = true,
		["FastTween (risk)"] = false,
		["FastTween Speed"] = 200,
		["Protect Height"] = 200,
		["Protect Boat"] = false,
		["Allow Fast Teleport"] = true,
		["Auto Tween Speed"] = true,
		["Home Teleport Auto Set Spawn"] = true, -- tự đặt điểm hồi sinh (SetSpawnPoint) tại chỗ đang farm để Home Teleport có đích
	},

	-- ========== QUEST ==========
	Quest = {
		["Auto Accept Boss Quest"] = false, -- đang đánh boss thì tự nhận nhiệm vụ theo cấp (không cần "Auto Accept Quest Level")
		["Auto Quest Dragon Hunter"] = false,
		["Auto Quest Dojo Trainer"] = false,
		["Auto Secret Quest"] = false,
		["Auto Secret Quest Boss"] = false,
		["Auto Secret Quest Side"] = false,
		["Auto Attack Secret Boss"] = false,
		["Auto Sharkman Master"] = false,
		["Auto Eat Fruit To Do Quest"] = false,
		["Auto Bartilo Quest"] = false,
		["Auto Citizen Quest"] = false,
		["Auto Dressrosa Quest"] = false,
		["Auto Zou Quest"] = false,
		["Eat Fruit Name"] = "", -- dùng với "Auto Eat Fruit To Do Quest": chỉ ăn trái có tên chứa chữ này (để trống = không ăn)
	},

	-- ========== BOSS ==========
	Boss = {
		["Kill Boss"] = false,
		["Kill All Boss"] = false,
		["Auto Elite Hunter"] = false,
		["Summon Dough King"] = false,
		["Attack Dough King"] = false,
		["Summon Darkbeard"] = false,
		["Attack Darkbeard"] = false,
		["Summon Soul Reaper"] = false,
		["Attack Soul Reaper"] = false,
		["Auto Summon Rip Indra"] = false,
		["Attack Rip Indra"] = false,
		["Auto Summon Soul Ember"] = false,
		["Max Missing Tyrant Eyes"] = 0,
		["Auto Awakened Bosses"] = false,
		["Awakened Boss Hop"] = false,
		["Awakened Boss Mode"] = "Farm Repeatedly",
		["Auto Farm Law Boss"] = false, -- Sea 2: mua Microchip + khởi động rồi đánh Order (Law)
		["Farm Elite Indra"] = false, -- đánh Rip Indra khi đã xuất hiện (cần "Auto Summon Rip Indra" nếu muốn tự gọi)
		["Select Boss"] = "Off", -- 1 ô duy nhất: chọn boss = tự đánh + tự triệu hồi boss đó; "Off" = không đánh boss
		["Kill Selected Boss"] = false, -- đánh boss đã chọn khi nó xuất hiện
		["Summon Selected Boss"] = false, -- tự triệu hồi boss đã chọn (chỉ gọi được: Dough King, Darkbeard, Soul Reaper, Rip Indra, Order)
		["Summon Law"] = false, -- Sea 2: gọi Order (Law) bằng Microchip
		["Attack Law"] = false,
	},

	-- ========== FRUIT ==========
	Fruit = {
		["Teleport To Fruit"] = false,
		["Teleport To Fruit Natural Only"] = false,
		["Teleport To Fruit [ Hop Server ]"] = false,
		["Instant Collect Fruit (RISK)"] = false,
		["Auto Store Fruit"] = false,
		["Drop Fruit When Inv Full"] = false,
		["Auto Awake Fruit"] = false,
		["Random Devil Fruit"] = false,
		["Buy Blox Fruit Sniper Shop"] = false,
		["Get Fruit In Inventory Low Beli"] = false,
		["Auto Find Fruit"] = false,
		["Auto Unstore Fruit"] = false,
		["Fruit Shop"] = false, -- tự mua ở Fruit Shop (người bán thường) trái đã chọn ở "Select Fruit Buy"
		["Fruit Dealer"] = false, -- tự mua ở Fruit Dealer (Mirage) trái đã chọn
		["Select Fruit Buy"] = "Any",
		["Fruit Price"] = "",
		["Fruit Max Distance"] = 0, -- 0 = nhặt trái ở mọi khoảng cách; đặt số (stud) để bỏ qua trái quá xa
	},

	-- ========== SWORD ==========
	Sword = {
		["Auto Saber"] = false,
		["Auto Yama"] = false,
		["Auto Tushita"] = false,
		["Auto CDK"] = false,
		["Auto TTK"] = false,
		["Auto Soul Guitar"] = false,
		["Auto Dark Blade V3"] = false,
		["Auto Yoru Mini"] = false,
		["Auto Yoru Mini (Hop Server)"] = false,
		["Auto Buy Legendary Sword"] = false,
		["Auto Dark Blade V2"] = false,
		["Auto Midnight Blade"] = false,
		["Auto Rengoku"] = false,
		["Auto SGT"] = false,
	},

	-- ========== INVENTORY ==========
	Inventory = {
		["Auto Upgrade Sword Inventory"] = false,
		["Auto Upgrade Gun Inventory"] = false,
	},

	-- ========== HAKI ==========
	Haki = {
		["Auto Turn On Buso"] = true, -- tự bật Haki Vũ trang (Buso) khi vào game / hồi sinh
		["Auto Use Buso"] = false, -- BẢN 35: công tắc riêng, cùng logic Buso (bật sau hồi sinh, kiểm tra HasBuso, có thời gian chờ)
		["Auto Get Rainbow Haki"] = false,
		["Auto Touch Pad Haki"] = false,
		["Auto Buy Haki Color"] = false,
		["Start Craft Haki Skin"] = false,
		["Craft All Haki Skins"] = false,
	},

	-- ========== OBSERVATION ==========
	Observation = {
		["Auto Turn On Observation"] = true, -- tự bật Haki Quan sát (Ken) khi vào game / hồi sinh
		["Auto Use Ken"] = false, -- BẢN 35: công tắc riêng, cùng logic Observation (bật sau hồi sinh, kiểm tra trạng thái, có thời gian chờ)
		["Auto UP Observation V2"] = false,
		["Farm Observation [ Hop Server ]"] = false,
		["Farm Observation Hop Delay"] = 3,
	},

	-- ========== RACE ==========
	Race = {
		["Auto Turn On V3"] = true,
		["Auto Turn On V3 Near Door"] = false,
		["Auto Turn On V4"] = true,
		["Select Gear V4"] = "Omega",
		["Auto Choose Gears"] = false,
		["Auto Buy Gear"] = false,
		["Auto Upgrade Race V2-V3"] = false,
		["Auto Pull Lever"] = false,
		["Auto Trial"] = false,
		["Multi Trial"] = false,
		["Stack Train With Trial Race"] = false,
		["Auto Finish Train Quest"] = false,
		["Auto Get Ghoul"] = false,
		["Auto Get Cyborg"] = false,
		["Auto Get Fully Cyborg"] = false,
		["Auto Get Cyborg Hop Collect Chest"] = false,
		["Auto Active Race With Host"] = false,
		["Auto Teleport To Door"] = false,
	},

	-- ========== DRACO ==========
	Draco = {
		["Auto Trial Draco"] = false,
		["Fully Trial Draco"] = false,
		["Auto Upgrade Race V2-V3 Draco"] = false,
		["Auto Buy Gear Draco"] = false,
		["Auto Finish Train Draco Quest"] = false,
		["Auto Choose Gear Draco"] = false,
		["Draco Train Mode"] = "",
		["Draco V3 Terror Skill"] = "C,X,Z",
		["Draco V3 Terror Weapon"] = "Melee",
	},

	-- ========== RAID ==========
	Raid = {
		["Auto Raid"] = false,
		["Raid Chip"] = "Flame", -- gõ tên chip: Flame, Ice, Quake, Light, Dark, String, Rumble, Magma, Human: Buddha, Sand, Bird: Phoenix, Dough
		["Auto Multi Raid"] = false,
		["Auto Pirate Raid"] = false,
		["Account Buy Chip"] = false,
		["Account Pick Slot Raid"] = false,
		["Auto Buy Chip and Attack Law"] = false,
		["InstantKill Island 4-5 Raid"] = false,
		["Ignore Ship Raid Sea 2"] = true,
		["Auto Castle Raid"] = false,
		["Auto Start Raid"] = false,
		["Hop Find Pirate Raid"] = false, -- đổi server tới khi gặp Pirate Raid (Auto Pirate Raid phải bật)
	},

	-- ========== DUNGEON ==========
	Dungeon = {
		["Auto Join Dungeon"] = false,
		["Auto Attack Dungeon"] = false,
		["Auto Pick Card Dungeon"] = false,
		["Account Start Dungeon"] = false,
		["Min Player Join Dungeon"] = 2,
		["Spam Join"] = false,
		["Instant Kill Boss Dungeon (RISK)"] = false,
		["Auto Reconnect Dungeon"] = false,
		["Instant Teleport To Hub After Result"] = false,
		["Party Dungeon Enabled"] = false,
		["Party Dungeon Host"] = "",
		["Party Dungeon Members"] = "",
	},

	-- ========== BOAT ==========
	Boat = {
		["Auto Buy Boat Beast Hunter"] = false,
		["Use Your Boat Beast Hunter"] = false,
		["Reset Character Buy Boat"] = false,
		["Auto Repair Ur Ship"] = false,
		["Change Speed Boat"] = false,
		["Value Speed Boat"] = 200,
		["Speed Boat Auto Drive"] = 300,
		["Fly Boat"] = false,
		["Value Speed Fly Boat"] = 250,
		["Fly Height"] = 100,
		["FastTweenBoat (risk)"] = false,
		["FastTweenBoat Speed"] = 330,
		["Drive Boat To Hydra"] = false,
		["Drive Boat To Tiki"] = false,
		["Tween Boat To Frozen Dimension"] = false,
		["Teleport Boat Other CFrame if Rough Sea"] = false,
		["Will Back When over 10km"] = false,
		["Boat Repair Health"] = 50,
		["Boat Repair No Sea Event"] = true,
		["Dojo Continuous Sailing"] = true,
	},

	-- ========== SEA EVENT ==========
	SeaEvent = {
		["Auto Sea Event"] = false,
		["Select Sea Level"] = "1", -- 1 đến 6 (bấm để đổi)
		["Select Boat"] = "Beast Hunter", -- bấm để đổi thuyền
		["Auto Buy Selected Boat"] = false, -- chưa có thuyền thì mua thuyền đã chọn
		["Auto Enter Sea Event"] = false, -- lái thuyền ra tới biển cấp đã chọn
		["Sea Level Distance"] = 2000, -- khoảng cách (stud) cho mỗi cấp biển; tự chỉnh nếu game khác
		["Auto Sea Event With Friend"] = false,
		["Select Sea Events"] = {
			["Only Farm Ship Brigade"] = true
		},
		["Tween Until Have Sea Event"] = false,
		["Use Dragonstorm For Sea Event"] = false,
		["Use Click M1 Fruit For Sea Event"] = false,
		["Use Click M1 Skull Guitar For Sea Event"] = false,
		["Auto Change Dragonstorm When Kill Boat"] = false,
		["Auto Change Dragonstorm With Skull Guitar"] = false,
		["Only Farm Ship Brigade"] = true, -- bật = chỉ đánh tàu hải tặc / hải quân; tắt = đánh cả Sea Beast
		["Sea Event Fly Height"] = 60, -- độ cao (stud) so với mục tiêu khi đánh
	},

	-- ========== LEVIATHAN ==========
	Leviathan = {
		["Auto Find Leviathan"] = false,
		["Multi Find Leviathan"] = false,
		["Auto Start Leviathan"] = false,
		["Auto Attack Leviathan"] = false,
		["Attack Multi Segments Leviathan"] = false,
		["Value Damage Multi Segments"] = 30000,
		["Auto Fire Shoot Heart Leviathan"] = false,
		["Use DragonStorm Leviathan"] = false,
		["Use Click M1 Fruit Leviathan"] = false,
		["Use Click M1 Skull Guitar Leviathan"] = false,
		["Auto Deliver Leviathan Heart"] = false,
		["Leviathan Heart Destination"] = "Tiki",
		["Auto Find Leviathan Gate"] = false,
		["Auto Open Leviathan Gate"] = false,
		["Levi Find Direction"] = "Left",
		["Leviathan Fly Height"] = 60, -- độ cao (stud) so với Leviathan khi đánh
		["Teleport Frozen Dimension"] = false,
	},

	-- ========== MIRAGE ==========
	Mirage = {
		["Auto Find Mirage"] = false, -- bay tới đảo nếu có; chưa có thì đổi server
		["Teleport To Mirage"] = false, -- chỉ bay tới đảo nếu có, không đổi server
		["Teleport To Blue Gear"] = false, -- bay tới Blue Gear (Gear) nếu có trong server
		["Look At Moon"] = false, -- nhìn thẳng về phía mặt trăng (camera luôn xoay theo hướng trăng)
		["Turn On Race"] = false, -- tự bật năng lực tộc (V3 = T, V4 = Y) khi đủ năng lượng
		["Teleport Acient Clock"] = false, -- bay tới Ancient Clock (đồng hồ cổ đại) nếu có trong server
		["Mirage Fly Height"] = 80, -- độ cao (stud) khi bay tới đảo Mirage
	},

	-- ========== KITSUNE ISLAND ==========
	Kitsune = {
		["Auto Spawn Kitsune Island"] = false,
		["Teleport To Kitsune Island"] = false,
		["Hop Server Kitsune Island"] = false,
		["Auto Find Kitsune Island"] = false,
		["Auto Kitsune Statue"] = false,
	},

	-- ========== PREHISTORIC ISLAND ==========
	Prehistoric = {
		["Auto Find Prehistoric Island"] = false,
		["Auto Event Prehistoric Island"] = false,
		["Fully Event Prehistoric Island"] = false,
		["Destroy Rocks"] = false,
		["Auto Crafting Volcanic Magnet"] = false,
		["Ignore Craft Volcanic Magnet"] = false,
		["Ignore Craft Volcanic Magnet Draco"] = false,
	},

	-- ========== FISHING ==========
	Fishing = {
		["Auto Fishing"] = false,
		["Auto Accept Quest Fishing"] = false, -- tự bay tới NPC Angler nhận nhiệm vụ câu cá khi chưa có nhiệm vụ
		["Auto Sell Fishing"] = false,
		["Auto Tween To Event Fishing Spot"] = false,
		["Auto Craft Rod"] = false,
		["Select Fishing Rod to Craft"] = "Gold Rod",
		["No Fishing Animations"] = false,
		["Change Size Reel"] = false,
		["Auto Buy Bait"] = false,
		["Auto Complete Angler Quest"] = false,
		["Auto Fish Slap Minigame"] = false,
		["Auto Use Rod Skill"] = false,
	},

	-- ========== CHEST ==========
	Chest = {
		["Auto Chest"] = false,
		["Chest Fly Speed"] = 200,
		["Auto Chest Hop"] = false,
		["Value Collect Chest to Hop"] = 20,
		["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = false,
		["Find Chest Farm Darkbeard"] = false,
	},

	-- ========== ITEMS / TRADE ==========
	Items = {
		["Auto Trade Bone"] = false,
		["Auto Trade Azure Ember"] = false,
		["Values Azure Ember"] = 10,
		["Auto Collect Soul Ember"] = false,
		["Auto Craft Item Shark Anchor"] = false,
		["Auto Collect Azure Ember"] = false,
		["Auto Craft Potions"] = false,
		["Auto Craft Rings"] = false,
		["Auto Random Bone"] = false,
		["Auto Random Rings"] = false,
		["Auto Trade Spy"] = false,
		["Auto Use Potions"] = false,
	},


	-- ========== HOP SERVER ==========
	Hop = {
		["Time Hop Server"] = 10,
		["Hop Server Region"] = "Any",
		["Random Hop No Web"] = false,
		["Hop Sever Raid"] = false,
		["Hop Server Elite Hunter"] = false,
		["Hop Server Find Boss"] = false,
		["Hop Server Get Ghoul"] = false,
		["Hop Server [Trial Or Pull Lever]"] = false,
		["Hop Server [ Haki color or Legendary Sword]"] = false,
		["Hop Find Darkbeard"] = false,
		["Hop Find Dough King"] = false,
		["Hop Find Berry"] = false,
		["Hop Find Less Eyes for Tyrant"] = false,
		["Hop Farm Elite Indra"] = false,
		["Hop Farm Soul Reaper"] = false,
		["Job Id"] = "",
	},

	-- ========== ESP ==========
	ESP = {
		["ESP Fruit"] = true,
		["ESP Boss"] = false, -- boss đang có mặt: tên, khoảng cách, thanh máu, viền sáng
		["ESP Island"] = false,
		["ESP Boat"] = false, -- thuyền
		["ESP NPC"] = false,
		["ESP Berry"] = false,
		["ESP Gear"] = false,
		["ESP Player"] = false, -- người chơi khác: tên, khoảng cách, thanh máu
		["ESP Monster"] = false, -- quái trong bán kính 500, tối đa 30 con gần nhất: tên, khoảng cách, thanh máu
		["ESP Sea"] = false, -- biển: Sea Beast, Leviathan, Terror Shark, thuyền (tên, khoảng cách, máu)
		["ESP Chest"] = false, -- rương
	},

	-- ========== WEBHOOK ==========
	Webhook = {
		["Ping Discord"] = true,
		["Webhook Find Leviathan"] = false,
		["Webhook Find Mirage"] = false,
		["Webhook Find Prehistoric Island"] = false,
		["Webhook Fishing Catch"] = false,
		["Webhook Store Fruit"] = false,
		["Webhook Destroy IDK"] = false,
		["Webhook Find Fruit"] = false,
		["Webhook Random Fruit"] = false,
		["Fruit Webhook URL"] = "",
	},

	-- ========== MISC ==========
	Misc = {
		["Auto Slap Battle"] = false,
		["Auto Destroy IDK"] = false,
		["Auto Buy Spy"] = false,
		["Use Cannon to Break Vases"] = true,
		["No Frog"] = true,
		["Auto Ignite Hydra Torches"] = false,
		["Auto Relic Event"] = false,
		["Auto Select Buff"] = false,
		["Instant Kill Relic Golem"] = false,
	},
}

-- ========== SNAPSHOT MẶC ĐỊNH ==========
-- Giữ 1 bản sao nguyên gốc của mọi cài đặt TRƯỚC khi nạp file config đã lưu.
-- Dùng cho nút "Đặt lại" (tab Setting) và cho ô nhập số: để trống / nhập sai thì về số mặc định.
do
	local function copy(v)
		if type(v) ~= "table" then return v end
		local t = {}
		for k, x in pairs(v) do t[k] = copy(x) end
		return t
	end
	ENV.HalloweenDefaults = copy(ENV.Halloween)
end

-- ========== LOAD SAVED CONFIG ==========
if type(readfile) == "function" and type(isfile) == "function" then
    pcall(function()
        if not isfile("Halowinscript_Config.json") then
            return
        end
        local saved = readfile("Halowinscript_Config.json")

        if not saved or saved == "" then
            return
        end

        local decoded = game:GetService("HttpService"):JSONDecode(saved)

        if type(decoded) ~= "table" then
            return
        end

        if decoded.General and not decoded.Setting then
            decoded.Setting = decoded.General -- tương thích file config cũ
        end

        for sectionName, sectionData in pairs(decoded) do
            if type(sectionData) == "table"
                and type(ENV.Halloween[sectionName]) == "table"
            then
                for key, value in pairs(sectionData) do
                    local def = ENV.Halloween[sectionName][key]
                    -- chỉ nhận giá trị đã lưu nếu cùng kiểu với mặc định (số / chữ / công tắc); sai kiểu thì giữ số mặc định
                    if def ~= nil and type(value) == type(def) then
                        ENV.Halloween[sectionName][key] = value
                    end
                end
            end
        end
    end)
end

-- Gộp 3 ô (Chọn boss / Đánh boss / Triệu hồi boss) thành 1: cấu hình cũ không bật đánh / triệu hồi thì về "Off"
do
	local b = ENV.Halloween.Boss
	if b then
		b["Select Boss"] = "Off" -- BẢN 17: bỏ ô chọn boss, luôn Off (ô này làm nhân vật bay lòng vòng tới boss thay vì farm)
		b["Kill Selected Boss"], b["Summon Selected Boss"] = false, false
	end
end


-- ========== LOADING SCREEN ==========
local loadingDone = false
local loaderGui -- giữ tham chiếu để luôn dọn được màn loading, kể cả khi lỗi
task.spawn(function()
	local okLoad, errLoad = pcall(function()
	local TweenService = game:GetService("TweenService")
	local Players = game:GetService("Players")
	local player = Players.LocalPlayer
	local gui = Instance.new("ScreenGui")
	gui.Name = "HalloweenLoader"
	gui.DisplayOrder = 10
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.Parent = player:WaitForChild("PlayerGui")
	loaderGui = gui

	local ORANGE = Color3.fromRGB(255, 140, 20)
	local function round(obj, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r) c.Parent = obj end
	local function stroke(obj, col, t) local s = Instance.new("UIStroke") s.Color = col s.Thickness = t s.Parent = obj end
	local function label(parent, text, size, pos, sz, col, bold)
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Text = text
		l.TextSize = size
		l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
		l.TextColor3 = col or Color3.new(1, 1, 1)
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Position = pos
		l.Size = sz
		l.Parent = parent
		return l
	end

	local main = Instance.new("Frame")
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.Position = UDim2.fromScale(0.5, 0.5)
	main.Size = UDim2.fromOffset(520, 340)
	main.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
	main.Parent = gui
	round(main, 24)
	stroke(main, Color3.fromRGB(255, 110, 20), 2.5)

	local icon = Instance.new("ImageLabel")
	icon.Name = "HubLogo"
	icon.Position = UDim2.fromOffset(24, 22)
	icon.Size = UDim2.fromOffset(52, 52)
	icon.BackgroundColor3 = ORANGE
	icon.Image = "rbxassetid://105974078675706"
	icon.ScaleType = Enum.ScaleType.Fit
	icon.Parent = main
	round(icon, 12)
	stroke(icon, Color3.fromRGB(255, 190, 50), 1.5)

	label(main, "Halowinscript beta", 24, UDim2.fromOffset(90, 22), UDim2.fromOffset(240, 30), nil, true)
	label(main, "LOADING  /  V1.0", 13, UDim2.fromOffset(90, 54), UDim2.fromOffset(240, 20), Color3.fromRGB(160, 165, 180), true)

	local close = Instance.new("TextButton")
	close.Position = UDim2.new(1, -64, 0, 28)
	close.Size = UDim2.fromOffset(40, 40)
	close.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
	close.Text = "X"
	close.TextColor3 = Color3.new(1, 1, 1)
	close.Font = Enum.Font.GothamBold
	close.TextSize = 16
	close.Parent = main
	round(close, 20)
	close.MouseButton1Click:Connect(function() gui:Destroy() end)

	local badge = Instance.new("Frame")
	badge.Position = UDim2.new(1, -196, 0, 30)
	badge.Size = UDim2.fromOffset(120, 36)
	badge.BackgroundColor3 = Color3.fromRGB(10, 38, 34)
	badge.Parent = main
	round(badge, 18)
	stroke(badge, Color3.fromRGB(30, 110, 90), 1.5)
	local badgeText = label(badge, "READY", 13, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.fromRGB(60, 220, 150), true)
	badgeText.TextXAlignment = Enum.TextXAlignment.Center

	local status = label(main, "Starting...", 17, UDim2.fromOffset(24, 100), UDim2.fromOffset(300, 24), nil, true)
	local percent = label(main, "0%", 17, UDim2.new(1, -84, 0, 100), UDim2.fromOffset(60, 24), Color3.fromRGB(255, 190, 60), true)
	percent.TextXAlignment = Enum.TextXAlignment.Right

	local barBg = Instance.new("Frame")
	barBg.Position = UDim2.fromOffset(24, 134)
	barBg.Size = UDim2.new(1, -48, 0, 14)
	barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	barBg.Parent = main
	round(barBg, 4)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = ORANGE
	fill.Parent = barBg
	round(fill, 4)
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new(Color3.fromRGB(255, 110, 20), Color3.fromRGB(255, 200, 50))
	grad.Parent = fill

	local logBox = Instance.new("Frame")
	logBox.Position = UDim2.fromOffset(24, 160)
	logBox.Size = UDim2.new(1, -48, 0, 130)
	logBox.BackgroundColor3 = Color3.fromRGB(10, 10, 16)
	logBox.Parent = main
	round(logBox, 14)
	stroke(logBox, Color3.fromRGB(40, 40, 50), 1)
	label(logBox, "LIVE ACTIVITY", 11, UDim2.fromOffset(16, 10), UDim2.fromOffset(200, 16), Color3.fromRGB(160, 165, 180), true)

	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Position = UDim2.fromOffset(16, 34)
	list.Size = UDim2.new(1, -110, 1, -44)
	list.Parent = logBox

	local cornerIcon = Instance.new("Frame")
	cornerIcon.Position = UDim2.new(1, -76, 1, -76)
	cornerIcon.Size = UDim2.fromOffset(60, 60)
	cornerIcon.BackgroundColor3 = Color3.fromRGB(14, 18, 36)
	cornerIcon.Parent = logBox
	round(cornerIcon, 14)
	stroke(cornerIcon, ORANGE, 2)
	local cornerText = label(cornerIcon, "🎃", 30, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.new(1, 1, 1), true)
	cornerText.TextXAlignment = Enum.TextXAlignment.Center
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 4)
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.Parent = list

	local function addLog(text)
		local row = Instance.new("Frame")
		row.BackgroundTransparency = 1
		row.Size = UDim2.new(1, 0, 0, 18)
		row.Parent = list
		local dot = Instance.new("Frame")
		dot.Position = UDim2.fromOffset(0, 5)
		dot.Size = UDim2.fromOffset(8, 8)
		dot.BackgroundColor3 = Color3.fromRGB(255, 190, 60)
		dot.Parent = row
		round(dot, 4)
		label(row, text, 13, UDim2.fromOffset(18, 0), UDim2.new(1, -18, 1, 0), Color3.fromRGB(220, 225, 235))
	end

	label(main, "Ready to run", 13, UDim2.fromOffset(48, 302), UDim2.fromOffset(300, 22), Color3.fromRGB(160, 165, 180))
	local footDot = Instance.new("Frame")
	footDot.Position = UDim2.fromOffset(26, 309)
	footDot.Size = UDim2.fromOffset(10, 10)
	footDot.BackgroundColor3 = Color3.fromRGB(60, 220, 150)
	footDot.Parent = main
	round(footDot, 5)

	local steps = {
		{ 15, "Halloween starting..." },
		{ 45, "Loading config..." },
		{ 75, "Loading features..." },
		{ 100, "Done" },
	}
	for _, step in ipairs(steps) do
		status.Text = step[2]
		addLog(step[2])
		TweenService:Create(fill, TweenInfo.new(0.6), { Size = UDim2.fromScale(step[1] / 100, 1) }):Play()
		percent.Text = step[1] .. "%"
		task.wait(0.8)
	end
	task.wait(0.4)
	gui:Destroy()
	end)
	if not okLoad then warn("[Halloween] Loading error: " .. tostring(errLoad)) end
	if loaderGui then pcall(function() loaderGui:Destroy() end) end -- không để loading che menu
	loadingDone = true -- báo hiệu loading xong
end)

-- Chờ loading chạy xong rồi mới dựng và hiện menu
do
	local waited = 0
	repeat task.wait(0.05); waited = waited + 0.05 until loadingDone or waited > 15 -- chống kẹt
end
if loaderGui then pcall(function() loaderGui:Destroy() end) end

-- ========== HALLOWEEN MENU ==========
-- Halloween_Menu.lua
-- Giao diện menu Halloween (chỉ là UI). Các công tắc ghi giá trị vào getgenv().Halloween.
-- Chạy sau file Halloween.lua.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local cfg = ENV.Halloween or {}
cfg.Setting = cfg.Setting or {}
cfg.Customize = cfg.Customize or {
	["Menu Position"] = "Center", ["Menu Offset X"] = 0, ["Menu Offset Y"] = 0, ["Menu Scale"] = 100,
	["Logo Position"] = "Left", ["Logo Size"] = 44, ["Logo Draggable"] = true, ["Logo Spin"] = true, ["Logo Glow"] = true,
}
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ===== Nhận diện Sea + định dạng số =====
-- LỖI ĐÃ SỬA: trước đây chỉ so game.PlaceId với 3 số cố định. Khi PlaceId không khớp (game đổi / bản sao), questTable() trả nil =>
-- Level Farm / Farm Bones / Elite Hunter không có nhiệm vụ lẫn danh sách quái => "Không thấy chỗ hồi sinh của ... ở sea này", đứng yên không đánh.
-- Thứ tự nhận diện: PlaceId -> tên quái trong EnemySpawns/Enemies -> chuỗi "...-Sea3" trên màn hình -> theo cấp.
-- Dùng: ENV.HalloweenSea() = 1 | 2 | 3 ; ENV.HalloweenPid() = PlaceId chuẩn của sea đó (để tra các bảng theo PlaceId).
do
	local PID = { 2753915549, 4442272183, 7449423635 }
	local SEA_BY_PID = { [PID[1]] = 1, [PID[2]] = 2, [PID[3]] = 3 }
	local MOBS = {
		{ "Bandit", "Monkey", "Gorilla", "Pirate", "Brute", "Desert Bandit", "Desert Officer", "Snow Bandit", "Snowman", "Chief Petty Officer",
			"Sky Bandit", "Dark Master", "Prisoner", "Dangerous Prisoner", "Toga Warrior", "Gladiator", "Military Soldier", "Military Spy",
			"Fishman Warrior", "Fishman Commando", "God's Guard", "Shanda", "Royal Squad", "Royal Soldier", "Galley Pirate", "Galley Captain" },
		{ "Raider", "Mercenary", "Swan Pirate", "Factory Staff", "Marine Lieutenant", "Marine Captain", "Zombie", "Vampire", "Snow Trooper",
			"Winter Warrior", "Lab Subordinate", "Horned Warrior", "Magma Ninja", "Lava Pirate", "Ship Deckhand", "Ship Engineer", "Ship Steward",
			"Ship Officer", "Arctic Warrior", "Snow Lurker", "Sea Soldier", "Water Fighter" },
		{ "Pirate Millionaire", "Pistol Billionaire", "Dragon Crew Warrior", "Dragon Crew Archer", "Female Islander", "Giant Islander",
			"Marine Commodore", "Marine Rear Admiral", "Fishman Raider", "Fishman Captain", "Forest Pirate", "Mythological Pirate",
			"Jungle Pirate", "Musketeer Pirate", "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy", "Peanut Scout",
			"Peanut President", "Ice Cream Chef", "Ice Cream Commander", "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker",
			"Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief", "Candy Rebel", "Candy Pirate", "Snow Demon", "Isle Outlaw",
			"Island Boy", "Sun-kissed Warrior", "Isle Champion", "Serpent Hunter", "Skull Slayer" },
	}
	local seaOf = {}
	for sea, list in ipairs(MOBS) do
		for _, n in ipairs(list) do seaOf[n:lower()] = sea end
	end
	local function baseName(n)
		n = tostring(n):gsub("%s*[%[%(].*$", ""):gsub("%s*%d+$", "")
		return n:lower()
	end
	local function vote()
		local score = { 0, 0, 0 }
		local function scan(folder)
			if not folder then return end
			for _, o in ipairs(folder:GetChildren()) do
				local sea = seaOf[baseName(o.Name)]
				if sea then score[sea] = score[sea] + 1 end
			end
		end
		local wo = workspace:FindFirstChild("_WorldOrigin")
		scan(wo and wo:FindFirstChild("EnemySpawns"))
		scan(workspace:FindFirstChild("Enemies"))
		local best, top, tie = nil, 0, false
		for sea = 1, 3 do
			if score[sea] > top then best, top, tie = sea, score[sea], false
			elseif score[sea] == top and top > 0 then tie = true end
		end
		if tie then return nil, top end
		return best, top
	end
	local function fromLabel()
		local found
		pcall(function()
			local roots = { player:FindFirstChild("PlayerGui") }
			local okc, cg = pcall(function() return game:GetService("CoreGui") end)
			if okc and cg then roots[#roots + 1] = cg end
			for _, root in ipairs(roots) do
				for _, d in ipairs(root:GetDescendants()) do
					if d:IsA("TextLabel") then
						local n = d.Text:match("%-Sea(%d)")
						n = n and tonumber(n)
						if n and n >= 1 and n <= 3 then found = n; return end
					end
				end
			end
		end)
		return found
	end
	local function fromLevel()
		local d = player:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		local lv = l and tonumber(l.Value) or 1
		return lv >= 1500 and 3 or (lv >= 700 and 2 or 1)
	end
	local cached
	local function sea()
		if cached then return cached end
		local byPid = SEA_BY_PID[game.PlaceId]
		if byPid then cached = byPid; return byPid end
		local v, n = vote()
		if v and n >= 3 then cached = v; return v end
		local l = fromLabel()
		if l then cached = l; return l end
		return v or fromLevel() -- chưa chắc chắn: không nhớ lại, lần sau thử tiếp
	end
	ENV.HalloweenSea = sea
	ENV.HalloweenPid = function() return PID[sea()] end
	-- 1234567 -> "1.234.567"
	ENV.HalloweenFmt = function(n)
		n = tonumber(n) or 0
		local str = tostring(math.floor(math.abs(n)))
		str = str:reverse():gsub("(%d%d%d)", "%1."):reverse():gsub("^%.", "")
		return (n < 0 and "-" or "") .. str
	end
end

local C = {
	bg = Color3.fromRGB(14, 9, 8),
	panel = Color3.fromRGB(26, 15, 10),
	card = Color3.fromRGB(34, 20, 12),
	orange = Color3.fromRGB(255, 140, 20),
	border = Color3.fromRGB(255, 94, 10), -- màu viền chung (cam đỏ như ảnh)
	border2 = Color3.fromRGB(255, 130, 30),
	yellow = Color3.fromRGB(255, 200, 50),
	text = Color3.fromRGB(245, 235, 225),
	sub = Color3.fromRGB(170, 150, 135),
	off = Color3.fromRGB(80, 68, 64),
}

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end
local function corner(o, r) new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
local function stroke(o, col, t) return new("UIStroke", { Color = col, Thickness = t }, o) end
local function fireStroke(o, t)
	return stroke(o, C.border, t)
end
local function label(parent, text, size, pos, sz, col, bold)
	return new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
		TextColor3 = col or C.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Position = pos, Size = sz,
	}, parent)
end

-- Dọn menu cũ (nếu chạy lại script) để không bị trùng GUI / phím tắt
if type(ENV.HalloweenMenuCleanup) == "function" then pcall(ENV.HalloweenMenuCleanup) end
local old = playerGui:FindFirstChild("HalloweenMenu")
if old then old:Destroy() end

local connections = {}
local function track(conn) connections[#connections + 1] = conn; return conn end

local gui = new("ScreenGui", { Name = "HalloweenMenu", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1 }, playerGui)

-- ===== Khung chính =====
local main = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(700, 500), BackgroundColor3 = C.bg,
}, gui)
corner(main, 16)
local menuScale = new("UIScale", { Scale = 1 }, main)
local userScale = 1
local function fitMenuToScreen()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    menuScale.Scale = math.clamp(math.min((viewport.X - 16) / 700, (viewport.Y - 16) / 500), 0.45, 1) * userScale
end
fitMenuToScreen()
if workspace.CurrentCamera then
    track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitMenuToScreen))
end
fireStroke(main, 3)
-- Viền thứ 2 (vòng ngoài mảnh) tạo hiệu ứng viền đôi giống ảnh
do
	local ring = new("Frame", {
		Name = "OuterRing", BackgroundTransparency = 1, ZIndex = 0,
		Position = UDim2.fromOffset(-7, -7), Size = UDim2.new(1, 14, 1, 14),
	}, main)
	corner(ring, 22)
	stroke(ring, C.border2, 1.5)
end
new("UIGradient", {
	Color = ColorSequence.new(Color3.fromRGB(34, 12, 6), Color3.fromRGB(10, 6, 6)), Rotation = 90,
}, main)
local function pumpkin(pos, anchor)
	local l = new("TextLabel", {
		BackgroundTransparency = 1, Text = "🎃", TextSize = 46, ZIndex = 20,
		AnchorPoint = anchor, Position = pos, Size = UDim2.fromOffset(52, 52),
	}, main)
	return l
end
pumpkin(UDim2.new(0, 6, 0, 8), Vector2.new(0.5, 0.5))
pumpkin(UDim2.new(1, -6, 1, -8), Vector2.new(0.5, 0.5))
-- Bí ngô trang trí thêm ở viền trên/dưới menu
local function pumpkinDecoration(text, pos, size, rotation)
	local p = new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Rotation = rotation or 0, ZIndex = 5,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = pos,
		Size = UDim2.fromOffset(size + 12, size + 12),
	}, main)
	return p
end
pumpkinDecoration("🎃", UDim2.new(0, 178, 0, 6), 28, -12)
pumpkinDecoration("🦇", UDim2.new(0.5, 0, 0, 5), 24, 0)
pumpkinDecoration("🎃", UDim2.new(1, -178, 1, -5), 30, 12)
pumpkinDecoration("🕸️", UDim2.new(0, 8, 1, -58), 26, 0)

-- ===== Sidebar =====
local side, content, pageHolder -- dùng chung với phần thu gọn bên dưới
side = new("Frame", {
	Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(174, 480), BackgroundColor3 = C.panel,
}, main)
corner(side, 12)
fireStroke(side, 2)

label(side, "🎃 Halowinscript beta", 20, UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 26), C.orange, true)
label(side, "Blox Fruits  v1.0", 12, UDim2.fromOffset(14, 34), UDim2.new(1, -24, 0, 16), C.sub)

local tabList = new("ScrollingFrame", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 62), Size = UDim2.new(1, -16, 1, -134),
	ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
}, side)
new("UIListLayout", { Padding = UDim.new(0, 4) }, tabList)

-- ===== Hồ sơ người chơi (dưới sidebar) =====
do
	local prof = new("Frame", {
		Position = UDim2.new(0, 8, 1, -58), Size = UDim2.new(1, -16, 0, 50), BackgroundColor3 = C.bg,
	}, side)
	corner(prof, 10)
	fireStroke(prof, 1.5)
	local av = new("ImageLabel", {
		Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = C.card,
	}, prof)
	corner(av, 18)
	task.spawn(function()
		local ok, img = pcall(Players.GetUserThumbnailAsync, Players, player.UserId,
			Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		if ok then av.Image = img end
	end)
	label(prof, player.DisplayName, 13, UDim2.fromOffset(52, 8), UDim2.new(1, -58, 0, 18), C.text, true)
	label(prof, "Blox Fruits", 11, UDim2.fromOffset(52, 27), UDim2.new(1, -58, 0, 14), C.sub)
end

-- ===== Nội dung =====
content = new("Frame", {
	Position = UDim2.fromOffset(192, 10), Size = UDim2.fromOffset(498, 480), BackgroundTransparency = 1,
}, main)

local header = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.panel }, content)
corner(header, 12)
fireStroke(header, 2)
local title = label(header, "Setting", 17, UDim2.fromOffset(14, 0), UDim2.new(0, 150, 1, 0), C.text, true)
local headerLogo = new("ImageLabel", {
	Name = "HubLogo", BackgroundTransparency = 1,
	Position = UDim2.fromOffset(10, 11), Size = UDim2.fromOffset(22, 22),
	Image = "rbxassetid://105974078675706", ScaleType = Enum.ScaleType.Fit,
}, header)
title.Position = UDim2.fromOffset(38, 0)
title.Size = UDim2.new(0, 125, 1, 0)

local search = new("TextBox", {
	Position = UDim2.new(1, -250, 0.5, -15), Size = UDim2.fromOffset(150, 30), BackgroundColor3 = C.bg,
	PlaceholderText = "Search", PlaceholderColor3 = C.sub, Text = "", TextColor3 = C.text,
	Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false,
}, header)
corner(search, 8)
stroke(search, C.border, 1)

local function headerButton(text, x)
	local b = new("TextButton", {
		Position = UDim2.new(1, x, 0.5, -15), Size = UDim2.fromOffset(34, 30), BackgroundColor3 = C.bg,
		Text = text, TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 16,
	}, header)
	corner(b, 8)
	stroke(b, C.border, 1)
	return b
end
local minBtn = headerButton("-", -84)
local closeBtn = headerButton("X", -44)
local toggleButton
local collapsed = false

-- Nút "-": thu gọn menu (chỉ còn thanh tiêu đề), khi thu gọn nút đổi thành "+" để mở lại.
local expandedPos, expandedAnchor -- vị trí menu trước khi thu nhỏ
local function setCollapsed(v)
	if v and not collapsed then expandedPos, expandedAnchor = main.Position, main.AnchorPoint end
	collapsed = v
	minBtn.Text = v and "+" or "-"
	side.Visible = not v
	pageHolder.Visible = not v
	for _, c in ipairs(main:GetChildren()) do
		if c:IsA("TextLabel") then c.Visible = not v end -- bí ngô/dơi trang trí
	end
	main.Size = v and UDim2.fromOffset(700, 64) or UDim2.fromOffset(700, 500)
	content.Position = v and UDim2.fromOffset(101, 10) or UDim2.fromOffset(192, 10)
	if v then
		-- thanh thu nhỏ: giữa, sát phía trên màn hình (như ảnh), không nằm giữa màn hình
		main.AnchorPoint = Vector2.new(0.5, 0)
		main.Position = UDim2.new(0.5, 0, 0, 26)
	elseif expandedPos then
		main.AnchorPoint, main.Position = expandedAnchor, expandedPos
	end
end
minBtn.MouseButton1Click:Connect(function() setCollapsed(not collapsed) end)

-- Nút "X": xóa hoàn toàn menu (hủy GUI và ngắt mọi kết nối).
local restoreNotifications
local function destroyMenu()
	if restoreNotifications then pcall(restoreNotifications) end
	for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
	table.clear(connections)
	ENV.HalloweenMenuCleanup = nil
	gui:Destroy()
end
ENV.HalloweenMenuCleanup = destroyMenu
local showDeleteConfirm -- gán sau khi có hàm ngôn ngữ
closeBtn.MouseButton1Click:Connect(function()
	if showDeleteConfirm then showDeleteConfirm() end -- không tự đóng, phải xác nhận
end)

-- Nút logo nổi: luôn hiện, bấm để đóng/mở menu (không cần bấm X). Dùng được cả chuột và cảm ứng.
local LOGO_ORANGE = Color3.fromRGB(255, 120, 10)
local logoGlow = new("Frame", {
	Name = "HalloweenLogoGlow", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = LOGO_ORANGE,
	BackgroundTransparency = 0.65, ZIndex = 49, Active = false,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, logoGlow)
toggleButton = new("ImageButton", {
	Name = "HalloweenToggleButton", AnchorPoint = Vector2.new(0.5, 0.5),
	Size = UDim2.fromOffset(44, 44), Position = UDim2.new(0, 34, 0.5, 0),
	BackgroundColor3 = LOGO_ORANGE,
	Image = "rbxassetid://105974078675706", ScaleType = Enum.ScaleType.Fit,
	AutoButtonColor = true, ZIndex = 50,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, toggleButton)
stroke(toggleButton, Color3.fromRGB(255, 200, 70), 3)

-- Bấm logo = ẩn/hiện menu; kéo logo = di chuyển (nếu bật Logo Draggable)
-- Nhấn giữ logo (~0.5s) = hiện danh sách các chức năng đang bật (code panel nằm ở cuối file)
local wasDragged = false
local holdTriggered = false
local HOLD_TIME = 0.5
local activePanel, showActivePanel, hideActivePanel -- gán ở phần "Danh sách chức năng đang bật"
toggleButton.MouseButton1Click:Connect(function()
	if holdTriggered then holdTriggered = false return end -- vừa giữ lâu để xem danh sách, không đóng/mở menu
	if wasDragged then wasDragged = false return end
	if activePanel and activePanel.Visible then hideActivePanel() return end -- bấm logo khi đang hiện danh sách = đóng danh sách
	main.Visible = not main.Visible
end)
do
	local dragging, moved, startMouse, startPos = false, false, nil, nil
	local holding, pressId = false, 0
	toggleButton.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			wasDragged = false
			holdTriggered = false
			moved = false
			holding = true
			pressId = pressId + 1
			local myId = pressId
			if cfg.Customize["Logo Draggable"] then
				dragging, moved, startMouse, startPos = true, false, i.Position, toggleButton.Position
			end
			task.delay(HOLD_TIME, function()
				if holding and pressId == myId and not moved and showActivePanel then
					holdTriggered = true
					showActivePanel()
				end
			end)
		end
	end)
	track(UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			if d.Magnitude > 6 then moved = true end
			if moved then
				toggleButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then wasDragged = moved end
			dragging = false
			holding = false
		end
	end))
end

-- Logo quay + phát sáng (nhịp thở)
track(RunService.Heartbeat:Connect(function(dt)
	if cfg.Customize["Logo Spin"] then
		toggleButton.Rotation = (toggleButton.Rotation + dt * 90) % 360
	elseif toggleButton.Rotation ~= 0 then
		toggleButton.Rotation = 0
	end
	local glow = cfg.Customize["Logo Glow"]
	logoGlow.Visible = glow and toggleButton.Visible
	if glow then
		local pulse = (math.sin(os.clock() * 3) + 1) / 2
		local sz = toggleButton.Size.X.Offset + 10 + pulse * 10
		logoGlow.Size = UDim2.fromOffset(sz, sz)
		logoGlow.Position = toggleButton.Position
		logoGlow.BackgroundTransparency = 0.8 - pulse * 0.25
	end
end))

pageHolder = new("Frame", {
	Position = UDim2.fromOffset(0, 52), Size = UDim2.new(1, 0, 1, -52), BackgroundTransparency = 1,
}, content)

-- ===== Kéo menu bằng header =====
do
	local dragging, startPos, startMouse
	header.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, main.Position, i.Position
		end
	end)
	track(UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
end

-- ===== Ngôn ngữ =====
local LANGS = { "Tiếng Việt", "English" }
local LANG_SHORT = { ["Tiếng Việt"] = "VI", ["English"] = "EN" }
local TAB_VI = {
	Farm = "Cày", Mastery = "Thông thạo", Material = "Nguyên liệu", ["Setting Farm"] = "Cài đặt cày", PvP = "PvP", Melee = "Võ",
	Escape = "Né tránh", Skills = "Kỹ năng", Stats = "Chỉ số", Player = "Người chơi", Movement = "Di chuyển",
	Quest = "Nhiệm vụ", Boss = "Boss", Fruit = "Trái ác quỷ", Sword = "Kiếm",
	Inventory = "Kho đồ", Haki = "Haki", Observation = "Quan sát", Race = "Chủng tộc", Draco = "Draco",
	Raid = "Raid", Dungeon = "Hầm ngục", Boat = "Thuyền", SeaEvent = "Sự kiện biển", Leviathan = "Leviathan",
	Mirage = "Đảo ảo ảnh", Kitsune = "Kitsune", Prehistoric = "Tiền sử", Fishing = "Câu cá", Chest = "Rương",
	Items = "Lấy vật phẩm", Hop = "Đổi server", ESP = "ESP", Webhook = "Webhook", Setting = "Cài đặt", Customize = "Tùy chỉnh", Misc = "Khác",
}
local function isVI() return cfg.Setting and cfg.Setting["Language"] ~= "English" end
TAB_VI.Islands = "Đảo"
TAB_VI["@EN"] = { Islands = "Islands", Status = "Status And Server", Character = "LocalPlayer", Skills = "Hold and Select Skill", Fruit = "Fruit / Raid / Dungeon", FruitCard = "Fruit" }
local function tabName(section)
	if isVI() then return TAB_VI[section] or section end
	return TAB_VI["@EN"][section] or section
end
local applyLanguage -- gán sau khi tạo xong các tab
local langRefreshers = {} -- hàm cập nhật chữ cho các control tự dựng khi đổi ngôn ngữ

-- ===== Dòng điều khiển =====
local Hooks = {} -- hàm áp dụng ngay khi đổi cài đặt (gán ở cuối file)
local DISPLAY = { -- tên hiển thị khác với tên khoá cấu hình
	["Auto Farm Portal Sea 3"] = "Sử dụng cổng dịch chuyển",
	["Home Teleport Auto Set Spawn"] = "Home Teleport: tự đặt điểm nhà",
	["Auto Accept Quest Level"] = "Nhận nhiệm vụ Farm Level",
	["Start Farm"] = "Bắt đầu farm (Start Farm)",
	["Mastery Health %"] = "% Máu hồi (Mastery Health %)",
	["Attack Speed"] = "Tốc độ đánh (Attack Speed)",
	["Fast Attack Delay"] = "Nghỉ giữa 2 nhịp đánh - Custom (giây)",
	["Skill Delay"] = "Nghỉ giữa 2 kỹ năng (giây, 0 = tự động)",
	["Start Farm Material"] = "Bắt đầu farm nguyên liệu",
	["Start Farm Mastery"] = "Bắt đầu farm thông thạo",
}
for k, v in pairs({
	-- Setting Farm
	["Use Skills + M1"] = "Dùng kỹ năng + M1 (Trái Ác Quỷ)", ["Attack M1 Fruits"] = "Đánh thêm bằng Trái Ác Quỷ",
	["Attack without animation"] = "Đánh không hoạt ảnh", ["Kill Aura Only Raid And Volcano"] = "Kill Aura chỉ ở núi lửa",
	["Time Delay Kill"] = "Thời gian chờ đánh (chỉnh số)", ["Auto Click"] = "Tự đánh M1",
	["Kill Aura With DragonStorm"] = "Kill Aura bằng Dragonstorm", ["Fast Kill Aura Dragon Storm (RISK)"] = "Kill Aura Dragonstorm nhanh (RỦI RO)",
	["Auto Turn On Buso"] = "Tự bật Buso", ["Auto Turn On Observation"] = "Tự bật Ken Haki", ["Auto Use Buso"] = "Tự dùng Buso", ["Auto Use Ken"] = "Tự dùng Ken",
	["Auto Turn On V3"] = "Tự bật V3", ["Auto Turn On V4"] = "Tự bật V4",
	["Auto Dodge Skill Mobs"] = "Tự né kỹ năng của quái", ["Tween Safe if have Items"] = "Bay đến chỗ an toàn khi có vật phẩm",
	["Use Portal"] = "Use Portal: dùng cổng dịch chuyển của game để rút ngắn quãng bay", ["Use Home Point"] = "Use Home Point: dùng nút về nhà mặc định của game để rút ngắn quãng bay", ["Reset Character"] = "Reset Character: reset nhân vật sang khu vực gần mục tiêu nhất", ["Cancel Fly Button"] = "Nút Hủy bay (chỉ hiện khi bay qua đảo)",
	["Allow Fast Teleport"] = "Dùng nút về nhà để di chuyển nhanh hơn",
	["Bring Mob Count"] = "Số quái cần gom (chỉnh số)", ["Pull To Open Spot"] = "Kéo quái ra chỗ trống", ["Bring Mob"] = "Gom quái",
	["Kill Gathered Before Quest"] = "Đánh hết quái đã gom rồi mới nhận nhiệm vụ / đánh boss", ["Pull Only Free Mobs"] = "Chỉ kéo quái không bị kéo về nơi spawn", ["Rotate Quest NPCs"] = "Xoay vòng nhận nhiệm vụ ở các NPC (Bones / Katakuri / chim)",
	["Auto Farm 600 Mastery Melee"] = "Tự farm 600 thông thạo võ đã mua", ["Auto Farm 600 Mastery Sword"] = "Tự farm 600 thông thạo kiếm trong kho",
	-- Farm
	["Distance Farm Aura"] = "Khoảng cách farm Aura", ["Ignore Summon and Attack Katakuri"] = "Bỏ triệu hồi và đánh Katakuri",
	["Ignore Summon and Attack Tyrant of the sky"] = "Bỏ triệu hồi và đánh Tyrant of the Skies",
	["Tyrant Force Break Vases"] = "Ép đập bình Tyrant (kể cả khi chưa đọc được 4 mắt)",
	["Accept Quest Once"] = "Làm xong nhiệm vụ mới nhận nhiệm vụ khác", ["Auto Quest"] = "Tự nhận nhiệm vụ [Katakuri/Bone/Tyrant]", ["Start Farm"] = "Bắt đầu farm",
	["Auto Secret Quest"] = "Tự làm nhiệm vụ bí mật", ["Auto Secret Quest Side"] = "Tự làm nhiệm vụ bí mật (lẻ)",
	["Auto Secret Quest Boss"] = "Tự làm nhiệm vụ bí mật (boss)", ["Auto Attack Secret Boss"] = "Tự động đánh boss bí mật",
	["Auto Eat Fruit To Do Quest"] = "Tự ăn Trái",
	-- Vật phẩm
	["Auto Trade Bone"] = "Tự đổi xương", ["Auto Buy Legendary Sword"] = "Tự mua kiếm huyền thoại", ["Auto Buy Haki Color"] = "Tự mua màu Haki",
	["Auto Get Rainbow Haki"] = "Tự lấy Rainbow Haki", ["Auto Soul Guitar"] = "Tự lấy Soul Guitar", ["Auto Yama"] = "Tự lấy Yama",
	["Auto Tushita"] = "Tự lấy Tushita", ["Auto CDK"] = "Tự lấy CDK", ["Auto TTK"] = "Tự lấy TTK", ["Auto Saber"] = "Tự lấy Saber",
	["Auto Craft Item Shark Anchor"] = "Tự chế tạo Shark Anchor",
	-- LocalPlayer
	["Language"] = "Language (rejoin to apply)", ["Event Fly To Island"] = "Tự bay ra đảo khi có thông báo",
}) do DISPLAY[k] = v end
-- Nguyên liệu theo từng sea (ghi theo trí nhớ về game, sai thì sửa ở đây). Không nhận ra sea thì hiện đủ hết.
local MATERIALS_BY_SEA = {
	[2753915549] = { "Magma Ore", "Fish Tail", "Scrap Metal", "Leather", "Angel Wings" }, -- Sea 1
	[4442272183] = { "Scrap Metal", "Leather", "Magma Ore", "Radioactive Material", "Mystic Droplet", "Vampire Fangs" }, -- Sea 2
	[7449423635] = { "Scrap Metal", "Leather", "Fish Tail", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Mini Tusk", "Demonic Wisp" }, -- Sea 3
}
local MATERIALS_ALL = { "Magma Ore", "Fish Tail", "Scrap Metal", "Leather", "Angel Wings", "Mystic Droplet", "Radioactive Material",
	"Vampire Fangs", "Demonic Wisp", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Mini Tusk" }
local OPTION_VI = { Off = "Tắt (không đánh boss)", ["Blox Fruit"] = "Trái (Blox Fruit)", Gun = "Súng (Gun)", Level = "Theo cấp (Level)", Katakuri = "Katakuri (Cake Land)", Bones = "Bones (Haunted Castle)", ["Tyrant of the Skies"] = "Tyrant of the Skies (Tiki)",
	["Level Farm"] = "Farm cấp độ", ["Farm Bones"] = "Farm xương", ["Farm Katakuri"] = "Farm Katakuri",
	["Farm Tyrant of the Skies"] = "Farm Tyrant of the Skies", ["Farm Dough King"] = "Farm Dough King", ["Farm Boss"] = "Farm boss đã chọn", ["Aura Farm"] = "Farm Aura" } -- chữ hiển thị tiếng Việt cho ô chọn vũ khí Mastery
local VN_TEXT = { -- bảng dịch tên tuỳ chọn (key cấu hình -> tiếng Việt)
	["ESP Boss"] = "ESP boss",
	["% Health Player"] = "% máu người chơi",
	["Account Buy Chip"] = "Tài khoản mua chip",
	["Account Pick Slot Raid"] = "Tài khoản chọn vị trí Raid",
	["Account Start Dungeon"] = "Tài khoản bắt đầu hầm ngục",
	["Aim Soru Body"] = "Ngắm vào người khi dùng Soru",
	["Aimbot Skill"] = "Ngắm kỹ năng",
	["Allow Attack Players"] = "Cho phép đánh người chơi",
	["Allow Fast Teleport"] = "Cho phép dịch chuyển nhanh",
	["Any"] = "Tất cả khu vực",
	["Attack By DragonStorm"] = "Đánh bằng Dragonstorm",
	["Attack By Soul Guitar"] = "Đánh bằng Soul Guitar",
	["Attack Darkbeard"] = "Đánh Darkbeard",
	["Attack Dough King"] = "Đánh Dough King",
	["Attack Law"] = "Đánh Law",
	["Attack M1 Fruits"] = "Đánh thường dùng trái",
	["Attack Multi Segments Leviathan"] = "Tấn công nhiều đoạn Leviathan",
	["Attack Enemies"] = "Tự đánh quái trong tầm (Attack Enemies)",
	["Attack without animation"] = "Đánh không animation",
	["Attack Rip Indra"] = "Đánh Rip Indra",
	["Attack Soul Reaper"] = "Đánh Soul Reaper",
	["Auto Accept Boss Quest"] = "Tự nhận nhiệm vụ boss",
	["Auto Accept Quest Fishing"] = "Tự nhận nhiệm vụ câu cá",
	["Auto Accept Quest Level"] = "Tự nhận nhiệm vụ cấp độ",
	["Auto Active Race With Host"] = "Tự kích hoạt chủng tộc cùng chủ phòng",
	["Auto Aimbot"] = "Tự ngắm",
	["Auto Aimbot Gun"] = "Tự ngắm bằng súng",
	["Auto Attack All Mob and Boss"] = "Tự đánh toàn bộ quái và boss",
	["Auto Attack Dungeon"] = "Tự đánh boss hầm ngục",
	["Auto Attack Leviathan"] = "Tự đánh Leviathan",
	["Auto Awake Fruit"] = "Tự thức tỉnh trái",
	["Auto Awakened Bosses"] = "Tự đánh boss thức tỉnh",
	["Auto Bartilo Quest"] = "Tự làm nhiệm vụ Bartilo",
	["Auto Buy Bait"] = "Tự mua mồi",
	["Auto Buy Boat Beast Hunter"] = "Tự mua thuyền Beast Hunter",
	["Auto Buy Chip and Attack Law"] = "Tự mua chip và đánh Law",
	["Auto Buy Gear"] = "Tự mua Gear",
	["Auto Buy Gear Draco"] = "Tự mua Gear Draco",
	["Auto Buy Haki Color"] = "Tự mua màu Haki",
	["Auto Buy Legendary Sword"] = "Tự mua kiếm huyền thoại",
	["Auto Buy Selected Boat"] = "Tự mua thuyền đã chọn",
	["Auto Buy Spy"] = "Tự mua Spy",
	["Auto CDK"] = "Tự lấy CDK",
	["Auto Castle Raid"] = "Tự đánh Castle Raid",
	["Auto Change Dragonstorm When Kill Boat"] = "Tự đổi Dragonstorm khi hạ thuyền",
	["Auto Change Dragonstorm With Skull Guitar"] = "Tự đổi Dragonstorm sang Skull Guitar",
	["Auto Chest"] = "Tự nhặt rương",
	["Auto Chest Hop"] = "Nhặt rương và đổi server",
	["Auto Choose Gear Draco"] = "Tự chọn Gear Draco",
	["Auto Choose Gears"] = "Tự chọn Gear",
	["Auto Citizen Quest"] = "Tự làm nhiệm vụ Citizen",
	["Auto Collect Azure Ember"] = "Tự nhặt Azure Ember",
	["Auto Collect Berry"] = "Tự nhặt Berry",
	["Auto Collect Soul Ember"] = "Tự nhặt Soul Ember",
	["Auto Complete Angler Quest"] = "Tự hoàn thành nhiệm vụ Angler",
	["Auto Craft Item Shark Anchor"] = "Tự chế Shark Anchor",
	["Auto Craft Potions"] = "Tự chế thuốc",
	["Auto Craft Rings"] = "Tự chế nhẫn",
	["Auto Craft Rod"] = "Tự chế cần câu",
	["Auto Crafting Volcanic Magnet"] = "Tự chế Volcanic Magnet",
	["Auto Dark Blade V2"] = "Tự lấy Dark Blade V2",
	["Auto Dark Blade V3"] = "Tự lấy Dark Blade V3",
	["Auto Death Step"] = "Tự lấy Death Step",
	["Auto Deliver Leviathan Heart"] = "Tự giao tim Leviathan",
	["Auto Destroy IDK"] = "Tự phá IDK",
	["Auto Dodge Skill Mobs"] = "Tự né kỹ năng quái",
	["Auto Dodge Skill Seabeast"] = "Tự né kỹ năng Sea Beast",
	["Auto Dodge Skill Terrorshark"] = "Tự né kỹ năng Terror Shark",
	["Auto Dragon Talon"] = "Tự lấy Dragon Talon",
	["Auto Dressrosa Quest"] = "Tự làm nhiệm vụ Dressrosa",
	["Auto Eat Fruit To Do Quest"] = "Tự ăn trái để làm nhiệm vụ",
	["Auto Electric Claw"] = "Tự lấy Electric Claw",
	["Auto Elite Hunter"] = "Tự săn Elite",
	["Auto Enter Sea Event"] = "Tự vào sự kiện biển",
	["M1 Click"] = "Đánh thường M1 bằng click chuột (click màn hình)",
	["Auto Click"] = "Tự động click khi cầm vũ khí",
	["M1 Continuous"] = "M1 đánh liên tục (mỗi khung hình khi có quái)",
	["M1 No Click"] = "Đánh thường M1 (không click màn hình)",
	["Auto Equip Selected Weapon"] = "Tự cầm vũ khí đã chọn",
	["Keep Weapon Equipped"] = "Hết quái vẫn cầm vũ khí",
	["Auto Event Prehistoric Island"] = "Tự làm sự kiện đảo tiền sử",
	["Auto Farm Ken"] = "Tự farm Ken",
	["Auto Farm Law Boss"] = "Tự farm boss Law",
	["Auto Find Fruit"] = "Tự tìm trái",
	["Auto Find Kitsune Island"] = "Tự tìm đảo Kitsune",
	["Auto Find Leviathan"] = "Tự tìm Leviathan",
	["Auto Find Leviathan Gate"] = "Tự tìm cổng Leviathan",
	["Auto Find Mirage"] = "Tự tìm đảo ảo ảnh",
	["Auto Find Prehistoric Island"] = "Tự tìm đảo tiền sử",
	["Auto Finish Train Draco Quest"] = "Tự hoàn thành nhiệm vụ huấn luyện Draco",
	["Auto Finish Train Quest"] = "Tự hoàn thành nhiệm vụ huấn luyện",
	["Auto Fire Shoot Heart Leviathan"] = "Tự bắn trái tim Leviathan",
	["Auto Fish Slap Minigame"] = "Tự chơi minigame Slap khi câu",
	["Auto Fishing"] = "Tự câu cá",
	["Auto Get Cyborg"] = "Tự lấy chủng tộc Cyborg",
	["Auto Get Cyborg Hop Collect Chest"] = "Lấy Cyborg: đổi server nhặt rương",
	["Auto Get Fully Cyborg"] = "Tự lấy Cyborg đầy đủ",
	["Auto Get Ghoul"] = "Tự lấy chủng tộc Ghoul",
	["Auto Get Rainbow Haki"] = "Tự lấy Rainbow Haki",
	["Auto Godhuman"] = "Tự lấy Godhuman",
	["Auto Ignite Hydra Torches"] = "Tự đốt đuốc Hydra",
	["Auto Join Dungeon"] = "Tự vào hầm ngục",
	["Auto Ken V2 Quest"] = "Tự làm nhiệm vụ Ken V2",
	["Auto Kill Player V4"] = "Tự hạ người chơi V4",
	["Auto Kitsune Statue"] = "Tự làm tượng Kitsune",
	["Auto Load Script"] = "Tự chạy lại script khi đổi server",
	["Auto Midnight Blade"] = "Tự lấy Midnight Blade",
	["Auto Multi Raid"] = "Tự Raid nhiều lần",
	["Auto Open Leviathan Gate"] = "Tự mở cổng Leviathan",
	["Auto Pick Card Dungeon"] = "Tự chọn thẻ hầm ngục",
	["Auto Pirate Raid"] = "Tự đánh Pirate Raid",
	["Auto Pull Lever"] = "Tự kéo cần gạt",
	["Auto Quest (Katakuri/Bone/Tyrant)"] = "Tự làm nhiệm vụ (Katakuri/Bone/Tyrant)",
	["Auto Quest Dojo Trainer"] = "Tự làm nhiệm vụ huấn luyện Dojo",
	["Auto Quest Dragon Hunter"] = "Tự làm nhiệm vụ Dragon Hunter",
	["Auto Quest [Katakuri/Bone/Tyrant]"] = "Tự làm nhiệm vụ Katakuri xương Tyrant",
	["Auto Raid"] = "Tự làm Raid",
	["Auto Random Bone"] = "Tự quay xương",
	["Auto Random Rings"] = "Tự quay nhẫn",
	["Auto Reconnect Dungeon"] = "Tự kết nối lại hầm ngục",
	["Auto Relic Event"] = "Tự làm sự kiện Relic",
	["Auto Rengoku"] = "Tự lấy Rengoku",
	["Auto Repair Ur Ship"] = "Tự sửa thuyền",
	["Auto Reset Character"] = "Tự reset nhân vật",
	["Auto SGT"] = "Tự lấy SGT",
	["Auto Saber"] = "Tự lấy Saber",
	["Auto Sea Event"] = "Tự làm sự kiện biển",
	["Auto Sea Event With Friend"] = "Tự làm sự kiện biển cùng bạn",
	["Auto Secret Quest"] = "Tự làm nhiệm vụ bí ẩn",
	["Auto Secret Quest Boss"] = "Tự làm nhiệm vụ bí ẩn boss",
	["Auto Secret Quest Side"] = "Tự làm nhiệm vụ bí ẩn phụ",
	["Auto Select Buff"] = "Tự chọn buff",
	["Auto Sell Fishing"] = "Tự bán cá",
	["Auto Sharkman Karate"] = "Tự lấy Sharkman Karate",
	["Auto Sharkman Master"] = "Tự làm nhiệm vụ Sharkman Master",
	["Auto Slap Battle"] = "Tự chơi Slap Battle",
	["Auto Soul Guitar"] = "Tự lấy Soul Guitar",
	["Auto Spawn Kitsune Island"] = "Tự gọi đảo Kitsune",
	["Auto Start Leviathan"] = "Tự bắt đầu Leviathan",
	["Auto Start Raid"] = "Tự bắt đầu Raid",
	["Auto Stats"] = "Tự cộng chỉ số",
	["Auto Store Fruit"] = "Tự cất trái",
	["Auto Summon Rip Indra"] = "Tự triệu hồi Rip Indra",
	["Auto Summon Soul Ember"] = "Tự triệu hồi Soul Ember",
	["Auto Superhuman"] = "Tự lấy Superhuman",
	["Auto TP Dungeon Hub"] = "Tự teleport về sảnh hầm ngục",
	["Auto TTK"] = "Tự lấy TTK",
	["Auto Teleport To Door"] = "Tự dịch chuyển tới cửa",
	["Auto Touch Pad Haki"] = "Tự chạm bục Haki",
	["Auto Trade Azure Ember"] = "Tự đổi Azure Ember",
	["Auto Trade Bone"] = "Tự đổi xương",
	["Auto Trade Spy"] = "Tự đổi với Spy",
	["Auto Translate"] = "Tự động dịch",
	["Auto Trial"] = "Tự làm Trial",
	["Auto Trial Draco"] = "Tự làm Trial Draco",
	["Auto Turn On Buso"] = "Tự bật Buso",
	["Auto Turn On Observation"] = "Tự bật Observation (Ken)",
	["Auto Use Buso"] = "Tự dùng Buso", ["Auto Use Ken"] = "Tự dùng Ken",
	["Auto Turn On PvP"] = "Tự bật PvP",
	["Auto Turn On V3"] = "Tự bật V3",
	["Auto Turn On V3 Near Door"] = "Tự bật V3 gần cửa",
	["Auto Turn On V4"] = "Tự bật V4",
	["Auto Tushita"] = "Tự lấy Tushita",
	["Auto Tween Speed"] = "Tự chỉnh tốc độ bay",
	["Auto Tween To Event Fishing Spot"] = "Tự bay tới điểm câu cá sự kiện",
	["Auto UP Observation V2"] = "Tự nâng Observation V2",
	["Auto Unstore Fruit"] = "Tự lấy trái ra khỏi kho",
	["Auto Upgrade Gun Inventory"] = "Tự nâng cấp súng trong kho",
	["Auto Upgrade Race V2-V3"] = "Tự nâng chủng tộc V2-V3",
	["Auto Upgrade Race V2-V3 Draco"] = "Tự nâng Draco V2-V3",
	["Auto Upgrade Sword Inventory"] = "Tự nâng cấp kiếm trong kho",
	["Auto Use Potions"] = "Tự dùng thuốc",
	["Auto Use Rod Skill"] = "Tự dùng kỹ năng cần câu",
	["Auto Yama"] = "Tự lấy Yama",
	["Auto Yoru Mini"] = "Tự lấy Yoru mini",
	["Auto Yoru Mini (Hop Server)"] = "Tự lấy Yoru mini (đổi server)",
	["Auto Zou Quest"] = "Tự làm nhiệm vụ Zou",
	["Auto rejoin Disconnect"] = "Tự vào lại khi bị ngắt kết nối",
	["Awakened Boss Hop"] = "Đổi server tìm boss thức tỉnh",
	["Awakened Boss Mode"] = "Chế độ boss thức tỉnh",
	["Black Screen"] = "Màn hình đen",
	["Blox Fruit"] = "Trái ác quỷ",
	["Boat Repair Health"] = "Máu thuyền để sửa",
	["Boat Repair No Sea Event"] = "Sửa thuyền khi không có sự kiện biển",
	["Boost Fps"] = "Tăng FPS",
	["Bring Mob"] = "Gom quái",
	["Bring Mob Count"] = "Số quái gom", ["Pull To Open Spot"] = "Kéo quái ra chỗ trống",
	["Buy Blox Fruit Sniper Shop"] = "Mua trái ở shop Sniper",
	["Change JumpPower"] = "Đổi sức nhảy",
	["Change Size Reel"] = "Đổi kích thước thanh cuộn",
	["Change Speed Boat"] = "Đổi tốc độ thuyền",
	["Change WalkSpeed"] = "Đổi tốc độ chạy",
	["Chest Fly Speed"] = "Tốc độ bay tới rương (mặc định 200)",
	["Clear Map"] = "Ẩn đá trên map",
	["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = "Nhặt rương khi server có God's Chalice hoặc Fist of Darkness",
	["Craft All Haki Skins"] = "Chế tất cả skin Haki",
	["Damage Aura"] = "Sát thương xung quanh",
	["Defense"] = "Phòng thủ",
	["Destroy Rocks"] = "Phá đá",
	["Distance Farm Aura"] = "Khoảng cách farm aura",
	["Distance Teleport Y"] = "Khoảng cách dịch chuyển Y",
	["Distance X"] = "Khoảng cách X",
	["Distance Y"] = "Khoảng cách Y",
	["Distance Z"] = "Khoảng cách Z",
	["Dodge Cooldown"] = "Hồi chiêu né",
	["Dodge Distance"] = "Khoảng cách né",
	["Dodge No CD"] = "Né không hồi chiêu",
	["Dodge Range"] = "Tầm né",
	["Dojo Continuous Sailing"] = "Dojo: đi thuyền liên tục",
	["Double Attack"] = "Đánh đôi",
	["Double Damage (Blox Fruit)"] = "Gây đôi sát thương với trái",
	["Draco Train Mode"] = "Chế độ luyện Draco",
	["Draco V3 Terror Skill"] = "Kỹ năng Terror Draco V3",
	["Draco V3 Terror Weapon"] = "Vũ khí Terror Draco V3",
	["Dragon"] = "Rồng",
	["Drive Boat To Hydra"] = "Lái thuyền tới Hydra",
	["Drive Boat To Tiki"] = "Lái thuyền tới Tiki",
	["Drop Fruit When Inv Full"] = "Thả trái khi kho đầy",
	["ESP Berry"] = "ESP Berry",
	["ESP Chest"] = "ESP rương",
	["ESP Fruit"] = "ESP trái ác quỷ",
	["ESP Gear"] = "ESP Gear",
	["ESP Island"] = "ESP đảo",
	["ESP Monster"] = "ESP quái",
	["ESP Player"] = "ESP người chơi",
	["ESP Sea"] = "ESP biển",
	["Eat Fruit Name"] = "Tên trái cần ăn",
	["Escape Dungeon Skills"] = "Thoát kỹ năng hầm ngục",
	["Escape Rough Sea"] = "Thoát biển gió",
	["Escape Sea Beast"] = "Thoát Sea Beast",
	["Escape Terror Shark"] = "Thoát Terror Shark",
	["Escape Tyrant Skills"] = "Thoát kỹ năng Tyrant",
	["Event Notifications"] = "Thông báo sự kiện",
	["Farm At One Spot"] = "Farm đứng một chỗ",
	["Farm Multi Spots"] = "Farm nhiều bãi quái (Bones / Katakuri / Chim)",
	["Farm Elite Indra"] = "Farm Elite Indra",
	["Farm Level Quest Fly"] = "Bay khi farm theo cấp độ và nhiệm vụ",
	["Farm Observation Hop Delay"] = "Thời gian chờ đổi server khi farm Observation",
	["Farm Observation [ Hop Server ]"] = "Farm Observation [Đổi server]",
	["Farm Repeatedly"] = "Farm liên tục",
	["Fast Attack"] = "Đánh nhanh",
	["Fast Kill Aura Dragon Storm (RISK)"] = "Hạ quái cực nhanh bằng Dragonstorm RISK",
	["FastTween (risk)"] = "Bay nhanh (RISK)",
	["FastTween Speed"] = "Tốc độ bay (mặc định 200)",
	["FastTweenBoat (risk)"] = "Thuyền bay nhanh (RISK)",
	["FastTweenBoat Speed"] = "Tốc độ thuyền bay nhanh",
	["Find Chest Farm Darkbeard"] = "Tìm rương để farm Darkbeard",
	["Fix Lag"] = "Giảm lag",
	["Fly"] = "Bay",
	["Fly Boat"] = "Thuyền bay",
	["Fly Height"] = "Độ cao bay",
	["Fruit"] = "Trái ác quỷ",
	["Fruit Max Distance"] = "Khoảng cách tối đa tới trái",
	["Fruit Price"] = "Giá trái",
	["Fruit Webhook URL"] = "Link Webhook trái",
	["Full Bright"] = "Sáng toàn bản đồ",
	["No Fog"] = "Không có sương mù (No Fog)",
	["Fully Event Prehistoric Island"] = "Làm đủ sự kiện đảo tiền sử",
	["Fully Trial Draco"] = "Làm đủ Trial Draco",
	["Get Fruit In Inventory Low Beli"] = "Lấy trái trong kho khi ít Beli",
	["Gun"] = "Súng",
	["Health %"] = "Ngưỡng phần trăm máu",
	["Hold C"] = "Giữ phím C",
	["Hold V"] = "Giữ phím V",
	["Hold X"] = "Giữ phím X",
	["Hold Z"] = "Giữ phím Z",
	["Holding Skill"] = "Đang giữ kỹ năng",
	["Hop Farm Elite Indra"] = "Đổi server farm Elite Indra",
	["Hop Farm Soul Reaper"] = "Đổi server farm Soul Reaper",
	["Hop Find Berry"] = "Đổi server tìm Berry",
	["Hop Find Darkbeard"] = "Đổi server tìm Darkbeard",
	["Hop Find Dough King"] = "Đổi server tìm Dough King",
	["Hop Find Less Eyes for Tyrant"] = "Tìm server Tyrant có ít mắt hơn",
	["Hop Find Pirate Raid"] = "Đổi server tìm Pirate Raid",
	["Hop Server Elite Hunter"] = "Đổi server săn Elite",
	["Hop Server Find Boss"] = "Đổi server tìm boss",
	["Hop Server Get Ghoul"] = "Đổi server lấy Ghoul",
	["Hop Server Kitsune Island"] = "Đổi server tìm đảo Kitsune",
	["Hop Server Region"] = "Vùng server",
	["Hop Server When No Mob"] = "Đổi server khi hết quái",
	["Hop Server [ Haki color or Legendary Sword]"] = "Đổi server [màu Haki hoặc kiếm huyền thoại]",
	["Hop Server [Trial Or Pull Lever]"] = "Đổi server [Trial hoặc kéo cần gạt]",
	["Hop Sever Raid"] = "Đổi server để Raid",
	["Ignore Craft Volcanic Magnet"] = "Bỏ qua chế Volcanic Magnet",
	["Ignore Craft Volcanic Magnet Draco"] = "Bỏ qua chế Volcanic Magnet (Draco)",
	["Ignore Ship Raid Sea 2"] = "Bỏ qua Ship Raid Sea 2",
	["Ignore Summon and Attack Katakuri"] = "Bỏ qua triệu hồi và đánh Katakuri",
	["Ignore Summon and Attack Tyrant of the sky"] = "Bỏ qua triệu hồi và đánh Tyrant of the Skies",
	["Inf Geppo"] = "Geppo vô hạn",
	["Inf Soru"] = "Soru vô hạn",
	["Input JumpPower"] = "Sức nhảy",
	["Input WalkSpeed"] = "Tốc độ chạy",
	["Instant Collect Fruit (RISK)"] = "Nhặt trái tức thì (RISK)",
	["Instant Kill Boss Dungeon (RISK)"] = "Hạ boss hầm ngục tức thì RISK",
	["Instant Kill Relic Golem"] = "Hạ Relic Golem tức thì",
	["Instant Teleport To Hub After Result"] = "Teleport tức thì về sảnh sau khi xong",
	["InstantKill Island 4-5 Raid"] = "Hạ tức thì đảo 4-5 Raid",
	["Interface Theme"] = "Giao diện",
	["Item Notifications"] = "Thông báo vật phẩm",
	["Job Id"] = "Job ID server",
	["Just Use Skill when Player Active Ken"] = "Chỉ dùng kỹ năng khi đối thủ bật Ken",
	["Kill All Boss"] = "Hạ tất cả boss",
	["Kill At"] = "Hạ ở khoảng cách",
	["Kill Aura Only Raid And Volcano"] = "Chỉ dùng kill aura ở raid và núi lửa",
	["Kill Aura With DragonStorm"] = "Hạ quái bằng Dragonstorm",
	["Kill Boss"] = "Hạ boss",
	["Kill Selected Boss"] = "Hạ boss đã chọn",
	["Kill players When complete Trial"] = "Hạ người chơi khi xong Trial",
	["Language"] = "Ngôn ngữ",
	["Left"] = "Bên trái",
	["Levi Find Direction"] = "Hướng tìm Leviathan",
	["Leviathan Fly Height"] = "Độ cao bay ở Leviathan",
	["Leviathan Heart Destination"] = "Đích giao tim Leviathan",
	["Logo Draggable"] = "Cho phép kéo logo",
	["Logo Glow"] = "Logo phát sáng",
	["Logo Position"] = "Vị trí logo",
	["Logo Size"] = "Kích thước logo",
	["Logo Spin"] = "Logo xoay",
	["Max Missing Tyrant Eyes"] = "Số mắt Tyrant còn thiếu tối đa",
	["Melee"] = "Cận chiến",
	["Menu Keybind"] = "Phím mở menu",
	["Menu Offset X"] = "Lệch menu theo X",
	["Menu Offset Y"] = "Lệch menu theo Y",
	["Menu Position"] = "Vị trí menu",
	["Menu Scale"] = "Tỉ lệ menu (%)",
	["Min Player Join Dungeon"] = "Số người chơi tối thiểu để vào hầm ngục",
	["Mirage Fly Height"] = "Độ cao bay ở đảo ảo ảnh",
	["Mob Aura"] = "Đánh quái xung quanh",
	["Multi Find Leviathan"] = "Tìm Leviathan nhiều lần",
	["Multi Trial"] = "Trial nhiều lần",
	["No Fishing Animations"] = "Tắt animation câu cá",
	["No Frog"] = "Không ếch",
	["Noclip"] = "Xuyên tường",
	["Noti Profile"] = "Thông báo hồ sơ",
	["Omega"] = "Omega",
	["Only Farm Ship Brigade"] = "Chỉ farm Ship Brigade",
	["Party Dungeon Enabled"] = "Bật party dungeon",
	["Party Dungeon Host"] = "Chủ party dungeon",
	["Party Dungeon Members"] = "Thành viên party dungeon",
	["Ping Discord"] = "Tag Discord",
	["Protect Boat"] = "Bảo vệ thuyền",
	["Protect Height"] = "Độ cao bảo vệ",
	["Raid Chip"] = "Chip Raid",
	["Random Devil Fruit"] = "Quay trái ngẫu nhiên",
	["Random Hop No Web"] = "Đổi server ngẫu nhiên không qua web",
	["Remove Notifications"] = "Tắt thông báo của game",
	["Reset Character Buy Boat"] = "Reset nhân vật để mua thuyền",
	["Right"] = "Bên phải",
	["Script File"] = "Tên file script",
	["Script URL"] = "Link script (URL)",
	["Sea Event Fly Height"] = "Độ cao bay ở sự kiện biển",
	["Sea Level Distance"] = "Khoảng cách theo cấp biển",
	["Select Boat"] = "Chọn thuyền",
	["Select Boss"] = "Boss (đánh + triệu hồi)",
	["Summon Boss Now"] = "Triệu hồi boss (bấm 1 lần)",
	["Reaccept Quest After Done"] = "Xong nhiệm vụ bay về NPC nhận lại",
	["Select Fishing Rod to Craft"] = "Chọn cần câu để chế",
	["Select Gear V4"] = "Chọn Gear V4",
	["Select Mastery Weapon"] = "Chọn vũ khí thông thạo",
	["Mastery Farm Spot"] = "Nơi farm thông thạo",
	["Select Material"] = "Chọn nguyên liệu",
	["Select Method Farm"] = "Chọn cách farm",
	["Select Sea Events"] = "Chọn sự kiện biển",
	["Select Sea Level"] = "Chọn cấp độ biển",
	["Select Skills Blox Fruit"] = "Chọn kỹ năng trái ác quỷ",
	["Select Skills Gun"] = "Chọn kỹ năng súng",
	["Select Skills Melee"] = "Chọn kỹ năng cận chiến",
	["Select Skills Sword"] = "Chọn kỹ năng kiếm",
	["Select Stats"] = "Chọn chỉ số",
	["Select Weapon"] = "Chọn vũ khí",
	["Spam Join"] = "Spam tham gia hầm ngục",
	["Speed Boat Auto Drive"] = "Tốc độ thuyền tự lái",
	["Stack Train With Trial Race"] = "Vừa luyện vừa làm Trial chủng tộc",
	["Start Craft Haki Skin"] = "Bắt đầu chế skin Haki",
	["Stat Melee"] = "Cộng chỉ số cận chiến",
	["Summon Darkbeard"] = "Triệu hồi Darkbeard",
	["Summon Dough King"] = "Triệu hồi Dough King",
	["Summon Law"] = "Triệu hồi Law",
	["Summon Selected Boss"] = "Triệu hồi boss đã chọn",
	["Summon Soul Reaper"] = "Triệu hồi Soul Reaper",
	["Sword"] = "Kiếm",
	["Teleport Boat Other CFrame if Rough Sea"] = "Dịch chuyển thuyền sang chỗ khác khi biển động",
	["Teleport Acient Clock"] = "Dịch chuyển tới Ancient Clock (đồng hồ cổ đại)",
	["Teleport Frozen Dimension"] = "Dịch chuyển tới Frozen Dimension",
	["Teleport Player"] = "Dịch chuyển tới người chơi",
	["Teleport To Blue Gear"] = "Bay tới Gear (Blue Gear)", ["Look At Moon"] = "Nhìn trăng", ["Turn On Race"] = "Bật tộc",
	["Teleport To Fruit"] = "Bay tới trái",
	["Teleport To Fruit Natural Only"] = "Chỉ bay tới trái tự nhiên",
	["Teleport To Fruit [ Hop Server ]"] = "Bay tới trái [Đổi server]",
	["Teleport To Kitsune Island"] = "Dịch chuyển tới đảo Kitsune",
	["Teleport To Mirage"] = "Dịch chuyển tới đảo ảo ảnh",
	["Teleport Y"] = "Dịch chuyển theo trục Y",
	["Tiki"] = "Tiki",
	["Time Delay Kill"] = "Thời gian chờ hạ quái",
	["Time Hop Server"] = "Thời gian đổi server",
	["Tween Boat To Frozen Dimension"] = "Bay thuyền tới Frozen Dimension",
	["Tween Safe if have Items"] = "Bay an toàn khi đang có vật phẩm",
	["Tween Until Have Sea Event"] = "Tween cho tới khi có sự kiện biển",
	["Use Cannon to Break Vases"] = "Dùng pháo phá bình",
	["Use Click M1 Fruit For Sea Event"] = "Dùng click M1 với trái cho sự kiện biển",
	["Use Click M1 Fruit Leviathan"] = "Dùng click M1 với trái cho Leviathan",
	["Use Click M1 Skull Guitar For Sea Event"] = "Dùng click M1 với Skull Guitar cho sự kiện biển",
	["Use Click M1 Skull Guitar Leviathan"] = "Dùng click M1 Skull Guitar với Leviathan",
	["Use DragonStorm Leviathan"] = "Dùng Dragonstorm với Leviathan",
	["Use Dragonstorm For Sea Event"] = "Dùng Dragonstorm cho sự kiện biển",
	["Use Home Point"] = "Use Home Point: dùng nút về nhà mặc định của game để rút ngắn quãng bay", ["Reset Character"] = "Reset Character: reset nhân vật sang khu vực gần mục tiêu nhất", ["Cancel Fly Button"] = "Nút Hủy bay (chỉ hiện khi bay qua đảo)",
	["Use Method Teleport"] = "Dùng cách dịch chuyển đã chọn",
	["Use Portal"] = "Use Portal: dùng cổng dịch chuyển của game để rút ngắn quãng bay",
	["Use Skill when Kill Player"] = "Dùng kỹ năng khi hạ người chơi",
	["Use Skills + M1"] = "Dùng kỹ năng và đánh thường",
	["Use Your Boat Beast Hunter"] = "Dùng thuyền Beast Hunter của bạn",
	["Use skill fast dont hold"] = "Dùng kỹ năng nhanh không giữ",
	["Value Collect Chest to Hop"] = "Số rương cần nhặt để đổi server",
	["Value Damage Multi Segments"] = "Sát thương mỗi đoạn",
	["Value Speed Boat"] = "Tốc độ thuyền",
	["Value Speed Fly Boat"] = "Tốc độ thuyền bay",
	["Values Azure Ember"] = "Số lượng Azure Ember",
	["Viking"] = "Viking",
	["Walk On Water"] = "Đi trên nước",
	["Webhook Destroy IDK"] = "Webhook khi phá IDK",
	["Webhook Find Fruit"] = "Webhook khi tìm thấy trái",
	["Webhook Find Leviathan"] = "Webhook khi tìm thấy Leviathan",
	["Webhook Find Mirage"] = "Webhook khi tìm thấy đảo ảo ảnh",
	["Webhook Find Prehistoric Island"] = "Webhook khi tìm thấy đảo tiền sử",
	["Webhook Fishing Catch"] = "Webhook khi câu được cá",
	["Webhook Random Fruit"] = "Webhook khi quay trái",
	["Webhook Store Fruit"] = "Webhook khi cất trái",
	["White Screen"] = "Màn hình trắng",
	["Will Back When over 10km"] = "Quay lại khi đi quá 10km",
}
local function trimKey(s) return (tostring(s):gsub("^%s+", ""):gsub("%s+$", "")) end
-- Tên hiển thị của 1 tuỳ chọn theo ngôn ngữ đang chọn (VI: DISPLAY > VN_TEXT > tên gốc; EN: tên gốc)
local function rowName(key)
	if isVI() then return DISPLAY[key] or VN_TEXT[key] or VN_TEXT[trimKey(key)] or key end
	return trimKey(key)
end
-- Khớp tên quái / boss: đúng tên, hoặc tên + hậu tố "[Lv. x]" / số (tránh "Swan" khớp nhầm "Swan Pirate", "Gorilla" khớp "Gorilla King")
local function bossNameIs(name, n)
	if name == n then return true end
	name, n = name:lower(), n:lower()
	if name:sub(1, #n) ~= n then return false end
	local rest = name:sub(#n + 1)
	return rest:match("^%s*$") ~= nil or rest:match("^%s*[%d%[%(]") ~= nil
end
local function TranslateText(text)
	return VN_TEXT[text] or VN_TEXT[trimKey(text)] or text
end
local OPTIONS = {
	["Select Method Farm"] = { "Farm Katakuri", "Level Farm", "Farm Bones", "Farm Tyrant of the Skies", "Aura Farm" },
	["Select Material"] = MATERIALS_BY_SEA[ENV.HalloweenPid()] or MATERIALS_ALL, -- chỉ liệt kê nguyên liệu có ở sea đang đứng
	["Select Mastery Weapon"] = { "Blox Fruit", "Gun" },
	["Mastery Farm Spot"] = { "Level", "Katakuri", "Bones", "Tyrant of the Skies" },
	["Raid Chip"] = { "Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough" },
	-- BẢN 20: danh sách chip Raid chỉ gồm trái đang có (kho / túi đồ). Chưa đọc được kho thì hiện đủ để khỏi mất lựa chọn.
	["Select Monster"] = ({ [2753915549] = { "Auto (by level)", "Bandit", "Monkey", "Gorilla", "Pirate", "Brute", "Desert Bandit", "Desert Officer", "Snow Bandit", "Snowman", "Chief Petty Officer", "Sky Bandit", "Dark Master", "Prisoner", "Dangerous Prisoner", "Toga Warrior", "Gladiator", "Military Soldier", "Military Spy", "Fishman Warrior", "Fishman Commando", "God's Guard", "Shanda", "Royal Squad", "Royal Soldier", "Galley Pirate", "Galley Captain" }, [4442272183] = { "Auto (by level)", "Raider", "Mercenary", "Swan Pirate", "Factory Staff", "Marine Lieutenant", "Marine Captain", "Zombie", "Vampire", "Snow Trooper", "Winter Warrior", "Lab Subordinate", "Horned Warrior", "Magma Ninja", "Lava Pirate", "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Arctic Warrior", "Snow Lurker", "Sea Soldier", "Water Fighter" }, [7449423635] = { "Auto (by level)", "Pirate Millionaire", "Pistol Billionaire", "Dragon Crew Warrior", "Dragon Crew Archer", "Female Islander", "Giant Islander", "Marine Commodore", "Marine Rear Admiral", "Fishman Raider", "Fishman Captain", "Forest Pirate", "Mythological Pirate", "Jungle Pirate", "Musketeer Pirate", "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy", "Peanut Scout", "Peanut President", "Ice Cream Chef", "Ice Cream Commander", "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker", "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief", "Candy Rebel", "Candy Pirate", "Snow Demon", "Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion", "Serpent Hunter", "Skull Slayer" } })[game.PlaceId] or { "Auto (by level)" },
	["Select Fruit Buy"] = { "Any", "Rocket", "Spin", "Blade", "Spring", "Bomb", "Smoke", "Spike", "Flame", "Ice", "Sand", "Dark", "Eagle", "Diamond", "Light", "Rubber", "Ghost", "Magma", "Quake", "Buddha", "Love", "Creation", "Spider", "Sound", "Phoenix", "Portal", "Rumble", "Pain", "Blizzard", "Gravity", "Mammoth", "T-Rex", "Dough", "Shadow", "Venom", "Control", "Spirit", "Dragon", "Leopard", "Kitsune", "Yeti" },
	["Attack Speed"] = { "Custom", "Slow", "Normal", "Fast", "Max", "Turbo" },
	["Menu Position"] = { "Center", "Top Left", "Top", "Top Right", "Bottom Left", "Bottom", "Bottom Right" },
	["Logo Position"] = { "Left", "Right", "Top", "Bottom" },
	["Select Weapon"] = { "Melee", "Blox Fruit", "Sword", "Gun" },
	["Select Sea Level"] = { "1", "2", "3", "4", "5", "6" },
	["Select Boss"] = { "Off", "Cake Prince", "Dough King", "Tyrant of the Skies" }, -- chỉ boss triệu hồi / xuất hiện theo farm (CakePrinceSpawner, Tyrant...)
	["Boss ESP List"] = { "Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral",
		"Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy", "Fajita", "Don Swan",
		"Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper", "Stone", "Island Empress",
		"Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma", "Cake Prince", "Dough King", "Rip Indra", "Soul Reaper",
		"Deandre", "Diablo", "Urban", "Tyrant of the Skies" },
	["Awakened Boss Mode"] = { "Farm Repeatedly", "Farm Once" },
	["Select Boat"] = { "Dinghy", "Sloop", "Beast Hunter", "Guardian", "Pirate Brigade", "Pirate Grand Brigade", "Marine Brigade", "Marine Grand Brigade" },
}
local UNIMPL = { -- tính năng chưa có code chạy: menu ghi chú "[chưa có]" để không bấm nhầm
	["Account Buy Chip"] = true,
	["Account Pick Slot Raid"] = true,
	["Account Start Dungeon"] = true,
	["Attack By DragonStorm"] = true,
	["Attack By Soul Guitar"] = true,
	["Attack Multi Segments Leviathan"] = true,
	["Auto Active Race With Host"] = true,
	["Auto Buy Bait"] = true,
	["Auto Buy Gear"] = true,
	["Auto Buy Gear Draco"] = true,
	["Auto Buy Spy"] = true,
	["Auto CDK"] = true,
	["Auto Choose Gear Draco"] = true,
	["Auto Choose Gears"] = true,
	["Auto Collect Azure Ember"] = true,
	["Auto Collect Soul Ember"] = true,
	["Auto Complete Angler Quest"] = true,
	["Auto Craft Item Shark Anchor"] = true,
	["Auto Craft Potions"] = true,
	["Auto Craft Rings"] = true,
	["Auto Craft Rod"] = true,
	["Auto Crafting Volcanic Magnet"] = true,
	["Auto Dark Blade V2"] = true,
	["Auto Dark Blade V3"] = true,
	["Auto Deliver Leviathan Heart"] = true,
	["Auto Destroy IDK"] = true,
	["Auto Dressrosa Quest"] = true,
	["Auto Event Prehistoric Island"] = true,
	["Auto Finish Train Draco Quest"] = true,
	["Auto Finish Train Quest"] = true,
	["Auto Fire Shoot Heart Leviathan"] = true,
	["Auto Fish Slap Minigame"] = true,
	["Auto Fishing"] = true,
	["Auto Get Cyborg Hop Collect Chest"] = true,
	["Auto Get Fully Cyborg"] = true,
	["Auto Get Rainbow Haki"] = true,
	["Auto Ignite Hydra Torches"] = true,
	["Auto Kitsune Statue"] = true,
	["Auto Midnight Blade"] = true,
	["Auto Pick Card Dungeon"] = true,
	["Auto Pull Lever"] = true,
	["Auto Quest Dojo Trainer"] = true,
	["Auto Quest Dragon Hunter"] = true,
	["Auto Random Rings"] = true,
	["Auto Reconnect Dungeon"] = true,
	["Auto Relic Event"] = true,
	["Auto Rengoku"] = true,
	["Auto Repair Ur Ship"] = true,
	["Auto Reset Character"] = true,
	["Auto SGT"] = true,
	["Auto Saber"] = true,
	["Auto Sea Event With Friend"] = true,
	["Auto Secret Quest"] = true,
	["Auto Secret Quest Boss"] = true,
	["Auto Secret Quest Side"] = true,
	["Auto Attack Secret Boss"] = true,
	["Auto Select Buff"] = true,
	["Auto Sell Fishing"] = true,
	["Auto Sharkman Master"] = true,
	["Auto Slap Battle"] = true,
	["Auto Soul Guitar"] = true,
	["Auto Spawn Kitsune Island"] = true,
	["Auto Start Leviathan"] = true,
	["Auto Summon Soul Ember"] = true,
	["Auto TTK"] = true,
	["Auto Teleport To Door"] = true,
	["Auto Touch Pad Haki"] = true,
	["Auto Trade Azure Ember"] = true,
	["Auto Trade Spy"] = true,
	["Auto Translate"] = true,
	["Auto Trial"] = true,
	["Auto Trial Draco"] = true,
	["Auto Turn On V3 Near Door"] = true,
	["Auto Tushita"] = true,
	["Auto Tween Speed"] = true,
	["Auto Tween To Event Fishing Spot"] = true,
	["Auto UP Observation V2"] = true,
	["Auto Upgrade Gun Inventory"] = true,
	["Auto Upgrade Race V2-V3"] = true,
	["Auto Upgrade Race V2-V3 Draco"] = true,
	["Auto Upgrade Sword Inventory"] = true,
	["Auto Use Potions"] = true,
	["Auto Use Rod Skill"] = true,
	["Auto Yama"] = true,
	["Auto Yoru Mini"] = true,
	["Auto Yoru Mini (Hop Server)"] = true,
	["Auto Zou Quest"] = true,
	["Boat Repair Health"] = true,
	["Boat Repair No Sea Event"] = true,
	["Change Size Reel"] = true,
	["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = true,
	["Craft All Haki Skins"] = true,
	["Destroy Rocks"] = true,
	["Dojo Continuous Sailing"] = true,
	["Draco Train Mode"] = true,
	["Draco V3 Terror Skill"] = true,
	["Draco V3 Terror Weapon"] = true,
	["Drive Boat To Hydra"] = true,
	["Drive Boat To Tiki"] = true,
	["Drop Fruit When Inv Full"] = true,
	["Escape Dungeon Skills"] = true,
	["Escape Rough Sea"] = true,
	["Escape Sea Beast"] = true,
	["Escape Terror Shark"] = true,
	["Escape Tyrant Skills"] = true,
	["Farm Observation Hop Delay"] = true,
	["Farm Observation [ Hop Server ]"] = true,
	["FastTweenBoat (risk)"] = true,
	["FastTweenBoat Speed"] = true,
	["Find Chest Farm Darkbeard"] = true,
	["Fully Event Prehistoric Island"] = true,
	["Fully Trial Draco"] = true,
	["Get Fruit In Inventory Low Beli"] = true,
	["Hop Find Berry"] = true,
	["Hop Find Less Eyes for Tyrant"] = true,
	["Hop Server Get Ghoul"] = true,
	["Hop Server Region"] = true,
	["Hop Server [ Haki color or Legendary Sword]"] = true,
	["Hop Server [Trial Or Pull Lever]"] = true,
	["Hop Sever Raid"] = true,
	["Ignore Craft Volcanic Magnet"] = true,
	["Ignore Craft Volcanic Magnet Draco"] = true,
	["Ignore Ship Raid Sea 2"] = true,
	["Inf Geppo"] = true,
	["Inf Soru"] = true,
	["Instant Kill Boss Dungeon (RISK)"] = true,
	["Instant Kill Relic Golem"] = true,
	["Instant Teleport To Hub After Result"] = true,
	["InstantKill Island 4-5 Raid"] = true,
	["Interface Theme"] = true,
	["Just Use Skill when Player Active Ken"] = true,
	["Kill At"] = true,
	["Kill players When complete Trial"] = true,
	["Levi Find Direction"] = true,
	["Leviathan Heart Destination"] = true,
	["Max Missing Tyrant Eyes"] = true,
	["Min Player Join Dungeon"] = true,
	["Multi Trial"] = true,
	["No Fishing Animations"] = true,
	["No Frog"] = true,
	["Noti Profile"] = true,
	["Party Dungeon Enabled"] = true,
	["Party Dungeon Host"] = true,
	["Party Dungeon Members"] = true,
	["Protect Boat"] = true,
	["Reset Character Buy Boat"] = true,
	["Select Fishing Rod to Craft"] = true,
	["Select Gear V4"] = true,
	["Select Sea Events"] = true,
	["Spam Join"] = true,
	["Stack Train With Trial Race"] = true,
	["Start Craft Haki Skin"] = true,
	["Teleport Boat Other CFrame if Rough Sea"] = true,
	["Teleport Player"] = true,
	["Time Hop Server"] = true,
	["Tween Boat To Frozen Dimension"] = true,
	["Use Cannon to Break Vases"] = true,
	["Use Method Teleport"] = true,
	["Use Your Boat Beast Hunter"] = true,
	["Value Damage Multi Segments"] = true,
	["Values Azure Ember"] = true,
	["Webhook Destroy IDK"] = true,
	["Webhook Find Prehistoric Island"] = true,
	["Webhook Fishing Catch"] = true,
	["Will Back When over 10km"] = true,
}
local function fireHook(key)
	local h = Hooks[key]
	if h then pcall(h) end
end
-- Tắt công tắc farm / boss / bay: dừng NGAY mọi chuyển động (huỷ vòng bay, gỡ lực đẩy, bỏ neo, đứng yên)
local function haltFarmMotion()
	local RTs = ENV.HalloweenRT
	if RTs then
		RTs.stopStamp = os.clock() -- mọi vòng bay bắt đầu TRƯỚC lúc này tự thoát
		RTs.flyBusy, RTs.bossSummoning, RTs.seaFighting = false, false, false
		RTs.resetSpot, RTs.travelSince, RTs.atSpawnSince = true, nil, nil
	end
	local ch = player.Character
	local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if not hrp then return end
	if not (cfg.Player or {})["Fly"] then
		for _, o in ipairs(hrp:GetChildren()) do
			if o:IsA("BodyVelocity") or o:IsA("BodyPosition") or o:IsA("BodyGyro") or o:IsA("BodyForce") or o:IsA("LinearVelocity")
				or o:IsA("AlignPosition") or o:IsA("AlignOrientation") or o:IsA("VectorForce") then o:Destroy() end
		end
	end
	if not (cfg.Movement or {})["Teleport Y"] then pcall(function() hrp.Anchored = false end) end
	if hum then hum.PlatformStand = false end
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
end
ENV.HalloweenHaltFarm = haltFarmMotion
local function addRow(card, section, key, value, rows)
	local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
	local rowLbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, -84, 1, 0))
	local function setRowText()
		local t = rowName(key) .. (UNIMPL[key] and (isVI() and "  [chưa có]" or "  [not available]") or "")
		rowLbl.Text = t
		rowLbl.TextWrapped = true -- xuống dòng thay vì cắt chữ thành "..."
		rowLbl.TextTruncate = Enum.TextTruncate.None
		rowLbl.TextYAlignment = Enum.TextYAlignment.Center
		rowLbl.TextSize = #t > 26 and 11 or 13
	end
	setRowText()
	langRefreshers[#langRefreshers + 1] = setRowText -- đổi ngôn ngữ thì nhãn đổi theo
	rows[#rows + 1] = { frame = row, name = (key .. " " .. (DISPLAY[key] or VN_TEXT[trimKey(key)] or "")):lower() } -- tìm được cả tên Việt lẫn Anh

	if type(value) == "boolean" then
		local sw = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(40, 20),
			Text = "", AutoButtonColor = false, BackgroundColor3 = value and C.orange or C.off,
		}, row)
		corner(sw, 10)
		local knob = new("Frame", {
			Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.new(1, 1, 1),
			Position = value and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3),
		}, sw)
		corner(knob, 7)
		local function paint(v)
			local info = TweenInfo.new(0.15)
			TweenService:Create(sw, info, { BackgroundColor3 = v and C.orange or C.off }):Play()
			TweenService:Create(knob, info, { Position = v and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) }):Play()
		end
		-- đăng ký để nơi khác (nút Dừng bay) tắt công tắc mà giao diện đổi theo
		ENV.HalloweenPaint = ENV.HalloweenPaint or {}
		local pk = section .. "|" .. key
		ENV.HalloweenPaint[pk] = ENV.HalloweenPaint[pk] or {}
		table.insert(ENV.HalloweenPaint[pk], function(v) if sw.Parent then paint(v) end end)
		sw.MouseButton1Click:Connect(function()
			local v = not cfg[section][key]
			cfg[section][key] = v
			fireHook(key)
			for _, pf in ipairs(ENV.HalloweenPaint[pk]) do pcall(pf, v) end -- đồng bộ công tắc cùng khoá hiện ở nhiều tab (vd. Summon Selected Boss ở Farm + Boss)
			-- tắt công tắc tự bay / farm / đánh boss: huỷ chuyến bay đang chạy ngay lập tức
			if not v and type(key) == "string" and (key:find("Farm") or key:find("Kill") or key:find("Attack") or key:find("Summon") or key == "Fly"
				or key:find("^Hop") or key:find("Elite") or key:find("Collect") or key:find("Chest") or key:find("Raid") or key:find("Find") or key:find("^Start") or key:find("Bring")) then
				pcall(haltFarmMotion)
				local RTs = ENV.HalloweenRT
				if RTs then
					RTs.stopStamp = os.clock()
					RTs.flyBusy, RTs.bossSummoning, RTs.resetSpot = false, false, true
				end
				if key == "Fly" and ENV.HalloweenStopFly then pcall(ENV.HalloweenStopFly) end
			end
		end)
	elseif section == "Farm" and key == "Summon Boss Now" then
		-- Nút bấm (không phải công tắc): bấm 1 lần là triệu hồi boss, không có gì để chỉnh
		local sbtn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(76, 24),
			Text = isVI() and "Triệu hồi" or "Summon", Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = true,
			BackgroundColor3 = C.orange, TextColor3 = Color3.new(1, 1, 1),
		}, row)
		corner(sbtn, 6)
		langRefreshers[#langRefreshers + 1] = function() sbtn.Text = isVI() and "Triệu hồi" or "Summon" end
		sbtn.MouseButton1Click:Connect(function()
			if ENV.HalloweenSummonNow then task.spawn(ENV.HalloweenSummonNow) end
		end)
	elseif section == "Setting" and key == "Language" then
		-- Chọn 1 trong 2 ngôn ngữ: VI / EN
		local btns = {}
		local function refresh()
			for lang, b in pairs(btns) do
				local on = cfg[section][key] == lang
				b.BackgroundColor3 = on and C.orange or C.bg
				b.TextColor3 = on and Color3.new(1, 1, 1) or C.sub
			end
		end
		for i, lang in ipairs(LANGS) do
			local b = new("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, i == 1 and -42 or 0, 0.5, 0),
				Size = UDim2.fromOffset(38, 22), Text = LANG_SHORT[lang], Font = Enum.Font.GothamBold,
				TextSize = 12, AutoButtonColor = false,
			}, row)
			corner(b, 6)
			stroke(b, C.border, 1)
			btns[lang] = b
			b.MouseButton1Click:Connect(function()
				cfg[section][key] = lang
				refresh()
				if applyLanguage then applyLanguage() end
			end)
		end
		refresh()
	elseif section == "Setting Farm" and key == "Select Weapon" then
		-- Ô vuông chọn loại vũ khí, xếp thành cột dọc: Võ / Kiếm / Súng / Trái. Chỉ chọn được 1 loại; chọn loại khác thì loại cũ tự tắt.
		row.Size = UDim2.new(1, 0, 0, 30 + 4 * 42)
		local lbl = row:FindFirstChildOfClass("TextLabel")
		if lbl then lbl.Size = UDim2.new(1, 0, 0, 30); lbl.TextSize = 15 end
		cfg.WeaponSet = cfg.WeaponSet or { ["Melee"] = false, ["Sword"] = false, ["Gun"] = false, ["Blox Fruit"] = true }
		local bar = new("Frame", { Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 4 * 42), BackgroundTransparency = 1 }, row)
		new("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, bar)
		local WEAPONS = {
			{ "Melee", "Võ", "Melee" }, { "Sword", "Kiếm", "Sword" },
			{ "Gun", "Súng", "Gun" }, { "Blox Fruit", "Trái", "Fruit" },
		}
		local cells = {}
		local function syncSelected()
			-- Chỉ giữ đúng 1 loại: ưu tiên loại đang chọn, không có thì loại đầu tiên đang bật, cuối cùng là Blox Fruit
			local pick = cfg.WeaponSet[cfg[section][key]] and cfg[section][key] or nil
			if not pick then
				for _, w in ipairs(WEAPONS) do
					if cfg.WeaponSet[w[1]] then pick = w[1]; break end
				end
			end
			pick = pick or "Blox Fruit"
			for _, w in ipairs(WEAPONS) do cfg.WeaponSet[w[1]] = (w[1] == pick) end
			cfg[section][key] = pick
		end
		local function refresh()
			for _, w in ipairs(WEAPONS) do
				local c = cells[w[1]]
				local on = cfg.WeaponSet[w[1]] == true
				c.dot.BackgroundColor3 = on and C.orange or C.bg
				c.inner.Visible = on
				c.text.Text = isVI() and w[2] or w[3]
				c.text.TextColor3 = on and C.text or C.sub
			end
		end
		for i, w in ipairs(WEAPONS) do
			local cell = new("TextButton", {
				LayoutOrder = i, Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
			}, bar)
			local dot = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = C.bg }, cell)
			corner(dot, 4)
			stroke(dot, C.border, 2)
			local inner = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = Color3.new(1, 1, 1) }, dot)
			corner(inner, 2)
			local text = new("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -38, 1, 0),
				Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, Text = "",
			}, cell)
			cells[w[1]] = { dot = dot, inner = inner, text = text }
			cell.MouseButton1Click:Connect(function()
				-- Chọn loại này thì các loại khác tự tắt (và vũ khí đang cầm được đổi sang loại mới)
				cfg[section][key] = w[1]
				for _, x in ipairs(WEAPONS) do cfg.WeaponSet[x[1]] = (x[1] == w[1]) end
				refresh()
				fireHook(key)
			end)
		end
		syncSelected()
		refresh()
		langRefreshers[#langRefreshers + 1] = refresh
	elseif (section == "Farm" and (key == "Select Method Farm" or key == "Select Material" or key == "Select Mastery Weapon" or key == "Mastery Farm Spot" or key == "Select Monster")) or (section == "Boss" and key == "Select Boss") or (section == "Fruit" and key == "Select Fruit Buy") or (section == "Raid" and key == "Raid Chip") then
		-- Ô thả xuống chọn 1 mục: chạm tiêu đề để mở / đóng, chạm 1 dòng để chọn (chỉ chọn được 1)
		-- "Select Material" / "Select Mastery Weapon" nằm trong tab riêng (Nguyên liệu / Thông thạo) của tab Farm
		local isMat = key ~= "Select Method Farm"
		local METHODS, ITEM_H, isOpen = (key == "Raid Chip" and ENV.HalloweenRaidList and ENV.HalloweenRaidList() or OPTIONS[key]), 32, key ~= "Select Material" and key ~= "Mastery Farm Spot" and key ~= "Select Boss" and key ~= "Select Monster" and key ~= "Select Fruit Buy" and key ~= "Raid Chip"
		local found = false
		for _, n in ipairs(METHODS) do if n == cfg[section][key] then found = true end end
		if not found then cfg[section][key] = METHODS[1] end -- giá trị đã lưu không có ở sea này: về mục đầu
		local lbl = row:FindFirstChildOfClass("TextLabel")
		local function title()
			if lbl then lbl.Text = isMat and (rowName(key) .. ": " .. tostring(cfg[section][key])) or (rowName(key) .. ":") end
		end
		if lbl then lbl.Size = UDim2.new(1, -40, 0, 34); lbl.TextSize = 14 end
		local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
		local chev = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0, 17), Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1, Text = "v", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 14,
		}, head)
		local list = new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 0, #METHODS * ITEM_H), BackgroundTransparency = 1 }, row)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)
		local cells = {}
		local function refresh()
			for name, c in pairs(cells) do
				local on = cfg[section][key] == name
				c.dot.BackgroundColor3 = on and C.orange or C.bg
				if c.btn then c.btn.BackgroundColor3 = C.orange; c.btn.BackgroundTransparency = on and 0.35 or 1 end -- dòng đang chọn sáng màu cam
				c.text.TextColor3 = on and C.text or C.sub
				c.text.Text = (isVI() and (key == "Select Mastery Weapon" or key == "Select Method Farm" or key == "Mastery Farm Spot" or key == "Select Boss") and OPTION_VI[name]) or name
			end
			title()
		end
		local function resize()
			row.Size = UDim2.new(1, 0, 0, isOpen and (38 + #METHODS * ITEM_H) or 34)
			list.Visible = isOpen
			chev.Text = isOpen and "v" or ">"
		end
		for i, name in ipairs(METHODS) do
			local b = new("TextButton", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, ITEM_H), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, list)
			local dot = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = C.bg }, b)
			corner(dot, 6)
			stroke(dot, C.border, 1)
			local text = new("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -28, 1, 0),
				Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Text = name,
			}, b)
			cells[name] = { dot = dot, text = text, btn = b }
			corner(b, 6)
			b.MouseButton1Click:Connect(function()
				cfg[section][key] = name
				refresh()
				if key == "Select Method Farm" or key == "Select Boss" then pcall(haltFarmMotion) end -- đổi kiểu farm / boss: dừng ngay việc đang làm dở
				if key == "Select Boss" then
					for _, pf in ipairs((ENV.HalloweenPaint or {})[section .. "|" .. key] or {}) do pcall(pf) end
				end
				fireHook(key)
			end)
		end
		head.MouseButton1Click:Connect(function() isOpen = not isOpen; resize() end)
		refresh()
		resize()
		langRefreshers[#langRefreshers + 1] = refresh
		if key == "Select Boss" then -- ô chọn boss hiện ở cả tab Farm và tab Boss: đồng bộ 2 nơi
			ENV.HalloweenPaint = ENV.HalloweenPaint or {}
			local pk2 = section .. "|" .. key
			ENV.HalloweenPaint[pk2] = ENV.HalloweenPaint[pk2] or {}
			table.insert(ENV.HalloweenPaint[pk2], function() if row.Parent then refresh() end end)
		end
	elseif OPTIONS[key] and (section == "Customize" or key == "Select Weapon" or key == "Attack Speed" or key == "Awakened Boss Mode") then
		-- Bấm để chuyển qua lại giữa các lựa chọn
		local b = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(96, 22),
			BackgroundColor3 = C.bg, Text = tostring(value), TextColor3 = C.yellow,
			Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = true,
		}, row)
		corner(b, 6)
		stroke(b, C.border, 1)
		b.MouseButton1Click:Connect(function()
			local list, cur, idx = OPTIONS[key], cfg[section][key], 1
			for i, name in ipairs(list) do if name == cur then idx = i end end
			local nxt = list[idx % #list + 1]
			cfg[section][key] = nxt
			b.Text = nxt
			fireHook(key)
		end)
	else
		local box = new("TextBox", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(76, 22),
			BackgroundColor3 = C.bg, Text = tostring(value), TextColor3 = C.yellow,
			Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
		}, row)
		corner(box, 6)
		stroke(box, C.border, 1)
		box.FocusLost:Connect(function()
			local cur = cfg[section][key]
			if type(cur) == "number" then
				local n = tonumber(box.Text)
				if not n then
					-- ô trống / không phải số: về số mặc định của tuỳ chọn này
					local d = ENV.HalloweenDefaults and ENV.HalloweenDefaults[section] and ENV.HalloweenDefaults[section][key]
					n = type(d) == "number" and d or cur
				end
				cfg[section][key] = n
				box.Text = tostring(n)
				fireHook(key)
			else
				cfg[section][key] = box.Text
				fireHook(key)
			end
		end)
	end
end

local function makeColumn(parent, xScale, xOffset)
	local col = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
		Position = UDim2.new(xScale, xOffset, 0, 0), Size = UDim2.new(0.5, -4, 1, 0),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, parent)
	new("UIListLayout", { Padding = UDim.new(0, 8) }, col)
	return col
end

local cardTitles = {} -- để đổi ngôn ngữ cho tiêu đề card
local function makeCard(col, titleText, section)
	local card = new("Frame", {
		Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.card,
	}, col)
	corner(card, 12)
	fireStroke(card, 2)
	new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, card)
	new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, card)
	local t = label(card, "🎃 " .. titleText, 14, UDim2.new(), UDim2.new(1, 0, 0, 26), C.orange, true)
	t.LayoutOrder = -1
	local chev = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(22, 22),
		BackgroundColor3 = C.bg, Text = "v", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 12,
	}, t)
	corner(chev, 11)
	stroke(chev, C.border, 1)
	local open = true
	chev.MouseButton1Click:Connect(function()
		open = not open
		chev.Text = open and "v" or ">"
		for _, c in ipairs(card:GetChildren()) do
			if c:IsA("Frame") then c.Visible = open and c:GetAttribute("BranchHidden") ~= true end
		end
	end)
	cardTitles[#cardTitles + 1] = { label = t, section = section or titleText }
	return card
end

-- ===== Trang =====
local pages, current = {}, nil

-- Tab SeaEvent gom thêm các mục con, hiển thị theo đúng thứ tự này
local GROUPS = {
	SeaEvent = { "SeaEvent", "Boat", "Leviathan", "Mirage", "Kitsune", "Prehistoric" }, -- 2 mục đầu ở tab con [Sự kiện biển]; Leviathan / Mirage / Kitsune / Tiền sử ở tab con [Đảo]
	Race = { "Race", "Draco" }, -- Chủng tộc: gồm cả Draco
	Fruit = { "Fruit", "Raid", "Dungeon" }, -- Trái + Raid + Hầm ngục gộp 1 tab
	Farm = { "Farm", "Quest" }, -- Nhiệm vụ nằm ngay dưới Farm; Nguyên liệu / Thông thạo là tab riêng nằm trong tab Farm
	PvP = { "PvP", "Player" },    -- Người chơi nằm trong tab PvP
	-- Cài đặt cày gom: Kỹ năng, Chỉ số, Di chuyển, Haki, Quan sát, Né tránh
	["Setting Farm"] = { "Setting Farm", "Movement", "Haki", "Observation", "Escape" }, -- Kỹ năng tách ra tab "Hold and Select Skill"; Chỉ số nằm ở tab LocalPlayer
	-- Lấy vật phẩm gom: Kho đồ, Kiếm. Tab Võ đã bỏ vì mua võ nằm trong tab Cửa hàng (Melee vẫn ở MERGED nên không hiện thành tab riêng)
	Items = { "Items", "Inventory", "Sword", "Chest", "Fishing" }, -- mọi tab lấy vật phẩm gom thành 1
	Setting = { "Setting", "Customize" }, -- Setting gồm thêm card Tùy chỉnh (menu/logo)
}
local MERGED = {
	Quest = true, Player = true, Stats = true, Raid = true, Dungeon = true, Chest = true, Fishing = true, Movement = true, Haki = true, Observation = true,
	Escape = true, Draco = true, Inventory = true, Sword = true, Melee = true, Customize = true, Mirage = true, Kitsune = true, Prehistoric = true, Leviathan = true, Boat = true } -- không hiện thành tab riêng

ENV.HalloweenRaidList = function() -- BẢN 21: chỉ hiện các trái raid có trong game
	return { "Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }
end
local HIDDEN_KEYS = { -- ẩn khỏi menu (giá trị mặc định vẫn giữ)
	["Select Boss"] = true, ["Language"] = true, ["Kill Selected Boss"] = true, ["Summon Selected Boss"] = true, -- đã chuyển sang tab LocalPlayer
	["Summon Dough King"] = true, ["Attack Dough King"] = true, ["Hop Find Dough King"] = true,
}
local function sortedKeys(data)
	local keys = {}
	for k, v in pairs(data) do
		local t = type(v)
		if (t == "boolean" or t == "number" or t == "string") and not HIDDEN_KEYS[k] then keys[#keys + 1] = k end
	end
	table.sort(keys)
	return keys
end

-- Bố cục theo yêu cầu: mỗi thẻ = { id, vi, en, items = { {nhóm cấu hình, khoá}, ... } }; sub = thẻ nằm ở tab con (Farm); all = lấy cả nhóm
local LAYOUTS = {
	["Setting Farm"] = {
		{ id = "SF_Attack", vi = "Đánh", en = "Attack", items = {
			{ "Setting Farm", "Use Skills + M1" }, { "Setting Farm", "Attack M1 Fruits" }, { "Setting Farm", "Attack without animation" },
			{ "Setting Farm", "Keep Weapon Equipped" }, { "Setting Farm", "Auto Click" }, { "Setting Farm", "M1 Continuous" }, { "Setting Farm", "Fast Attack" }, { "Setting Farm", "Attack Speed" },
			{ "Setting Farm", "Fast Attack Delay" }, { "Setting Farm", "Double Attack" }, { "Setting Farm", "Skill Delay" } } },
		{ id = "SF_Aura", vi = "Kill Aura", en = "Kill Aura", items = {
			{ "Setting Farm", "Kill Aura Only Raid And Volcano" }, { "Setting Farm", "Time Delay Kill" },
			{ "Setting Farm", "Kill Aura With DragonStorm" }, { "Setting Farm", "Fast Kill Aura Dragon Storm (RISK)" } } },
		{ id = "SF_Haki", vi = "Haki / Chủng tộc", en = "Haki / Race", items = {
			{ "Haki", "Auto Turn On Buso" }, { "Observation", "Auto Turn On Observation" }, { "Haki", "Auto Use Buso" }, { "Observation", "Auto Use Ken" },
			{ "Race", "Auto Turn On V3" }, { "Race", "Auto Turn On V4" } } },
		{ id = "SF_Move", vi = "Né / Di chuyển", en = "Dodge / Travel", items = {
			{ "Setting Farm", "Auto Dodge Skill Mobs" }, { "Movement", "Tween Safe if have Items" }, { "Movement", "Use Portal" },
			{ "Movement", "Use Home Point" }, { "Movement", "Reset Character" }, { "Movement", "Allow Fast Teleport" }, { "Movement", "Cancel Fly Button" } } },
		{ id = "SF_Bring", vi = "Gom quái", en = "Bring mobs", items = { { "Farm", "Bring Mob Count" }, { "Farm", "Bring Mob" }, { "Farm", "Pull To Open Spot" }, { "Farm", "Farm Multi Spots" }, { "Farm", "Kill Gathered Before Quest" }, { "Farm", "Pull Only Free Mobs" }, { "Farm", "Rotate Quest NPCs" } } },
	},
	Farm = {
		{ id = "FarmMain", vi = "Farm", en = "Farm", items = {
			{ "Farm", "Select Method Farm" }, { "Setting Farm", "Distance Farm Aura" }, { "Farm", "Ignore Summon and Attack Katakuri" },
			{ "Farm", "Ignore Summon and Attack Tyrant of the sky" }, { "Farm", "Tyrant Force Break Vases" }, 
				{ "Farm", "Start Farm" } } },
		{ id = "FarmSecret", vi = "Nhiệm vụ bí ẩn", en = "Mystery quest", items = {
			{ "Quest", "Auto Secret Quest" }, { "Quest", "Auto Secret Quest Side" }, { "Quest", "Auto Secret Quest Boss" },
			{ "Quest", "Auto Attack Secret Boss" }, { "Quest", "Auto Eat Fruit To Do Quest" } } },
		{ id = "Material", sub = "Material", items = { { "Farm", "Start Farm Material" }, { "Farm", "Select Material" } } },
		{ id = "Mastery", sub = "Mastery", items = { { "Farm", "Auto Farm 600 Mastery Melee" }, { "Farm", "Auto Farm 600 Mastery Sword" },
			{ "Farm", "Start Farm Mastery" }, { "Farm", "Select Mastery Weapon" }, { "Farm", "Mastery Farm Spot" }, { "Farm", "Mastery Health %" } } },
	},
	Items = {
		{ id = "ItemsMain", vi = "Vật phẩm", en = "Items", items = {
			{ "Items", "Auto Random Bone" }, { "Items", "Auto Trade Bone" }, { "Sword", "Auto Buy Legendary Sword" }, { "Haki", "Auto Buy Haki Color" },
			{ "Haki", "Auto Get Rainbow Haki" }, { "Sword", "Auto Soul Guitar" }, { "Sword", "Auto Yama" }, { "Sword", "Auto Tushita" },
			{ "Sword", "Auto CDK" }, { "Sword", "Auto TTK" }, { "Sword", "Auto Saber" }, { "Items", "Auto Craft Item Shark Anchor" } } },
		{ id = "Chest", all = "Chest" }, { id = "Fishing", all = "Fishing" },
	},
}
for _, sec in pairs(LAYOUTS) do
	for _, c in ipairs(sec) do
		if c.vi then TAB_VI[c.id] = c.vi; TAB_VI["@EN"][c.id] = c.en end
	end
end
TAB_VI.SF_Weapon, TAB_VI["@EN"].SF_Weapon = "Chọn vũ khí", "Select weapon"

local function buildLayout(section, colL, colR, hostB, rows)
	local used = { [colL] = 0, [colR] = 0 }
	if section == "Setting Farm" then
		local wcard = makeCard(colL, tabName("SF_Weapon"), "SF_Weapon")
		addRow(wcard, "Setting Farm", "Select Weapon", cfg["Setting Farm"]["Select Weapon"], rows)
		used[colL] = 12
	end
	if section == "Farm" and (cfg.Farm["Select Method Farm"] == "Farm Dough King" or cfg.Farm["Select Method Farm"] == "Farm Boss") then cfg.Farm["Select Method Farm"] = "Level Farm" end
	local bL, bR
	if hostB then bL, bR = makeColumn(hostB, 0, 0), makeColumn(hostB, 0.5, 4) end
	for _, c in ipairs(LAYOUTS[section]) do
		local items = {}
		if c.all then
			for _, k in ipairs(sortedKeys(cfg[c.all] or {})) do items[#items + 1] = { c.all, k } end
		else
			for _, it in ipairs(c.items) do
				local data = cfg[it[1]]
				if type(data) == "table" and data[it[2]] ~= nil then items[#items + 1] = it end
			end
		end
		if #items > 0 then
			local col
			if c.sub and bL then col = c.sub == "Mastery" and bR or bL
			else col = used[colR] < used[colL] and colR or colL end
			local card = makeCard(col, tabName(c.id), c.id)
			for _, it in ipairs(items) do addRow(card, it[1], it[2], cfg[it[1]][it[2]], rows) end
			if not c.sub then used[col] = used[col] + #items + 2 end
		end
	end
end

local function buildPage(section)
	local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, pageHolder)
	local rows = {}
	local host, hostB = page, nil
	if section == "Farm" or section == "SeaEvent" then
		-- Tab Farm có 2 tab con: [Farm] và [Nguyên liệu / Thông thạo]; tab Sự kiện biển: [Sự kiện biển] và [Đảo]
		host = new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 1, -38), BackgroundTransparency = 1 }, page)
		hostB = new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 1, -38), BackgroundTransparency = 1, Visible = false }, page)
		local bar = new("Frame", { Size = UDim2.new(1, -6, 0, 32), BackgroundTransparency = 1 }, page)
		local subBtns = {}
		local function showSub(which)
			host.Visible = which == 1
			hostB.Visible = which == 2
			for i, b in ipairs(subBtns) do
				b.BackgroundColor3 = i == which and Color3.fromRGB(120, 60, 10) or C.panel
			end
		end
		for i = 1, 2 do
			local b = new("TextButton", {
				Position = UDim2.new((i - 1) * 0.5, i == 1 and 0 or 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0),
				BackgroundColor3 = C.panel, AutoButtonColor = true, TextColor3 = C.text, Font = Enum.Font.GothamBold, TextSize = 13, Text = "",
			}, bar)
			corner(b, 8)
			subBtns[i] = b
			b.MouseButton1Click:Connect(function() showSub(i) end)
		end
		local function subText()
			if section == "SeaEvent" then
				subBtns[1].Text = "🌊 " .. tabName("SeaEvent")
				subBtns[2].Text = "🏝 " .. tabName("Islands")
			else
				subBtns[1].Text = "🌾 " .. tabName("Farm")
				subBtns[2].Text = "🧪 " .. tabName("Material") .. " / " .. tabName("Mastery")
			end
		end
		subText()
		showSub(1)
		langRefreshers[#langRefreshers + 1] = subText
	end
	local colL, colR = makeColumn(host, 0, 0), makeColumn(host, 0.5, 4)
	local groups = GROUPS[section]
	if LAYOUTS[section] then
		buildLayout(section, colL, colR, hostB, rows)
	elseif groups then
		local used = { [colL] = 0, [colR] = 0 }
		-- Tab Sự kiện biển: các đảo (Mirage / Kitsune / Tiền sử) nằm ở tab con [Đảo]
		local iL, iR, iUsed
		if section == "SeaEvent" and hostB then
			iL, iR = makeColumn(hostB, 0, 0), makeColumn(hostB, 0.5, 4)
			iUsed = { [iL] = 0, [iR] = 0 }
		end
		for _, g in ipairs(groups) do
			local data = cfg[g]
			if type(data) == "table" then
				local keys = sortedKeys(data)
				if g == "Setting Farm" then
					-- Chọn vũ khí nằm riêng ở đầu trang, dài ra, rồi mới tới các tuỳ chọn còn lại
					local wcard = makeCard(colL, isVI() and "Chọn vũ khí" or "Select weapon", g)
					addRow(wcard, g, "Select Weapon", data["Select Weapon"], rows)
					used[colL] = used[colL] + 12
					local rest = {}
					for _, k in ipairs(keys) do if k ~= "Select Weapon" and k ~= "Use Skills + M1" and k ~= "Use skill fast dont hold" and k ~= "Skill Delay" then rest[#rest + 1] = k end end
					keys = rest
				end
				if g == "Farm" then
					local pin, seen, ordered = { "Select Method Farm", "Start Farm", "Auto Farm Level", "Auto Quest", "Select Monster" }, {}, {}
					for _, k in ipairs(pin) do
						if data[k] ~= nil then ordered[#ordered + 1] = k; seen[k] = true end
					end
					for _, k in ipairs(keys) do if not seen[k] and k ~= "Auto Accept Quest Level" then ordered[#ordered + 1] = k end end
					keys = ordered
				end
				local matKeys, masKeys
				if g == "Farm" then
					-- Nguyên liệu và Thông thạo: tách khỏi card Farm, đưa sang tab con riêng
					matKeys, masKeys = {}, {}
					for _, k in ipairs({ "Start Farm Material", "Select Material" }) do
						if data[k] ~= nil then matKeys[#matKeys + 1] = k end
					end
					for _, k in ipairs({ "Start Farm Mastery", "Select Mastery Weapon", "Mastery Farm Spot", "Mastery Health %" }) do
						if data[k] ~= nil then masKeys[#masKeys + 1] = k end
					end
					local skip, rest = {}, {}
					for _, k in ipairs(matKeys) do skip[k] = true end
					for _, k in ipairs(masKeys) do skip[k] = true end
					for _, k in ipairs(keys) do if not skip[k] then rest[#rest + 1] = k end end
					keys = rest
				end
				local isIsle = iL ~= nil and (g == "Leviathan" or g == "Mirage" or g == "Kitsune" or g == "Prehistoric")
				local col
				if isIsle then col = iUsed[iR] < iUsed[iL] and iR or iL
				else col = used[colR] < used[colL] and colR or colL end -- đặt vào cột đang ngắn hơn, giữ thứ tự
				local cname = (g == "Fruit" and section == "Fruit") and "FruitCard" or g
				local card = makeCard(col, tabName(cname), cname)
				for _, k in ipairs(keys) do addRow(card, g, k, data[k], rows) end
				if isIsle then iUsed[col] = iUsed[col] + #keys + 2 else used[col] = used[col] + #keys + 2 end
				if hostB and matKeys then
					local bL, bR = makeColumn(hostB, 0, 0), makeColumn(hostB, 0.5, 4)
					local mcard = makeCard(bL, tabName("Material"), "Material")
					for _, k in ipairs(matKeys) do addRow(mcard, g, k, data[k], rows) end
					local xcard = makeCard(bR, tabName("Mastery"), "Mastery")
					for _, k in ipairs(masKeys) do addRow(xcard, g, k, data[k], rows) end
				end
			end
		end
	else
		local data = cfg[section]
		local keys = sortedKeys(data)
		local half = math.ceil(#keys / 2)
		local cardL, cardR = makeCard(colL, tabName(section), section), makeCard(colR, tabName(section), section)
		for i, k in ipairs(keys) do
			addRow(i <= half and cardL or cardR, section, k, data[k], rows)
		end
	end
	if section == "Setting" then
		-- Nút đưa mọi tuỳ chọn (số, công tắc, lựa chọn) về mặc định. Giữ lại: ngôn ngữ, link / tên file script, link webhook.
		local dcard = makeCard(colR, tabName("Defaults"), "Defaults")
		local drow = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1 }, dcard)
		local dlbl = label(drow, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, -104, 1, 0))
		dlbl.TextWrapped = true
		dlbl.TextTruncate = Enum.TextTruncate.None
		local dbtn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(96, 26),
			BackgroundColor3 = C.orange, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 12, Text = "",
		}, drow)
		corner(dbtn, 6)
		local dstate, dtoken = "idle", 0
		local function dIdle()
			dstate = "idle"
			dlbl.Text = isVI() and "Đưa mọi tuỳ chọn về mặc định" or "Reset all options to default"
			dbtn.Text = isVI() and "Đặt lại" or "Reset"
			dbtn.BackgroundColor3 = C.orange
		end
		dIdle()
		langRefreshers[#langRefreshers + 1] = function() if dstate == "idle" then dIdle() end end
		rows[#rows + 1] = { frame = drow, name = "reset default mặc định đặt lại" }
		dbtn.MouseButton1Click:Connect(function()
			if dstate == "idle" then
				dstate = "confirm"; dtoken = dtoken + 1
				local my = dtoken
				dbtn.Text = isVI() and "Chắc chứ?" or "Sure?"
				dbtn.BackgroundColor3 = Color3.fromRGB(200, 50, 30)
				task.delay(3, function() if dtoken == my and dstate == "confirm" then dIdle() end end)
			elseif dstate == "confirm" then
				dstate = "busy"
				if ENV.HalloweenResetDefaults then pcall(ENV.HalloweenResetDefaults) end
			end
		end)
	end

	pages[section] = { frame = page, rows = rows }
end

-- ===== Tab Cửa hàng + Trạng thái & máy chủ (trang tự dựng, không phải công tắc) =====
cfg.Shop = cfg.Shop or {}
cfg.Status = cfg.Status or {}
cfg.Character = cfg.Character or { ["Select Team"] = "Pirates", ["Select Npc"] = "", ["Select Island"] = "" }
TAB_VI.Shop, TAB_VI.Status = "Cửa hàng", "Status And Server"
TAB_VI.Defaults = "Mặc định"
if type(TAB_VI["@EN"]) == "table" then TAB_VI["@EN"].Defaults = "Defaults" end
TAB_VI.Skills, TAB_VI.Fruit, TAB_VI.FruitCard = "Hold and Select Skill", "Trái / Raid / Hầm ngục", "Trái ác quỷ"
TAB_VI["Select Skill"], TAB_VI["Hold Skill"], TAB_VI["Skill Mode"] = "Chọn kỹ năng", "Giữ kỹ năng", "Chế độ kỹ năng"
VN_TEXT["Auto Farm Level"], VN_TEXT["Auto Quest"], VN_TEXT["Select Monster"] = "Tự farm cấp độ", "Tự nhận nhiệm vụ", "Chọn quái"
VN_TEXT["Fruit Shop"], VN_TEXT["Fruit Dealer"], VN_TEXT["Select Fruit Buy"] = "Tự mua ở Fruit Shop", "Tự mua ở Fruit Dealer", "Chọn trái để mua"
VN_TEXT["ESP Boat"], VN_TEXT["ESP NPC"] = "ESP Thuyền", "ESP NPC"
VN_TEXT["Show Item"], VN_TEXT["Spam Join"] = "Hiện vật phẩm", "Spam Join"
cfg.Farm["Auto Quest"], cfg.Farm["Accept Quest Once"] = true, true -- BẢN 19: nhận nhiệm vụ + làm xong mới nhận cái khác đã gộp vào "Bắt đầu farm" (không còn công tắc riêng)
cfg.Farm["Auto Accept Quest Level"] = true -- nhiệm vụ Farm Level luôn tự nhận (không còn công tắc); "Auto Quest" chỉ lo Katakuri / Bones / Tyrant
Hooks["Auto Quest"] = function() end
TAB_VI["Sea Travel"], TAB_VI.Weapons, TAB_VI["Skill Shop"] = "Di chuyển biển", "Vũ khí", "Cửa hàng kỹ năng"
TAB_VI.NPCs = "NPC"
TAB_VI.Character = "LocalPlayer"
TAB_VI.Server, TAB_VI.Events, TAB_VI.Teleport = "Máy chủ", "Sự kiện / Boss", "Dịch chuyển"

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local function getRemote(name)
	local folder = ReplicatedStorage:FindFirstChild("Remotes")
	return folder and folder:FindFirstChild(name)
end

local eventDetectors = {} -- { vi, en, fn } dùng chung cho tab Trạng thái và thông báo sự kiện
local customPages = {} -- [tên tab] = hàm dựng trang
local localized = {}   -- nhãn đổi ngôn ngữ: { label, vi, en }

do
	local Lighting = game:GetService("Lighting")

	local function bi(lbl, vi, en)
		localized[#localized + 1] = { label = lbl, vi = vi, en = en or vi }
		lbl.Text = isVI() and vi or (en or vi)
	end
	local function newPage(section)
		local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, pageHolder)
		local rows = {}
		pages[section] = { frame = page, rows = rows }
		return makeColumn(page, 0, 0), makeColumn(page, 0.5, 4), rows
	end

	-- ---------- CỬA HÀNG ----------
	-- { nhãn VI, nhãn EN, động từ VI, động từ EN, { tham số gửi CommonF } }
	-- LƯU Ý: tham số remote ghi theo trí nhớ, chưa kiểm chứng trong game. Sai thì chỉ không có gì xảy ra: sửa ngay ở bảng này.
	local SHOP = {
		{ "Teleport", "L", {
			-- Về điểm hồi sinh (nhà): đặt máu về 0 để hồi sinh tại điểm hồi sinh hiện tại
			{ "Về nhà (điểm hồi sinh)", "Go home (respawn point)", "Về", "Go", function()
				local ch = player.Character
				local hum = ch and ch:FindFirstChildOfClass("Humanoid")
				if hum then hum.Health = 0 return true end
				return false
			end },
		} },
		{ "Sea Travel", "L", {
			{ "Mua tin từ Spy (Leviathan)", "Buy info from Spy (Leviathan)", "Mua", "Buy", { "InfoLeviathan", "1" } },
			{ "Đưa thuyền đến vị trí hiện tại", "Bring boat to current position", "Đưa", "Bring", function()
				local ch = player.Character
				local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
				local boats = workspace:FindFirstChild("Boats")
				if not (hrp and boats) then return false end
				for _, b in ipairs(boats:GetChildren()) do
					local ow = b:FindFirstChild("Owner")
					if b:IsA("Model") and ow and (ow.Value == player or tostring(ow.Value) == player.Name) then
						b:PivotTo(hrp.CFrame * CFrame.new(0, 5, -15))
						return true
					end
				end
				return false
			end },
			{ "Đến Biển 1", "Go to Sea 1", "Đi", "Go", { "TravelMain" } },
			{ "Đến Biển 2", "Go to Sea 2", "Đi", "Go", { "TravelDressrosa" } },
			{ "Đến Biển 3", "Go to Sea 3", "Đi", "Go", { "TravelZou" } },
		} },
		{ "Weapons", "L", {
			{ "Mua Dual Flintlock", "Buy Dual Flintlock", "Mua", "Buy", { "BuyItem", "Dual Flintlock" } },
			{ "Mua Cannon", "Buy Cannon", "Mua", "Buy", { "BuyItem", "Cannon" } },
		} },
		{ "Race", "L", {
			{ "Reroll tộc", "Reroll race", "Reroll", "Reroll", function()
				local r = getRemote("CommF_") or getRemote("CommonF")
				if not r then return false end
				local ok1 = pcall(function() return r:InvokeServer("BlackbeardReward", "Reroll", "1") end)
				local ok2 = pcall(function() return r:InvokeServer("BlackbeardReward", "Reroll", "2") end)
				return ok1 and ok2
			end },
			{ "Đặt lại chỉ số", "Reset stats", "Reset", "Reset", function()
				local r = getRemote("CommF_") or getRemote("CommonF")
				if not r then return false end
				local ok1 = pcall(function() return r:InvokeServer("BlackbeardReward", "Refund", "1") end)
				local ok2 = pcall(function() return r:InvokeServer("BlackbeardReward", "Refund", "2") end)
				return ok1 and ok2
			end },
			{ "Mua tộc Cyborg", "Buy Cyborg race", "Mua", "Buy", { "CyborgTrainer", "Buy" } },
			{ "Mua tộc Ghoul", "Buy Ghoul race", "Mua", "Buy", { "Ectoplasm", "Change", 4 } },
		} },
		{ "Skill Shop", "L", {
			{ "Nhảy trên không [10.000 Beli]", "Air Jump [10,000 Beli]", "Mua", "Buy", { "BuyHaki", "Geppo" } },
			{ "Buso Haki [25.000 Beli]", "Buso Haki [25,000 Beli]", "Mua", "Buy", { "BuyHaki", "Buso" } },
			{ "Soru [100.000 Beli]", "Soru [100,000 Beli]", "Mua", "Buy", { "BuyHaki", "Soru" } },
			{ "Ken Haki [750.000 Beli]", "Ken Haki [750,000 Beli]", "Mua", "Buy", { "KenTalk", "Buy" } },
		} },
		{ "Melee", "R", {
			{ "Black Leg", "Black Leg", "Mua", "Buy", { "BuyBlackLeg" } },
			{ "Fishman Karate", "Fishman Karate", "Mua", "Buy", { "BuyFishmanKarate" } },
			{ "Electro", "Electro", "Mua", "Buy", { "BuyElectro" } },
			{ "Dragon Breath", "Dragon Breath", "Mua", "Buy", { "BlackbeardReward", "DragonClaw", "2" } },
			{ "Superhuman", "Superhuman", "Mua", "Buy", { "BuySuperhuman" } },
			{ "Death Step", "Death Step", "Mua", "Buy", { "BuyDeathStep" } },
			{ "Sharkman Karate", "Sharkman Karate", "Mua", "Buy", { "BuySharkmanKarate" } },
			{ "Electric Claw", "Electric Claw", "Mua", "Buy", { "BuyElectricClaw" } },
			{ "Dragon Talon", "Dragon Talon", "Mua", "Buy", { "BuyDragonTalon" } },
			{ "Godhuman", "Godhuman", "Mua", "Buy", { "BuyGodhuman" } },
			{ "Sanguine Art", "Sanguine Art", "Mua", "Buy", { "BuySanguineArt" } },
		} },
	}

	-- Mua vật phẩm từ xa (không cần đứng gần NPC). Tên vật phẩm theo trí nhớ: sai tên thì server bỏ qua, sửa ngay ở các danh sách này.
	local function buyList(names)
		local t = {}
		for _, n in ipairs(names) do t[#t + 1] = { "Mua " .. n, "Buy " .. n, "Mua", "Buy", { "BuyItem", n } } end
		return t
	end
	TAB_VI.Swords, TAB_VI.Guns, TAB_VI.Accessories = "Kiếm", "Súng", "Phụ kiện"
	SHOP[#SHOP + 1] = { "Swords", "R", buyList({ "Cutlass", "Katana", "Iron Mace", "Triple Katana", "Pipe", "Dual-Headed Blade", "Bisento", "Soul Cane" }) }
	SHOP[#SHOP + 1] = { "Guns", "R", buyList({ "Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Refined Flintlock", "Acidum Rifle" }) }
	TAB_VI.Boats, TAB_VI.Chips = "Thuyền", "Chip Raid"
	local function buyBoats(names)
		local t = {}
		for _, n in ipairs(names) do t[#t + 1] = { "Mua thuyền " .. n, "Buy boat " .. n, "Mua", "Buy", { "BuyBoat", n } } end
		return t
	end
	local function buyChips(names)
		local t = {}
		for _, n in ipairs(names) do t[#t + 1] = { "Chip Raid: " .. n, "Raid chip: " .. n, "Mua", "Buy", { "RaidsNpc", "Select", n } } end
		return t
	end
	SHOP[#SHOP + 1] = { "Accessories", "L", buyList({ "Black Cape", "Swordsman Hat", "Pink Coat", "Tomoe Ring", "Cool Shades", "Black Spikey Coat" }) }

	-- Thông tin mua võ: [tên remote] = { Beli, F (Fragments), yêu cầu VI, yêu cầu EN, quest = { các lệnh bắt đầu nhiệm vụ } }
	-- Giá và yêu cầu ghi theo trí nhớ (chỉ để tham khảo, server mới là nơi quyết định). Sai thì sửa ngay ở bảng này.
	-- Sau khi mua, số Beli / F bị trừ thật được đọc lại từ Data và báo cho bạn.
	local MELEE_INFO = {
		BuyBlackLeg = { 150000, 0 },
		BuyElectro = { 550000, 0 },
		BuyFishmanKarate = { 750000, 0 },
		["BlackbeardReward:DragonClaw"] = { 0, 1500 },
		BuySuperhuman = { 3000000, 0, "Cần thông thạo 300 của Black Leg, Electro, Fishman Karate, Dragon Claw", "Needs mastery 300 on Black Leg, Electro, Fishman Karate, Dragon Claw" },
		BuyDeathStep = { 2500000, 5000, "Cần Black Leg thông thạo 400 + nhiệm vụ Library Key (Sea 2)", "Needs Black Leg mastery 400 + the Library Key quest (Sea 2)" },
		BuySharkmanKarate = { 2500000, 5000, "Cần Fishman Karate thông thạo 400 + nhiệm vụ Water Key (Tide Keeper)", "Needs Fishman Karate mastery 400 + the Water Key quest (Tide Keeper)" },
		BuyElectricClaw = { 3000000, 5000, "Cần Electro thông thạo 400 + nhiệm vụ Previous Hero (Sea 3)", "Needs Electro mastery 400 + the Previous Hero quest (Sea 3)", quest = { { "BuyElectricClaw", "Start" } } },
		BuyDragonTalon = { 3000000, 5000, "Cần Dragon Claw thông thạo 400 + Fire Essence", "Needs Dragon Claw mastery 400 + Fire Essence" },
		BuyGodhuman = { 5000000, 5000, "Cần thông thạo 400 của các võ trước + nguyên liệu (xem thông báo server)", "Needs mastery 400 on the earlier styles + materials (see server message)" },
		BuySanguineArt = { 5000000, 5000, "Cần nguyên liệu (xem thông báo server)", "Needs materials (see server message)" },
	}
	ENV.HalloweenMeleeTool = { BuyBlackLeg = "Black Leg", BuyElectro = "Electro", BuyFishmanKarate = "Fishman Karate", ["BlackbeardReward:DragonClaw"] = "Dragon Claw",
		BuySuperhuman = "Superhuman", BuyDeathStep = "Death Step", BuySharkmanKarate = "Sharkman Karate", BuyElectricClaw = "Electric Claw",
		BuyDragonTalon = "Dragon Talon", BuyGodhuman = "Godhuman", BuySanguineArt = "Sanguine Art" }
	ENV.HalloweenOwnsTool = function(name)
		if not name then return false end
		local want = tostring(name):lower():gsub("[%s%-_]", "")
		for _, holder in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if holder then
				for _, o in ipairs(holder:GetChildren()) do
					if o:IsA("Tool") and o.Name:lower():gsub("[%s%-_]", "") == want then return true end
				end
			end
		end
		return false
	end
	local meleeLast = {} -- [khoá võ] = { costAt, questAt, msg } để chế độ tự mua không báo lặp mỗi 10 giây
	local function playerMoney()
		local d = player:FindFirstChild("Data")
		local b, f = d and d:FindFirstChild("Beli"), d and d:FindFirstChild("Fragments")
		return b and tonumber(b.Value) or 0, f and tonumber(f.Value) or 0
	end
	-- item: dòng trong bảng SHOP (để lấy tên); auto: true khi do công tắc "Auto ..." gọi (giảm báo lặp)
	local function sendShop(args, item, auto)
		local r = getRemote("CommF_") or getRemote("CommonF")
		if not r then return false end
		local say = ENV.HalloweenNotify or function() end
		local fmt = ENV.HalloweenFmt or tostring
		local key = args[1] == "BlackbeardReward" and ("BlackbeardReward:" .. tostring(args[2])) or args[1]
		local info = MELEE_INFO[key]
		if not info then
			local ok, res = pcall(function() return r:InvokeServer(table.unpack(args)) end)
			say("Shop", (ok and "Server trả: " or "Lỗi: ") .. tostring(res), 4)
			return ok, ok, false
		end
		local vi = isVI()
		local name = item and (vi and item[1] or item[2]) or tostring(args[1]):gsub("^Buy", "")
		local last = meleeLast[key] or {}
		meleeLast[key] = last
		local beli0, frag0 = playerMoney()
		-- 1) số tiền cần + đang có
		if not auto or os.clock() - (last.costAt or -999) > 120 then
			last.costAt = os.clock()
			local needB, needF = info[1] or 0, info[2] or 0
			local enough = beli0 >= needB and frag0 >= needF
			local msg = (vi and "Mua " or "Buying ") .. name .. ": " .. (vi and "cần " or "needs ") .. fmt(needB) .. " Beli"
				.. (needF > 0 and (" + " .. fmt(needF) .. " ƒ") or "") .. (vi and " (giá tham khảo)" or " (approx.)") .. "\n"
				.. (vi and "Bạn có: " or "You have: ") .. fmt(beli0) .. " Beli, " .. fmt(frag0) .. " ƒ"
				.. (enough and " ✓" or (vi and " — có vẻ CHƯA ĐỦ" or " — looks NOT ENOUGH"))
			local req = vi and info[3] or info[4]
			if req and req ~= "" then msg = msg .. "\n" .. (vi and "Nhiệm vụ / yêu cầu: " or "Quest / requirement: ") .. req end
			say("Shop", msg, 9)
		end
		-- 2) làm nhiệm vụ của võ (các lệnh bắt đầu nhiệm vụ đã biết); chế độ tự mua chỉ thử lại sau 60 giây
		if info.quest and (not auto or os.clock() - (last.questAt or -999) > 60) then
			last.questAt = os.clock()
			for _, q in ipairs(info.quest) do
				local okq, resq = pcall(function() return r:InvokeServer(table.unpack(q)) end)
				if okq and resq ~= nil then say("Quest", (vi and "Nhiệm vụ " or "Quest ") .. name .. ": " .. tostring(resq), 7) end
			end
		end
		-- 3) mua, rồi báo kết quả + số tiền / F thật sự bị trừ
		local ok, res = pcall(function() return r:InvokeServer(table.unpack(args)) end)
		task.wait(0.6)
		local beli1, frag1 = playerMoney()
		local out = (ok and (vi and "Server trả: " or "Server replied: ") or (vi and "Lỗi: " or "Error: ")) .. tostring(res)
		local dB, dF = beli1 - beli0, frag1 - frag0
		if dB ~= 0 or dF ~= 0 then
			out = out .. "\nBeli: " .. fmt(beli0) .. " → " .. fmt(beli1) .. " (" .. (dB >= 0 and "+" or "") .. fmt(dB) .. ")"
				.. "\nƒ: " .. fmt(frag0) .. " → " .. fmt(frag1) .. " (" .. (dF >= 0 and "+" or "") .. fmt(dF) .. ")"
		else
			out = out .. "\n" .. (vi and "Còn: " or "Left: ") .. fmt(beli1) .. " Beli, " .. fmt(frag1) .. " ƒ"
		end
		-- mua thật sự thành công = Beli / F bị trừ, hoặc võ đã nằm trong người (không tin riêng việc server có trả lời)
		local bought = ok and (dB < 0 or dF < 0)
		local owned = ENV.HalloweenOwnsTool(ENV.HalloweenMeleeTool[key])
		if not bought and ok and not owned then
			out = out .. "\n" .. (vi and "→ CHƯA mua được (không bị trừ Beli / F, chưa có võ)." or "→ NOT bought (no Beli / F spent, style not owned).")
		end
		if not auto or out ~= last.msg then
			last.msg = out
			say("Shop", out, 8)
		end
		return ok, bought, owned
	end
	ENV.HalloweenShopSend = sendShop

	-- Mua xong tự trang bị: tìm vật phẩm vừa mua trong Backpack / tay nhân vật rồi cầm luôn.
	-- Chưa thấy trong Backpack thì thử nạp từ kho đồ bằng "LoadItem" (tên remote ghi theo trí nhớ, sai thì chỉ không nạp được).
	local EQUIP_GROUPS = { Weapons = true, Swords = true, Guns = true, Melee = true, Accessories = true }
	local EQUIP_ALIAS = { ["Dragon Breath"] = "Dragon Claw" } -- tên trên nút khác tên tool trong game
	local function normName(s) return (tostring(s):lower():gsub("[%s%-_]", "")) end
	local function boughtName(item)
		local args = item[5]
		if type(args) ~= "table" then return nil end
		if args[1] == "BuyItem" then return args[2] end
		return EQUIP_ALIAS[item[2]] or item[2] -- Melee: nhãn tiếng Anh = tên võ
	end
	local function findOwned(name, accessory)
		local want = normName(name)
		local holders = accessory and { player.Character } or { player.Character, player:FindFirstChildOfClass("Backpack") }
		for _, holder in ipairs(holders) do
			for _, o in ipairs(holder:GetChildren()) do
				if (accessory and o:IsA("Accessory") or (not accessory and o:IsA("Tool"))) and normName(o.Name) == want then return o end
			end
		end
	end
	local function waitOwned(name, accessory, seconds)
		local t0 = os.clock()
		repeat
			local o = findOwned(name, accessory)
			if o then return o end
			task.wait(0.4)
		until os.clock() - t0 > seconds
	end
	local function equipBought(item, grpName)
		if not EQUIP_GROUPS[grpName] then return end
		local name = boughtName(item)
		if not name then return end
		local accessory = grpName == "Accessories"
		local function notify(vi, en)
			if ENV.HalloweenNotify then ENV.HalloweenNotify("Shop", isVI() and vi or en, 4) end
		end
		local o = waitOwned(name, accessory, 3)
		if not o then
			local r = getRemote("CommF_") or getRemote("CommonF")
			if r then pcall(function() r:InvokeServer("LoadItem", name) end) end
			o = waitOwned(name, accessory, 2.5)
		end
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not o or not hum or hum.Health <= 0 then
			notify("Mua xong nhưng chưa trang bị được: " .. name, "Bought, but could not equip: " .. name)
			return
		end
		if not accessory and o.Parent ~= ch then pcall(function() hum:EquipTool(o) end) end
		notify("Đã trang bị: " .. name, "Equipped: " .. name)
	end

	-- Auto mua võ gọi cái này để võ mua xong được cầm luôn
	ENV.HalloweenEquipMelee = function(rem)
		local name = ENV.HalloweenMeleeTool[rem]
		if name then equipBought({ name, name, "", "", { rem } }, "Melee") end
	end

	-- Bấm lần 1 hỏi "Chắc chứ?", bấm lần 2 trong 3 giây mới gửi lệnh (tránh bấm nhầm tốn Beli / chuyển biển)
	local function addActionRow(card, rows, item, grpName)
		local viName, enName, viVerb, enVerb, args = item[1], item[2], item[3], item[4], item[5]
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
		local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, -96, 1, 0))
		bi(lbl, viName, enName)
		rows[#rows + 1] = { frame = row, name = (viName .. " " .. enName):lower() }
		local btn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(88, 24),
			BackgroundColor3 = C.orange, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
			TextSize = 12, AutoButtonColor = true, Text = "",
		}, row)
		corner(btn, 6)
		local state, token = "idle", 0
		local function setIdle()
			state = "idle"
			btn.Text = isVI() and viVerb or enVerb
			btn.BackgroundColor3 = C.orange
		end
		setIdle()
		-- Mua đồ: bấm 1 lần là mua luôn. Chỉ hỏi "Chắc chứ?" với việc nguy hiểm / tốn kém (đổi biển, về nhà = chết, reroll / reset)
		local needConfirm = type(args) == "function" or (type(args) == "table" and tostring(args[1]):find("^Travel") ~= nil)
		local function run()
			state = "busy"; token = token + 1
			local my = token
			btn.Text = "..."
			btn.BackgroundColor3 = C.orange
			task.spawn(function()
				local ok, bought, owned
				if type(args) == "function" then
					local okc, res = pcall(args)
					ok = okc and res == true
				else
					ok, bought, owned = sendShop(args, item, false)
				end
				if type(args) == "table" then
					if grpName == "Melee" then
						ok = ok and (bought or owned) -- võ: chỉ báo thành công khi thật sự mua được / đã có
						if ok then task.spawn(equipBought, item, grpName) end
					elseif ok then
						task.spawn(equipBought, item, grpName) -- mua xong thì trang bị luôn
					end
				end
				btn.Text = ok and (isVI() and "Đã mua ✓" or "Done ✓") or (isVI() and "Chưa mua được" or "Not bought")
				btn.BackgroundColor3 = ok and Color3.fromRGB(60, 150, 60) or C.off
				task.wait(2)
				if token == my then setIdle() end
			end)
		end
		btn.MouseButton1Click:Connect(function()
			if state == "busy" then return end
			if needConfirm and state == "idle" then
				state = "confirm"; token = token + 1
				local my = token
				btn.Text = isVI() and "Chắc chứ?" or "Sure?"
				btn.BackgroundColor3 = Color3.fromRGB(200, 50, 30)
				task.delay(3, function() if token == my and state == "confirm" then setIdle() end end)
			else
				run()
			end
		end)
	end

	customPages.Shop = function(section)
		local colL, colR, rows = newPage(section)
		for _, grp in ipairs(SHOP) do
			local card = makeCard(grp[2] == "L" and colL or colR, tabName(grp[1]), grp[1])
			for _, item in ipairs(grp[3]) do addActionRow(card, rows, item, grp[1]) end
		end

		-- Nói chuyện NPC: kích hoạt ClickDetector / ProximityPrompt của NPC (cần executor có fireclickdetector / fireproximityprompt)
		local npcCard = makeCard(colR, tabName("NPCs"), "NPCs")
		local npcFolder = workspace:FindFirstChild("NPCs")
		local npcs = {}
		if npcFolder then
			for _, n in ipairs(npcFolder:GetChildren()) do npcs[#npcs + 1] = n end
			table.sort(npcs, function(a, b) return a.Name < b.Name end)
		end
		local function talk(npc)
			local cd = npc:FindFirstChildWhichIsA("ClickDetector", true)
			if cd and type(fireclickdetector) == "function" then fireclickdetector(cd) return true end
			local pp = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
			if pp and type(fireproximityprompt) == "function" then fireproximityprompt(pp) return true end
			return false
		end
		for _, npc in ipairs(npcs) do
			addActionRow(npcCard, rows, { npc.Name, npc.Name, "Nói", "Talk", function() return talk(npc) end })
		end
		if #npcs == 0 then
			local row = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, npcCard)
			local l = label(row, "", 12, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 1, 0), C.sub)
			bi(l, "Không tìm thấy NPC trong map (workspace.NPCs)", "No NPCs found (workspace.NPCs)")
		end
	end

	-- ---------- TRẠNG THÁI VÀ MÁY CHỦ ----------
	-- Tất cả đọc từ client, chỉ hiển thị. Tên object của game lấy theo trí nhớ nên có thể cần chỉnh.
	local statusRows = {}
	local GREEN = Color3.fromRGB(110, 225, 110)
	local function presence(v)
		return v and (isVI() and "Đã xuất hiện" or "Spawned") or (isVI() and "Chưa có" or "Not yet"), v
	end
	local function findIn(parent, needle)
		if not parent then return nil end
		for _, c in ipairs(parent:GetChildren()) do
			if c.Name:lower():find(needle, 1, true) then return c end
		end
	end
	local function mobPresent(names)
		local en = workspace:FindFirstChild("Enemies")
		for _, n in ipairs(names) do
			if (en and en:FindFirstChild(n)) or ReplicatedStorage:FindFirstChild(n) then return true end
		end
		return false
	end
	local function hasItem(name)
		local ch, bp = player.Character, player:FindFirstChildOfClass("Backpack")
		return (ch and ch:FindFirstChild(name)) or (bp and bp:FindFirstChild(name)) or workspace:FindFirstChild(name)
	end
	local MOON = { -- id texture mặt trăng -> % (theo trí nhớ, id lạ sẽ hiện nguyên số)
		["9709149431"] = "100%", ["9709149052"] = "75%", ["9709143733"] = "50%",
		["9709150401"] = "25%", ["9709139597"] = "0%",
	}
	-- Sự kiện sẽ báo bằng thông báo khi xuất hiện (tên object theo trí nhớ, chưa kiểm chứng)
	local function mapHas(needle) return findIn(workspace:FindFirstChild("Map"), needle) ~= nil end
	eventDetectors[#eventDetectors + 1] = { "Leviathan xuất hiện!", "Leviathan has appeared!", function()
		return findIn(workspace:FindFirstChild("SeaBeasts"), "leviathan") ~= nil
	end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Núi lửa / Đảo Tiền Sử xuất hiện!", "Prehistoric Island (volcano) appeared!", function() return mapHas("prehistoric") end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Đảo Mirage xuất hiện!", "Mirage Island has appeared!", function() return mapHas("mystic") end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Frozen Dimension xuất hiện!", "Frozen Dimension has appeared!", function() return mapHas("frozen") end, 3 }
	-- 4 mục đầu (Leviathan, Tiền Sử, Mirage, Frozen) có thêm thông báo "có / không có" và tự bay ra: meta = { tên VI, tên EN, folder, từ khoá }
	eventDetectors[1].meta = { "Leviathan", "Leviathan", "SeaBeasts", "leviathan" }
	eventDetectors[2].meta = { "đảo Tiền Sử (núi lửa)", "Prehistoric Island", "Map", "prehistoric" }
	eventDetectors[3].meta = { "đảo Mirage", "Mirage Island", "Map", "mystic" }
	eventDetectors[4].meta = { "Frozen Dimension", "Frozen Dimension", "Map", "frozen" }
	eventDetectors[#eventDetectors + 1] = { "Elite Hunter xuất hiện!", "Elite Hunter has appeared!", function() return mobPresent({ "Diablo", "Urban", "Deandre" }) end, 300, false }
	eventDetectors[#eventDetectors + 1] = { "Tyrant of the Skies xuất hiện!", "Tyrant of the Skies has appeared!", function() return mobPresent({ "Tyrant of the Skies" }) end, 300, false }
	eventDetectors[#eventDetectors + 1] = { "Cake Prince xuất hiện!", "Cake Prince has appeared!", function() return mobPresent({ "Cake Prince" }) end, 300, false }

	eventDetectors[#eventDetectors + 1] = { "Fist of Darkness / God's Chalice xuất hiện!", "Fist of Darkness / God's Chalice appeared!", function()
		return hasItem("Fist of Darkness") or hasItem("God's Chalice")
	end, 3 } -- chỉ hiện thông báo 3 giây

	local function hms(sec)
		sec = math.max(0, math.floor(sec))
		return string.format("%02d:%02d:%02d", sec // 3600, (sec // 60) % 60, sec % 60)
	end

	local function addStatusRow(card, rows, vi, en, fn)
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, #vi > 28 and 44 or 30), BackgroundTransparency = 1 }, card)
		local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(0.58, 0, 1, 0))
		bi(lbl, vi, en)
		lbl.TextWrapped = true
		lbl.TextTruncate = Enum.TextTruncate.None
		if #vi > 28 then lbl.TextSize = 11 end
		local val = new("TextLabel", {
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0.42, 0, 1, 0), Font = Enum.Font.GothamBold, TextSize = 13, Text = "...",
			TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
		}, row)
		rows[#rows + 1] = { frame = row, name = (vi .. " " .. en):lower() }
		statusRows[#statusRows + 1] = { label = val, fn = fn }
	end

	-- Cập nhật mỗi giây, chỉ khi đang mở đúng tab Trạng thái
	task.spawn(function()
		while gui.Parent do
			if current == "Status" and main.Visible then
				for _, r in ipairs(statusRows) do
					local ok, text, active = pcall(r.fn)
					if ok then
						r.label.Text = tostring(text)
						r.label.TextColor3 = active and GREEN or C.text
					else
						r.label.Text = "?"
						r.label.TextColor3 = C.sub
					end
				end
			end
			task.wait(1)
		end
	end)

	-- ---------- NHÂN VẬT (Character): đội, xuyên vật thể, dịch chuyển NPC / đảo theo từng sea ----------
	-- Danh sách NPC và đảo được quét trực tiếp từ map của sea đang đứng (mỗi sea là 1 place riêng) nên tự đổi theo sea:
	--   NPC  : workspace.NPCs + ReplicatedStorage.NPCs
	--   Đảo  : workspace._WorldOrigin.Locations
	-- Tên folder lấy theo trí nhớ về game, nếu game đổi tên thì sửa ở bảng CHAR_SRC bên dưới.
	local CHAR_SRC = { npcA = "NPCs", npcB = "NPCs", world = "_WorldOrigin", locations = "Locations" }
	local charCfg = cfg.Character
	local charTpToken = 0

	local function charScanNPCs()
		local seen, out = {}, {}
		for _, folder in ipairs({ workspace:FindFirstChild(CHAR_SRC.npcA), ReplicatedStorage:FindFirstChild(CHAR_SRC.npcB) }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					if not seen[n.Name] then seen[n.Name] = true; out[#out + 1] = n.Name end
				end
			end
		end
		table.sort(out)
		return out
	end
	local function charLocations()
		local w = workspace:FindFirstChild(CHAR_SRC.world)
		return w and w:FindFirstChild(CHAR_SRC.locations)
	end
	local function charScanIslands()
		local out = {}
		local loc = charLocations()
		if loc then
			for _, p in ipairs(loc:GetChildren()) do out[#out + 1] = p.Name end
		end
		-- BẢN 20: đánh số đảo, đảo Cake (bánh) luôn là số 1
		table.sort(out, function(a, b)
			local ca, cb = a:lower():find("cake", 1, true) ~= nil, b:lower():find("cake", 1, true) ~= nil
			if ca ~= cb then return ca end
			return a < b
		end)
		for i, nm in ipairs(out) do out[i] = i .. ". " .. nm end
		return out
	end
	local function charFindNPC(name)
		for _, folder in ipairs({ workspace:FindFirstChild(CHAR_SRC.npcA), ReplicatedStorage:FindFirstChild(CHAR_SRC.npcB) }) do
			local m = folder and folder:FindFirstChild(name)
			if m then
				local ok, pivot = pcall(function() return m:GetPivot() end)
				if ok and pivot then return pivot.Position end
			end
		end
	end
	local function charPosOf(inst)
		if not inst then return nil end
		if inst:IsA("BasePart") then return inst.Position end
		local ok, pivot = pcall(function() return inst:GetPivot() end)
		return ok and pivot and pivot.Position or nil
	end
	local function charFindIsland(name)
		name = tostring(name or ""):gsub("^%d+%.%s*", "") -- bỏ số thứ tự "1. "
		local loc = charLocations()
		return charPosOf(loc and loc:FindFirstChild(name))
	end
	local function charFindByNeedle(needles)
		local loc = charLocations()
		local map = workspace:FindFirstChild("Map")
		for _, parent in ipairs({ loc, map }) do
			if parent then
				for _, c in ipairs(parent:GetChildren()) do
					local n = c.Name:lower()
					for _, nd in ipairs(needles) do
						if n:find(nd, 1, true) then return charPosOf(c) end
					end
				end
			end
		end
	end

	-- Bay tới vị trí (tween CFrame, xuyên vật cản trong lúc bay, giữ nhân vật không rơi)
	local function charTeleport(pos)
		local ch = player.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum or hum.Health <= 0 then return false end
		charTpToken = charTpToken + 1
		local my = charTpToken
		local RTf = ENV.HalloweenRT
		if RTf then RTf.flyBusy = true end -- BẢN 20: engine farm đứng yên khi đang bay, không kéo nhân vật về chỗ cũ
		local mv = cfg.Movement or {}
		local speed = math.clamp(tonumber(mv["FastTween Speed"]) or 200, 100, 200)
		local goal = pos + Vector3.new(0, 6, 0)
		local dist = (goal - hrp.Position).Magnitude
		local changed = {}
		for _, d in ipairs(ch:GetDescendants()) do
			if d:IsA("BasePart") and d.CanCollide then changed[#changed + 1] = d; d.CanCollide = false end
		end
		local hold = Instance.new("BodyVelocity")
		hold.Velocity = Vector3.zero
		hold.MaxForce = Vector3.new(1e6, 1e6, 1e6)
		hold.Parent = hrp
		-- BẢN 20: bay theo 3 chặng (lên cao -> ngang -> hạ xuống), mỗi khung hình đặt lại vị trí + xoá vận tốc, tốc độ tối đa 200 để server không kéo lại
		speed = math.min(speed, 200)
		local oldPlat = hum.PlatformStand
		hum.PlatformStand = true
		local cruiseY = math.max(hrp.Position.Y, goal.Y) + 250
		local legs = { Vector3.new(hrp.Position.X, cruiseY, hrp.Position.Z), Vector3.new(goal.X, cruiseY, goal.Z), goal }
		local t0 = os.clock()
		local rot = hrp.CFrame - hrp.CFrame.Position
		for _, target in ipairs(legs) do
			while charTpToken == my and hrp.Parent and hum.Health > 0 and os.clock() - t0 < 150 do
				local delta = target - hrp.Position
				local dmag = delta.Magnitude
				if dmag <= 3 then break end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(dmag, speed * math.min(dt, 0.05))) * rot
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp.AssemblyAngularVelocity = Vector3.zero
			end
		end
		if charTpToken == my and hrp.Parent then hrp.CFrame = CFrame.new(goal) * rot; hrp.AssemblyLinearVelocity = Vector3.zero end
		hum.PlatformStand = oldPlat
		hold:Destroy()
		if RTf and charTpToken == my then RTf.flyBusy = false; RTf.resetSpot = true end
		if not (cfg.Player and cfg.Player["Noclip"]) then
			for _, p in ipairs(changed) do if p.Parent then p.CanCollide = true end end
		end
		return charTpToken == my and hrp.Parent ~= nil
	end

	-- Hàng nút bấm 1 lần (không hỏi xác nhận, dùng cho dịch chuyển)
	local function charButtonRow(card, rows, viName, enName, viVerb, enVerb, fn)
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
		local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, -96, 1, 0))
		bi(lbl, viName, enName)
		rows[#rows + 1] = { frame = row, name = (viName .. " " .. enName):lower() }
		local btn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(88, 24),
			BackgroundColor3 = C.orange, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
			TextSize = 12, AutoButtonColor = true, Text = "",
		}, row)
		corner(btn, 6)
		local busy, token = false, 0
		local function idle()
			busy = false
			btn.Text = isVI() and viVerb or enVerb
			btn.BackgroundColor3 = C.orange
		end
		idle()
		langRefreshers[#langRefreshers + 1] = function() if not busy then idle() end end
		btn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true; token = token + 1
			local my = token
			btn.Text = "..."
			task.spawn(function()
				local ok, res = pcall(fn)
				local good = ok and res == true
				btn.Text = good and (isVI() and "Xong ✓" or "Done ✓") or (isVI() and "Lỗi" or "Error")
				btn.BackgroundColor3 = good and Color3.fromRGB(60, 150, 60) or C.off
				task.wait(2)
				if token == my then idle() end
			end)
		end)
	end

	-- Ô thả xuống (chạm tiêu đề để mở / đóng, chạm 1 dòng để chọn); danh sách quét lại mỗi lần mở
	local function charDropdown(card, rows, viTitle, enTitle, key, getList, emptyVi, emptyEn)
		local ITEM_H, MAX_VIS = 30, 6
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
		local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
		local lbl = label(head, "", 14, UDim2.fromOffset(0, 0), UDim2.new(1, -30, 1, 0), C.sub, true)
		local chev = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1, Text = ">", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 14,
		}, head)
		local list = new("ScrollingFrame", {
			Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = C.bg, BorderSizePixel = 0,
			ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
		}, row)
		corner(list, 8)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)
		local isOpen, items = false, {}
		rows[#rows + 1] = { frame = row, name = (viTitle .. " " .. enTitle):lower() }

		local function title()
			local cur = charCfg[key]
			lbl.Text = (isVI() and viTitle or enTitle) .. ": " .. ((cur and cur ~= "") and cur or "-")
		end
		local function resize()
			local h = isOpen and (math.min(#items, MAX_VIS) * ITEM_H + (#items == 0 and ITEM_H or 0)) or 0
			list.Visible = isOpen
			list.Size = UDim2.new(1, 0, 0, h)
			row.Size = UDim2.new(1, 0, 0, isOpen and (42 + h) or 34)
			chev.Text = isOpen and "v" or ">"
		end
		local function rebuild()
			for _, c in ipairs(list:GetChildren()) do
				if c:IsA("TextButton") or c:IsA("TextLabel") then c:Destroy() end
			end
			items = getList()
			local found = false
			for _, n in ipairs(items) do if n == charCfg[key] then found = true end end
			if not found then charCfg[key] = items[1] or "" end -- giá trị cũ không có ở sea này: về mục đầu
			if #items == 0 then
				local e = label(list, isVI() and emptyVi or emptyEn, 12, UDim2.fromOffset(8, 0), UDim2.new(1, -8, 0, ITEM_H), C.sub)
				e.LayoutOrder = 0
			end
			for i, name in ipairs(items) do
				local b = new("TextButton", {
					LayoutOrder = i, Size = UDim2.new(1, 0, 0, ITEM_H), BackgroundTransparency = 1, AutoButtonColor = false,
					Text = "  " .. name, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.GothamBold, TextSize = 14,
					TextColor3 = (charCfg[key] == name) and C.orange or C.text,
				}, list)
				b.MouseButton1Click:Connect(function()
					charCfg[key] = name
					isOpen = false
					title(); resize()
				end)
			end
		end
		head.MouseButton1Click:Connect(function()
			isOpen = not isOpen
			if isOpen then rebuild() end
			title(); resize()
		end)
		rebuild(); title(); resize()
		langRefreshers[#langRefreshers + 1] = title
		return row
	end

	-- ---------- LOCALPLAYER (v23): xem vật phẩm, mở shop / title / màu, chỉ số, đội, xuyên vật thể, NPC, đảo ----------
	customPages.Character = function(section)
		local colL, colR, rows = newPage(section)
		cfg.Stats = cfg.Stats or {}
		if charCfg["Show Item"] == nil then charCfg["Show Item"] = false end

		local function call(...)
			local r = getRemote("CommF_") or getRemote("CommonF")
			if not r then return false end
			local a = table.pack(...)
			return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
		end
		local function say(vi, en)
			if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, "LocalPlayer", isVI() and vi or en, 4) end
		end

		-- Show Item: liệt kê vật phẩm trong kho + túi đồ
		local itemCard = makeCard(colL, "Show Item", "Show Item")
		addRow(itemCard, "Character", "Show Item", charCfg["Show Item"] == true, rows)
		local listHolder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Visible = false, LayoutOrder = 100 }, itemCard)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) }, listHolder)
		local function collectItems()
			local out, seen = {}, {}
			local function add(name, count)
				if not name or name == "" or seen[name] then return end
				seen[name] = true
				out[#out + 1] = (count and count > 1) and (name .. "  x" .. count) or name
			end
			local ok, inv = call("getInventory")
			if ok and type(inv) == "table" then
				for _, it in pairs(inv) do
					if type(it) == "table" then
						local nm = it.Name or it.name
						if nm then add(tostring(nm), tonumber(it.Count or it.count)) end
					elseif type(it) == "string" then
						add(it)
					end
				end
			end
			for _, holder in ipairs({ player:FindFirstChildOfClass("Backpack"), player.Character }) do
				if holder then
					for _, t in ipairs(holder:GetChildren()) do if t:IsA("Tool") then add(t.Name) end end
				end
			end
			table.sort(out)
			return out
		end
		local function refreshItems()
			for _, c in ipairs(listHolder:GetChildren()) do if c:IsA("TextLabel") then c:Destroy() end end
			if not charCfg["Show Item"] then listHolder.Visible = false return end
			listHolder.Visible = true
			local items = collectItems()
			if #items == 0 then items = { isVI() and "(chưa có vật phẩm / server không trả kho)" or "(no items / server returned nothing)" } end
			for i = 1, math.min(#items, 80) do
				local l = label(listHolder, items[i], 12, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 18), C.text)
				l.LayoutOrder = i
			end
		end
		Hooks["Show Item"] = function() task.spawn(refreshItems) end

		-- Mở giao diện có sẵn của game (Main.FruitShop / Titles / Colors). Tên GUI + remote theo trí nhớ, chưa kiểm chứng trong game.
		local function openMain(guiName, vi, en, prepare)
			if prepare then prepare() end
			local main = playerGui:FindFirstChild("Main")
			local g = main and main:FindFirstChild(guiName)
			if not g then say("Không thấy giao diện " .. vi, "Could not find the " .. en .. " window") return false end
			g.Visible = true
			return true
		end
		local openCard = makeCard(colL, "Shop", "Shop")
		charButtonRow(openCard, rows, "Open Devil Fruit Shop", "Open Devil Fruit Shop", "Open", "Open", function()
			return openMain("FruitShop", "shop trái", "fruit shop", function() call("GetFruits", false) end)
		end)
		charButtonRow(openCard, rows, "Open Devil Fruit Shop Mirage", "Open Devil Fruit Shop Mirage", "Open", "Open", function()
			return openMain("FruitShop", "shop trái Mirage", "Mirage fruit shop", function() call("GetFruits", true) end)
		end)
		charButtonRow(openCard, rows, "Open Title", "Open Title", "Open", "Open", function()
			return openMain("Titles", "Title", "Titles", function() call("getTitles") end)
		end)
		charButtonRow(openCard, rows, "Open Color", "Open Color", "Open", "Open", function()
			return openMain("Colors", "bảng màu", "color window")
		end)

		-- Chỉ số
		local statCard = makeCard(colL, "Select Stats", "Select Stats")
		addRow(statCard, "Stats", "Auto Stats", cfg.Stats["Auto Stats"] == true, rows)
		for _, k in ipairs({ "Melee", "Defense", "Sword", "Gun", "Fruit" }) do
			addRow(statCard, "Stats", "Stat " .. k, cfg.Stats["Stat " .. k] == true, rows)
		end

		-- Đội + xuyên vật thể
		local teamCard = makeCard(colR, "Team", "Team")
		charDropdown(teamCard, rows, "Select Team", "Select Team", "Select Team", function() return { "Pirates", "Marines" } end, "", "")
		charButtonRow(teamCard, rows, "Change Team", "Change Team", "Change", "Change", function()
			return (call("SetTeam", charCfg["Select Team"]))
		end)
		addRow(teamCard, "Player", "Noclip", cfg.Player and cfg.Player["Noclip"] or false, rows)

		-- NPC
		local npcCard = makeCard(colR, "NPC", "NPCs")
		charDropdown(npcCard, rows, "Select NPC", "Select NPC", "Select Npc", charScanNPCs, "Không thấy NPC ở sea này", "No NPC found in this sea")
		charButtonRow(npcCard, rows, "Teleport To NPC", "Teleport To NPC", "Go", "Go", function()
			local name = charCfg["Select Npc"]
			local pos = name and charFindNPC(name)
			if not pos then say("Không tìm thấy vị trí NPC (chưa tải map?)", "NPC position not found (map not loaded?)") return false end
			return charTeleport(pos)
		end)

		-- Ngôn ngữ (chuyển từ tab Cài đặt sang đây)
		local langCard = makeCard(colR, "Language", "Language")
		addRow(langCard, "Setting", "Language", cfg.Setting["Language"], rows)

		-- Dừng bay (làm lại): bấm 1 lần là dừng HẲN.
		--  * huỷ mọi vòng bay đang chạy (farm, nhận nhiệm vụ, boss, raid, dịch chuyển tab Nhân vật...)
		--  * tắt các công tắc tự bay (Start Farm, Auto Farm..., Summon..., Fly) và đổi lại hình công tắc trên menu
		--  * gỡ BodyVelocity / BodyPosition / BodyGyro, bỏ neo, về trạng thái đứng bình thường
		local flyCard = makeCard(colR, "Fly", "Fly")
		charButtonRow(flyCard, rows, "Dừng bay (Click)", "Stop Fly (Click)", "Stop", "Stop", function()
			ENV.HalloweenRT = ENV.HalloweenRT or {}
			local RT = ENV.HalloweenRT
			RT.stopStamp = os.clock() -- mọi vòng bay bắt đầu TRƯỚC lúc này tự thoát
			charTpToken = charTpToken + 1
			RT.flyBusy, RT.bossSummoning, RT.seaFighting = false, false, false
			RT.resetSpot, RT.travelSince, RT.atSpawnSince = true, nil, nil
			local offKeys = { "Fly" }
			for secName, sec in pairs(cfg) do
				if type(sec) == "table" and secName ~= "Setting" and secName ~= "Customize" and secName ~= "Setting Farm" then
					for k, v in pairs(sec) do
						if v == true and type(k) == "string" and not k:find("^Ignore") and (k:find("^Start Farm") or k:find("^Auto Farm") or k:find("^Summon")
							or k:find("^Auto Elite") or k:find("^Auto Collect") or k:find("^Auto Chest") or k == "Fly") then
							sec[k] = false
							local list = ENV.HalloweenPaint and ENV.HalloweenPaint[secName .. "|" .. k]
							if list then for _, f in ipairs(list) do pcall(f, false) end end
							fireHook(k)
						end
					end
				end
			end
			if ENV.HalloweenStopFly then pcall(ENV.HalloweenStopFly) end
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if not hrp then return false end
			for _, o in ipairs(hrp:GetChildren()) do
				if o:IsA("BodyVelocity") or o:IsA("BodyPosition") or o:IsA("BodyGyro") or o:IsA("BodyForce") or o:IsA("LinearVelocity")
					or o:IsA("AlignPosition") or o:IsA("AlignOrientation") or o:IsA("VectorForce") then o:Destroy() end
			end
			pcall(function() hrp.Anchored = false end)
			if hum then hum.PlatformStand = false; hum.Sit = false end
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
			if ENV.HalloweenNotify then ENV.HalloweenNotify("Fly", isVI() and "Đã dừng bay và tắt các chế độ tự bay / farm" or "Stopped flying and turned off auto-fly / farm modes", 3) end
			return true
		end)

		-- Đảo
		local isleCard = makeCard(colR, "Island", "Island")
		charDropdown(isleCard, rows, "Select Island", "Select Island", "Select Island", charScanIslands, "Không thấy đảo ở sea này", "No island found in this sea")
		charButtonRow(isleCard, rows, "Teleport To Island", "Teleport To Island", "Go", "Go", function()
			local name = charCfg["Select Island"]
			local pos = name and charFindIsland(name)
			if not pos then return false end
			return charTeleport(pos)
		end)
		charButtonRow(isleCard, rows, "Teleport Mirage", "Teleport Mirage", "Go", "Go", function()
			local pos = charFindByNeedle({ "mirage", "mystic" })
			if not pos then say("Đảo Mirage chưa xuất hiện", "Mirage Island has not spawned") return false end
			return charTeleport(pos)
		end)
		charButtonRow(isleCard, rows, "Teleport Prehistoric Island", "Teleport Prehistoric Island", "Go", "Go", function()
			local pos = charFindByNeedle({ "prehistoric" })
			if not pos then say("Đảo Tiền Sử chưa xuất hiện", "Prehistoric Island has not spawned") return false end
			return charTeleport(pos)
		end)
		charButtonRow(isleCard, rows, "Reset rồi bay tới đảo đã chọn", "Reset then fly to selected island", "Go", "Go", function()
			local name = charCfg["Select Island"]
			if not name or name == "" then say("Chưa chọn đảo", "No island selected") return false end
			local old = player.Character
			local hum0 = old and old:FindFirstChildOfClass("Humanoid")
			if not hum0 or hum0.Health <= 0 then return false end
			charTpToken = charTpToken + 1
			if ENV.HalloweenHaltFarm then pcall(ENV.HalloweenHaltFarm) end
			hum0.Health = 0
			local t0, new = os.clock(), nil
			repeat
				task.wait(0.3)
				local c = player.Character
				local h = c and c:FindFirstChildOfClass("Humanoid")
				if c and c ~= old and h and h.Health > 0 and c:FindFirstChild("HumanoidRootPart") then new = c end
			until new or os.clock() - t0 > 25
			if not new then return false end
			task.wait(2) -- chờ map tải quanh điểm hồi sinh
			local pos = charFindIsland(name)
			if not pos then say("Không thấy đảo ở sea này", "No island found in this sea") return false end
			return charTeleport(pos)
		end)
	end

	-- ---------- HOLD AND SELECT SKILL (v23): tách khỏi Setting Farm ----------
	customPages.Skills = function(section)
		local colL, colR, rows = newPage(section)
		local sk = cfg.Skills
		local sel = makeCard(colL, "Select Skill", "Select Skill")
		local KINDS = {
			{ "Select Skills Blox Fruit", "Trái ác quỷ (Blox Fruit)", "Blox Fruit", { "Z", "X", "C", "V", "F" } },
			{ "Select Skills Melee", "Cận chiến (Melee)", "Melee", { "Z", "X", "C", "V" } },
			{ "Select Skills Sword", "Kiếm (Sword)", "Sword", { "Z", "X", "C", "V" } },
			{ "Select Skills Gun", "Súng (Gun)", "Gun", { "Z", "X", "C", "V" } },
		}
		for _, kind in ipairs(KINDS) do
			sk[kind[1]] = sk[kind[1]] or {}
			local row = new("Frame", { Size = UDim2.new(1, 0, 0, 60), BackgroundTransparency = 1 }, sel)
			local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 24), C.text, true)
			bi(lbl, kind[2], kind[3])
			local bar = new("Frame", { Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, row)
			new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, bar)
			for i, k in ipairs(kind[4]) do
				local b = new("TextButton", {
					LayoutOrder = i, Size = UDim2.fromOffset(40, 28), Text = k, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false,
				}, bar)
				corner(b, 6)
				stroke(b, C.border, 1)
				local function paint()
					local on = sk[kind[1]][k] == true
					b.BackgroundColor3 = on and C.orange or C.bg
					b.TextColor3 = on and Color3.new(1, 1, 1) or C.sub
				end
				paint()
				b.MouseButton1Click:Connect(function()
					sk[kind[1]][k] = not (sk[kind[1]][k] == true)
					paint()
				end)
			end
			rows[#rows + 1] = { frame = row, name = (kind[2] .. " " .. kind[3]):lower() }
		end

		local hold = makeCard(colR, "Hold Skill", "Hold Skill")
		addRow(hold, "Skills", "Holding Skill", sk["Holding Skill"] == true, rows)
		for _, k in ipairs({ "Hold Z", "Hold X", "Hold C", "Hold V" }) do
			addRow(hold, "Skills", k, tonumber(sk[k]) or 0, rows)
		end
		local mode = makeCard(colR, "Skill Mode", "Skill Mode")
		local sf = cfg["Setting Farm"]
		addRow(mode, "Setting Farm", "Use Skills + M1", sf["Use Skills + M1"] == true, rows)
		addRow(mode, "Setting Farm", "Use skill fast dont hold", sf["Use skill fast dont hold"] == true, rows)
		addRow(mode, "Setting Farm", "Skill Delay", tonumber(sf["Skill Delay"]) or 0, rows)
	end

	-- ---------- STATUS AND SERVER (v23) ----------
	do
		local TeleportService = game:GetService("TeleportService")
		local HttpService = game:GetService("HttpService")
		local UUID = "%x%x%x%x%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%-%x%x%x%x%x%x%x%x%x%x%x%x"
		local stCfg = cfg.Status
		if stCfg["Spam Join"] == nil then stCfg["Spam Join"] = false end
		if stCfg["Input JobId"] == nil then stCfg["Input JobId"] = "" end

		local function say(vi, en)
			if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, "Server", isVI() and vi or en, 4) end
		end
		-- Nhận JobId (UUID): dán nguyên đoạn chữ cũng được, script tự lấy chuỗi UUID trong đó
		local function parseJobId(text)
			text = tostring(text or "")
			local id = text:match(UUID)
			if id then return id end
			local raw = (text:gsub("%s", ""):gsub("[\"']", ""))
			if #raw >= 8 then return raw end
			return nil
		end
		local function httpGet(url)
			local ok, body = pcall(function() return game:HttpGet(url) end)
			if ok and type(body) == "string" and body ~= "" then return body end
			local req = (type(syn) == "table" and syn.request) or http_request or request
			if type(req) == "function" then
				local ok2, res = pcall(req, { Url = url, Method = "GET" })
				if ok2 and type(res) == "table" and type(res.Body) == "string" then return res.Body end
			end
		end
		local function fetchServers(order)
			local list, cursor = {}, ""
			for _ = 1, 3 do
				local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100%s"):format(game.PlaceId, order, cursor ~= "" and ("&cursor=" .. cursor) or "")
				local body = httpGet(url)
				if not body then break end
				local ok, data = pcall(function() return HttpService:JSONDecode(body) end)
				if not ok or type(data) ~= "table" or type(data.data) ~= "table" then break end
				for _, sv in ipairs(data.data) do
					local playing, maxp = tonumber(sv.playing) or 0, tonumber(sv.maxPlayers) or 12
					if sv.id and sv.id ~= game.JobId and playing < maxp - 1 then list[#list + 1] = { id = sv.id, playing = playing } end
				end
				if type(data.nextPageCursor) ~= "string" then break end
				cursor = data.nextPageCursor
			end
			return list
		end
		local function joinId(id)
			if not id or id == game.JobId then return false end
			return (pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, id, player) end))
		end
		local hopping = false
		local function hopWith(lessPeople)
			if hopping then return false end
			hopping = true
			task.delay(15, function() hopping = false end)
			local list = fetchServers("Asc") -- Asc = server ít người trước
			if #list == 0 then
				say("Không lấy được danh sách server", "Could not get the server list")
				hopping = false
				return false
			end
			local pick
			if lessPeople then
				table.sort(list, function(a, b) return a.playing < b.playing end)
				local lowest = list[1].playing
				local pool = {}
				for _, s in ipairs(list) do if s.playing <= lowest + 1 then pool[#pool + 1] = s end end
				pick = pool[math.random(#pool)]
			else
				pick = list[math.random(#list)]
			end
			say("Đang sang server (" .. pick.playing .. " người)", "Hopping to a server (" .. pick.playing .. " players)")
			return joinId(pick.id)
		end

		-- Spam Join: cứ vài giây lại thử vào JobId đã nhập cho tới khi vào được
		task.spawn(function()
			while gui.Parent do
				if stCfg["Spam Join"] then
					local id = parseJobId(stCfg["Input JobId"])
					if id and id ~= game.JobId then joinId(id) end
					task.wait(2.5)
				else
					task.wait(0.5)
				end
			end
		end)
		pcall(function()
			TeleportService.TeleportInitFailed:Connect(function(_, result)
				if stCfg["Spam Join"] then say("Vào server lỗi: " .. tostring(result), "Join failed: " .. tostring(result)) end
			end)
		end)

		local function inputRow(card, rows, viName, enName, placeholder)
			local row = new("Frame", { Size = UDim2.new(1, 0, 0, 66), BackgroundTransparency = 1 }, card)
			local lbl = label(row, "", 12, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 28))
			bi(lbl, viName, enName)
			lbl.TextWrapped = true
			lbl.TextTruncate = Enum.TextTruncate.None
			local box = new("TextBox", {
				Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = C.bg,
				Text = tostring(stCfg["Input JobId"] or ""), PlaceholderText = placeholder or "", PlaceholderColor3 = C.sub,
				TextColor3 = C.yellow, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
				TextTruncate = Enum.TextTruncate.AtEnd,
			}, row)
			corner(box, 6)
			stroke(box, C.border, 1)
			box.FocusLost:Connect(function() stCfg["Input JobId"] = box.Text end)
			rows[#rows + 1] = { frame = row, name = (viName .. " " .. enName):lower() }
			return box
		end

		-- Trang Status And Server (đặt ở cuối khối vì dùng charButtonRow)
		customPages.Status = function(section)
			local colL, colR, rows = newPage(section)

			local timer = makeCard(colL, "Timer", "Timer")
			addStatusRow(timer, rows, "Server Timer", "Server Timer", function() return hms(workspace.DistributedGameTime), false end)
			addStatusRow(timer, rows, "Fist of Darkness / God's Chalice: server đã đủ 4 tiếng chưa (dự tính)", "Fist of Darkness / God's Chalice: server 4h old yet? (estimate)", function()
				if hasItem("Fist of Darkness") or hasItem("God's Chalice") then return presence(true) end
				local need = 4 * 3600 -- server cần chạy đủ 4 tiếng
				local up = workspace.DistributedGameTime
				if up >= need then return isVI() and "Server đã đủ 4 tiếng" or "Server is over 4 hours old", true end
				local left = need - up
				return string.format((isVI() and "Chưa đủ 4 tiếng, còn ~%d:%02d:%02d" or "Under 4h, ~%d:%02d:%02d left"), left // 3600, (left % 3600) // 60, left % 60), false
			end)

			local ev = makeCard(colL, "Events", "Events")
			addStatusRow(ev, rows, "Elite Hunter", "Elite Hunter", function() return presence(mobPresent({ "Diablo", "Urban", "Deandre" })) end)
			addStatusRow(ev, rows, "Tyrant Eyes", "Tyrant Eyes", function()
				if mobPresent({ "Tyrant of the Skies" }) then return presence(true) end
				local n, en = 0, workspace:FindFirstChild("Enemies")
				if en then
					for _, m in ipairs(en:GetChildren()) do
						local nm = m.Name:lower()
						if nm:find("tyrant", 1, true) and nm:find("eye", 1, true) then n = n + 1 end
					end
				end
				return (isVI() and "Mắt còn: " or "Eyes left: ") .. n, n > 0
			end)
			-- Cake Prince: số quái còn phải đánh để triệu hồi. Hỏi server qua remote CakePrinceSpawner (không truyền true = chỉ hỏi, không triệu hồi).
			-- Cách server trả lời lấy theo trí nhớ, chưa kiểm chứng: lấy số đầu tiên trong chuỗi trả về; không đọc được thì hiện "?".
			local cakeLeft, cakeAt = nil, -100
			addStatusRow(ev, rows, "Cake Prince: số quái cần đánh để triệu hồi", "Cake Prince: mobs left to summon", function()
				if mobPresent({ "Cake Prince" }) then return presence(true) end
				if os.clock() - cakeAt > 6 then
					cakeAt = os.clock()
					task.spawn(function()
						local r = getRemote("CommF_")
						if not r then return end
						local ok, res = pcall(function() return r:InvokeServer("CakePrinceSpawner") end)
						if ok and res ~= nil then cakeLeft = tonumber(tostring(res):match("%d+")) end
					end)
				end
				return cakeLeft and tostring(cakeLeft) or "?", false
			end)
			addStatusRow(ev, rows, "Trăng", "Moon", function()
				-- đọc đúng mặt trăng đang có trong server: quét mọi Sky trong Lighting, ưu tiên cái có id trăng đã biết
				local id
				for _, o in ipairs(Lighting:GetChildren()) do
					if o:IsA("Sky") then
						local n = tostring(o.MoonTextureId):match("(%d%d%d%d%d+)")
						if n and (not id or MOON[n]) then id = n end
					end
				end
				if not id then return "?", false end
				local ct = Lighting.ClockTime
				local night = ct >= 18 or ct < 5.5
				local phase = MOON[id] or ((isVI() and "Trăng lạ " or "Unknown moon ") .. id)
				return phase .. (night and (isVI() and " (đang đêm)" or " (night)") or (isVI() and " (đang ngày)" or " (day)")), MOON[id] == "100%" and night
			end)
			addStatusRow(ev, rows, "Leviathan", "Leviathan", function() return presence(findIn(workspace:FindFirstChild("SeaBeasts"), "leviathan") ~= nil) end)
			addStatusRow(ev, rows, "Mirage Island", "Mirage Island", function() return presence(findIn(workspace:FindFirstChild("Map"), "mystic") ~= nil) end)

			local sv = makeCard(colR, "Server", "Server")
			inputRow(sv, rows, "Input JobId", "Input JobId", "JobId")
			addRow(sv, "Status", "Spam Join", stCfg["Spam Join"] == true, rows)
			charButtonRow(sv, rows, "Join JobId", "Join JobId", "Join", "Join", function()
				local id = parseJobId(stCfg["Input JobId"])
				if not id then say("Chưa nhập JobId hợp lệ", "Enter a valid JobId first") return false end
				return joinId(id)
			end)
			charButtonRow(sv, rows, "Copy JobId", "Copy JobId", "Copy", "Copy", function()
				if type(setclipboard) == "function" then setclipboard(game.JobId) return true end
				if type(toclipboard) == "function" then toclipboard(game.JobId) return true end
				say("Executor không hỗ trợ copy. JobId: " .. game.JobId, "Executor has no clipboard. JobId: " .. game.JobId)
				return false
			end)
			charButtonRow(sv, rows, "Hop Server", "Hop Server", "Hop", "Hop", function() return hopWith(false) end)
			charButtonRow(sv, rows, "Hop Server Less People", "Hop Server Less People", "Hop", "Hop", function() return hopWith(true) end)
		end
	end
end

local tabButtons = {}
local function selectTab(section)
	if current then pages[current].frame.Visible = false; tabButtons[current].BackgroundColor3 = C.panel end
	if not pages[section] then (customPages[section] or buildPage)(section) end
	current = section
	pages[section].frame.Visible = true
	tabButtons[section].BackgroundColor3 = Color3.fromRGB(120, 60, 10)
	title.Text = tabName(section)
	search.Text = ""
end

-- Đưa mọi tuỳ chọn về giá trị mặc định ban đầu (ENV.HalloweenDefaults), áp dụng ngay (gọi hook), rồi dựng lại các trang menu.
ENV.HalloweenResetDefaults = function()
	local defs = ENV.HalloweenDefaults
	if type(defs) ~= "table" then return end
	local KEEP = { -- dữ liệu riêng của người dùng: không đặt lại
		Setting = { ["Language"] = true, ["Script URL"] = true, ["Script File"] = true, ["Auto Load Script"] = true },
		Webhook = { ["Fruit Webhook URL"] = true },
	}
	local function copy(v)
		if type(v) ~= "table" then return v end
		local t = {}
		for k, x in pairs(v) do t[k] = copy(x) end
		return t
	end
	local changed = {}
	for sectionName, sectionDef in pairs(defs) do
		local live = cfg[sectionName]
		if type(sectionDef) == "table" and type(live) == "table" then
			for key, dv in pairs(sectionDef) do
				if not (KEEP[sectionName] and KEEP[sectionName][key]) then
					if type(dv) == "table" then
						live[key] = copy(dv)
					elseif live[key] ~= dv then
						live[key] = dv
						changed[#changed + 1] = key
					end
				end
			end
		end
	end
	if type(cfg.Farm) == "table" then cfg.Farm["Auto Accept Quest Level"] = true; cfg.Farm["Auto Quest"] = true; cfg.Farm["Accept Quest Once"] = true end
	for _, key in ipairs(changed) do fireHook(key) end
	-- dựng lại các trang để công tắc / ô số hiện đúng giá trị mới
	local cur = current
	for name, p in pairs(pages) do
		pcall(function() p.frame:Destroy() end)
		pages[name] = nil
	end
	current = nil
	selectTab(cur or "Farm")
	if applyLanguage then pcall(applyLanguage) end
	if ENV.HalloweenNotify then
		ENV.HalloweenNotify("Setting", isVI() and "Đã đưa tất cả tuỳ chọn về mặc định." or "All options were reset to default.", 5)
	end
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	if not current then return end
	local q = search.Text:lower()
	for _, r in ipairs(pages[current].rows) do
		r.frame.Visible = (q == "" or r.name:find(q, 1, true) ~= nil) and (not r.show or r.show())
	end
end)

local order = {
	"Shop", "Status", "Character", -- các tab trên cùng
	"Setting Farm", "Farm", "Skills", "Melee", "Escape",
	"Stats", "Player", "Movement", "Quest", "Boss", "Fruit", "Sword",
	"Inventory", "Haki", "Observation", "Race", "Draco",
	"SeaEvent", "Prehistoric",
	"Items", "Hop", "ESP", "PvP", "Webhook", "Setting", "Misc",
}
local icons = {
	Shop = "🛒", Status = "📡", Character = "🧍", Skills = "🎯",
	Setting = "🌐", Farm = "🌾", ["Setting Farm"] = "⚙", PvP = "⚔", Player = "👤",
	Movement = "📍", Quest = "📜", Boss = "💀", Fruit = "🍎", Sword = "🗡", Raid = "🔥",
	Fishing = "🎣", Chest = "📦", Items = "🎒", Hop = "🔄", ESP = "👁", Webhook = "🔔", Misc = "🎃",
	Escape = "🛡", Stats = "📊", Inventory = "🎒", Observation = "👁", Race = "🧬",
	SeaEvent = "🌊", Leviathan = "🐋", Mirage = "🌫", Kitsune = "🦊", Prehistoric = "🌋",
}

for _, section in ipairs(order) do
	if type(cfg[section]) == "table" and not MERGED[section] then
		local b = new("TextButton", {
			Size = UDim2.new(1, -4, 0, 32), BackgroundColor3 = C.panel, AutoButtonColor = true,
			Text = "  " .. (icons[section] or "🎃") .. "  " .. tabName(section), TextColor3 = C.text,
			Font = Enum.Font.Gotham, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		}, tabList)
		corner(b, 8)
		tabButtons[section] = b
		b.MouseButton1Click:Connect(function() selectTab(section) end)
	end
end

applyLanguage = function()
	for section, b in pairs(tabButtons) do
		b.Text = "  " .. (icons[section] or "🎃") .. "  " .. tabName(section)
	end
	if current then title.Text = tabName(current) end
	for _, ct in ipairs(cardTitles) do ct.label.Text = "🎃 " .. tabName(ct.section) end
	for _, l in ipairs(localized) do l.label.Text = isVI() and l.vi or l.en end
	for _, f in ipairs(langRefreshers) do pcall(f) end
	search.PlaceholderText = isVI() and "Tìm kiếm" or "Search"
end
applyLanguage()
selectTab("Farm")

-- ===== Thông báo kiểu toast (góc dưới bên phải): logo Halloween + tiêu đề + nội dung + nút X =====
-- Dùng: ENV.HalloweenNotify("Tiêu đề phụ", "Nội dung", 6)  (giây; 0 = không tự tắt)
local notify
do
	local TOAST_MAX = 4
	local vp = gui.AbsoluteSize
	local W = math.clamp((vp.X > 0 and vp.X or 700) - 24, 240, 340)
	local holder = new("Frame", {
		Name = "HalloweenToasts", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -12),
		Size = UDim2.new(0, W, 1, -24), BackgroundTransparency = 1, Active = false, ZIndex = 200,
	}, gui)
	new("UIListLayout", {
		Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right,
	}, holder)
	local counter = 0

	notify = function(subtitle, text, duration)
		counter = counter + 1
		-- giữ tối đa TOAST_MAX thông báo: bỏ cái cũ nhất
		local existing = {}
		for _, c in ipairs(holder:GetChildren()) do
			if c:IsA("Frame") then existing[#existing + 1] = c end
		end
		table.sort(existing, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
		while #existing >= TOAST_MAX do existing[1]:Destroy(); table.remove(existing, 1) end

		local wrap = new("Frame", {
			LayoutOrder = counter, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, ZIndex = 200,
		}, holder)
		local card = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(0, W + 20, 0, 0),
			BackgroundColor3 = C.bg, BackgroundTransparency = 0.05, ZIndex = 201,
		}, wrap)
		corner(card, 12)
		stroke(card, C.border, 2)
		new("UIPadding", {
			PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
			PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12),
		}, card)
		new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, card)

		local head = new("Frame", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, ZIndex = 202 }, card)
		local icon = new("ImageLabel", {
			Size = UDim2.fromOffset(34, 34), BackgroundColor3 = LOGO_ORANGE, Image = "rbxassetid://105974078675706",
			ScaleType = Enum.ScaleType.Fit, ZIndex = 203,
		}, head)
		corner(icon, 17)
		new("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(44, 0), Size = UDim2.new(1, -44 - 30, 1, 0),
			Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = C.text, RichText = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 203,
			Text = '<font color="#FF8C14">Halowinscript beta</font> ' .. (subtitle or ""),
		}, head)
		local close = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(26, 26),
			BackgroundTransparency = 1, Text = "✕", TextColor3 = C.text, Font = Enum.Font.GothamBold,
			TextSize = 18, ZIndex = 204,
		}, head)
		new("TextLabel", {
			LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			Font = Enum.Font.Gotham, TextSize = 14, TextColor3 = C.text, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 202,
			Text = text or "",
		}, card)

		TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play()
		local dismissed = false
		local function dismiss()
			if dismissed then return end
			dismissed = true
			local tw = TweenService:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0, W + 20, 0, 0) })
			tw.Completed:Connect(function() if wrap.Parent then wrap:Destroy() end end)
			tw:Play()
		end
		close.MouseButton1Click:Connect(dismiss)
		local secs = duration == nil and 6 or duration
		if secs > 0 then task.delay(secs, dismiss) end
		return dismiss -- gọi để tắt thông báo bằng code
	end
end
ENV.HalloweenNotify = function(...) pcall(notify, ...) end

-- Thông báo khởi động (không có thanh loading)
if isVI() then
	notify("UI", "Menu đã sẵn sàng. Bấm nút logo ở cạnh trái màn hình để ẩn/hiện menu.", 8)
	task.delay(0.4, function() notify("", "Chúc bạn chơi vui! 🎃", 6) end)
else
	notify("UI", "Menu is ready. Press the logo button on the left of the screen to show/hide the menu.", 8)
	task.delay(0.4, function() notify("", "Have fun! 🎃", 6) end)
end

-- ===== Thông báo vật phẩm + sự kiện =====
-- Vật phẩm mới vào túi đồ -> báo 6 giây. Sự kiện/đảo xuất hiện -> báo và giữ cho tới khi sự kiện biến mất thì tự tắt (tối đa 5 phút).
do
	local function on(key) return cfg.Setting[key] ~= false end
	-- Thông báo đảo (Leviathan / Tiền Sử / Mirage / Frozen) chỉ hiện khi đang hop server tìm đảo VÀ bật "Tự bay ra đảo"
	local HOP_FIND = { "Auto Find Leviathan", "Auto Find Mirage", "Auto Find Prehistoric Island", "Auto Find Kitsune Island", "Hop Server Kitsune Island", "Auto Find Leviathan Gate" }
	local function islandNoticeOn()
		if cfg.Setting["Event Fly To Island"] ~= true then return false end
		for _, sec in pairs(cfg) do
			if type(sec) == "table" then
				for _, k in ipairs(HOP_FIND) do if sec[k] == true then return true end end
			end
		end
		return false
	end

	-- Vật phẩm: chỉ báo khi có vật phẩm MỚI vào túi đồ (nhặt hoặc boss rơi).
	-- Cầm / cất vũ khí chỉ chuyển cùng 1 vật phẩm giữa Character và Backpack (vừa bị lấy ra ở container kia) nên không báo.
	-- Hồi sinh làm game tạo lại cả túi đồ: 6 giây đầu sau khi nhân vật xuất hiện không báo.
	local removedAt = {}
	local graceUntil = os.clock() + 6
	local function noteTool(t, announce)
		if not t:IsA("Tool") or not announce or not on("Item Notifications") then return end
		if os.clock() < graceUntil then return end
		local gone = removedAt[t.Name]
		if gone and os.clock() - gone < 4 then return end
		-- chỉ báo vật phẩm MỚI: đang có sẵn 1 cái cùng tên thì bỏ qua
		for _, h in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if h then
				for _, o in ipairs(h:GetChildren()) do
					if o ~= t and o:IsA("Tool") and o.Name == t.Name then return end
				end
			end
		end
		notify("", (isVI() and "Đã nhận vật phẩm: " or "Item obtained: ") .. t.Name, 6)
	end
	local function watchContainer(c)
		track(c.ChildAdded:Connect(function(t) noteTool(t, true) end))
		track(c.ChildRemoved:Connect(function(t)
			if t:IsA("Tool") then removedAt[t.Name] = os.clock() end
		end))
	end
	local bp = player:FindFirstChildOfClass("Backpack")
	if bp then watchContainer(bp) end
	if player.Character then watchContainer(player.Character) end
	track(player.CharacterAdded:Connect(function(ch)
		graceUntil = os.clock() + 6
		watchContainer(ch)
		local newBp = player:WaitForChild("Backpack", 10)
		if newBp then watchContainer(newBp) end
	end))

	-- Trái ác quỷ rơi ngoài map
	track(workspace.ChildAdded:Connect(function(o)
		if o:IsA("Tool") and o.Name:find("Fruit", 1, true) and on("Event Notifications") then
			notify("", (isVI() and "Trái ác quỷ xuất hiện: " or "Fruit spawned: ") .. o.Name, 8)
		end
	end))

	-- Sự kiện / đảo
	local active = {} -- [i] = hàm tắt thông báo đang hiện
	local absentShown = {} -- [i] = đã báo "không có" cho mục này
	local function flyToMeta(m)
		local ch = player.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local folder = workspace:FindFirstChild(m[3])
		if not (hrp and folder) then return end
		local obj
		for _, c in ipairs(folder:GetChildren()) do
			if c.Name:lower():find(m[4], 1, true) then obj = c break end
		end
		local part = obj and (obj:IsA("BasePart") and obj or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true))
		if not part then return end
		local target = part.Position + Vector3.new(0, 150, 0)
		local dist = (hrp.Position - target).Magnitude
		game:GetService("TweenService"):Create(hrp, TweenInfo.new(math.max(0.5, dist / 200), Enum.EasingStyle.Linear), { CFrame = CFrame.new(target) }):Play()
	end
	task.spawn(function()
		task.wait(3) -- chờ game tải xong
		local scans = 0
		while gui.Parent do
			scans = scans + 1
			for i, ev in ipairs(eventDetectors) do
				local ok, present = pcall(ev[3])
				present = ok and present and true or false
				if ev.meta and not present and not absentShown[i] and scans >= 3 then
					absentShown[i] = true -- báo 1 lần: server này không có
					if on("Event Notifications") and islandNoticeOn() then
						notify("", isVI() and ("Không có " .. ev.meta[1] .. " ở server này") or ("No " .. ev.meta[2] .. " in this server"), 5)
					end
				elseif ev.meta and present then
					absentShown[i] = nil
				end
				if ev[5] == false then
					-- boss trong server: không hiện thông báo, chỉ hiện trong menu (tab Trạng thái và máy chủ)
				elseif present and not active[i] then
					if on("Event Notifications") and (not ev.meta or islandNoticeOn()) then
						local m = ev.meta
						active[i] = notify("", m and (isVI() and ("Có " .. m[1] .. " ở server này!") or ("Found " .. m[2] .. " in this server!")) or (isVI() and ev[1] or ev[2]), ev[4] or 300)
					else
						active[i] = function() end -- tắt thông báo thì vẫn đánh dấu đã thấy
					end
					if ev.meta and on("Event Fly To Island") then pcall(flyToMeta, ev.meta) end
				elseif not present and active[i] then
					pcall(active[i])
					active[i] = nil
				end
			end
			task.wait(2)
		end
	end)
end

-- ===== Hộp thoại cảnh báo khi xóa menu =====
local confirmOverlay
showDeleteConfirm = function()
	if confirmOverlay and confirmOverlay.Parent then return end
	local vi = isVI()
	confirmOverlay = new("Frame", {
		Name = "DeleteConfirm", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.45, Active = true, ZIndex = 200,
	}, gui)
	local box = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(340, 176), BackgroundColor3 = C.bg, ZIndex = 201,
	}, confirmOverlay)
	corner(box, 14)
	fireStroke(box, 2.5)
	new("UIScale", { Scale = math.clamp(menuScale.Scale + 0.1, 0.7, 1) }, box)
	local function t(text, size, y, h, col, bold)
		local l = label(box, text, size, UDim2.fromOffset(16, y), UDim2.new(1, -32, 0, h), col, bold)
		l.ZIndex = 202; l.TextWrapped = true; l.TextTruncate = Enum.TextTruncate.None
		l.TextYAlignment = Enum.TextYAlignment.Top
		return l
	end
	t(vi and "⚠ Cảnh báo" or "⚠ Warning", 18, 12, 26, C.yellow, true)
	t(vi and "Bạn có chắc muốn XÓA menu không? Menu sẽ bị xóa hẳn, muốn dùng lại phải chạy lại script."
		or "Are you sure you want to DELETE the menu? It will be removed completely and you must re-run the script to use it again.",
		13, 44, 66, C.text, false)
	local function btn(text, x, bg, cb)
		local b = new("TextButton", {
			Position = UDim2.new(x, x == 0 and 16 or 8, 1, -46), Size = UDim2.new(0.5, -24, 0, 34),
			BackgroundColor3 = bg, Text = text, TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold, TextSize = 14, ZIndex = 202,
		}, box)
		corner(b, 10)
		stroke(b, C.border, 1)
		b.MouseButton1Click:Connect(cb)
		return b
	end
	btn(vi and "Hủy" or "Cancel", 0, C.panel, function() confirmOverlay:Destroy() end)
	btn(vi and "Xóa menu" or "Delete", 0.5, Color3.fromRGB(170, 40, 20), function()
		destroyMenu()
	end)
end

-- ===== Phím tắt ẩn/hiện menu =====
local keyName = (cfg.Setting and cfg.Setting["Menu Keybind"]) or "LeftControl"
local ok, keyCode = pcall(function() return Enum.KeyCode[keyName] end)
if not ok or not keyCode then keyCode = Enum.KeyCode.LeftControl end
if keyCode then
	track(UIS.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == keyCode then
			main.Visible = not main.Visible
		end
	end))
end

-- Các công tắc lưu trạng thái trong ENV.Halloween. Hiện chỉ gắn logic cho: tự bật Haki (Buso) và Haki Quan sát (Ken).

-- ===== Tự động bật Haki Vũ trang + Haki Quan sát =====
-- (ReplicatedStorage + getRemote được khai báo sớm hơn, ở phần tab Cửa hàng)
local function aliveCharacter()
	local ch = player.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if ch and hum and hum.Health > 0 and ch:FindFirstChild("HumanoidRootPart") then return ch end
end

local lastBuso, lastKen = 0, 0
local kenChar = nil -- nhân vật đã được bật Ken
-- Dấu hiệu Ken đang bật: ScreenGui.ImageLabel trong PlayerGui (theo trí nhớ, chưa kiểm chứng; sai thì chỉ bật lại theo chu kỳ 8 giây)
local function kenIsOn()
	local sg = playerGui:FindFirstChild("ScreenGui")
	return sg ~= nil and sg:FindFirstChild("ImageLabel") ~= nil
end
-- Remote thật của game: Buso = CommF_:InvokeServer("Buso"); Ken = CommE:FireServer("Ken", true). Giữ tên cũ làm dự phòng.
local function busoRemote() return getRemote("CommF_") or getRemote("CommonF") end
local function kenRemote() return getRemote("CommE") or getRemote("CommonE") end
-- force = true: bật ngay khi vừa mở menu / vừa bật công tắc / vừa bám quái, không chờ chu kỳ
local function hakiStep(force)
	local ch = aliveCharacter()
	if not ch then return end
	local now = os.clock()
	local RTh = ENV.HalloweenRT or {}
	local fighting = RTh.farmNeed or RTh.pvpNeed -- đang đánh: kiểm tra Haki dày hơn
	local hakiCfg, obsCfg = cfg.Haki or {}, cfg.Observation or {}

	-- Buso: chỉ gọi khi nhân vật chưa có "HasBuso" (remote này đảo trạng thái nên phải kiểm tra trước)
	if (hakiCfg["Auto Turn On Buso"] or hakiCfg["Auto Use Buso"]) and not ch:FindFirstChild("HasBuso") then
		local gap = force and 0.8 or (fighting and 1.5 or 3)
		if now - lastBuso > gap then
			lastBuso = now
			local r = busoRemote()
			if r then pcall(function() r:InvokeServer("Buso") end) end
		end
	end

	-- Quan sát (Ken): bật khi hồi sinh; nếu bị tắt thì bật lại (chờ ít nhất 8 giây giữa 2 lần, 1 giây khi mở menu / vào trận)
	if obsCfg["Auto Turn On Observation"] or obsCfg["Auto Use Ken"] then
		local needOn = kenChar ~= ch or not kenIsOn()
		if needOn and now - lastKen > (force and 1 or 8) then
			kenChar, lastKen = ch, now
			local r = kenRemote()
			if r then pcall(function() r:FireServer("Ken", true) end) end
		end
	end
end

-- Mở menu lên (bấm logo, phím tắt, nút +) thì kiểm tra và bật lại Haki ngay
main:GetPropertyChangedSignal("Visible"):Connect(function()
	if main.Visible then task.defer(function() pcall(hakiStep, true) end) end
end)

-- Vũ khí: CHỈ cầm khi thật sự cần đánh (đang bám quái / đang đuổi người chơi).
-- Các chức năng không cần đánh (nhặt berry, Ken, đổi server...) thì cất vũ khí đi, không cầm.
-- Trạng thái dùng chung giữa các phần của script nằm trong ENV.HalloweenRT:
--   farmNeed / pvpNeed : đang cần đánh;  weaponOverride : ép loại vũ khí (vd Mastery);  scriptEquipped : tool do script cầm
ENV.HalloweenRT = ENV.HalloweenRT or {}
ENV.HalloweenRT.farmNeed, ENV.HalloweenRT.pvpNeed = false, false
ENV.HalloweenRT.weaponOverride, ENV.HalloweenRT.scriptEquipped = nil, nil
ENV.HalloweenRT.hakiStep = hakiStep -- để vòng farm gọi bật Haki ngay khi bám quái

local function heldTool(ch)
	for _, t in ipairs(ch:GetChildren()) do
		if t:IsA("Tool") then return t end
	end
end

local function equipStep()
	local RT = ENV.HalloweenRT
	local sf = cfg["Setting Farm"] or {}
	local ch = aliveCharacter()
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local held = heldTool(ch)
	local autoEquip = sf["Auto Equip Selected Weapon"] or RT.farmNeed == true
	local keepW = sf["Keep Weapon Equipped"] ~= false and RT.farmActive == true and not RT.flyBusy -- BẢN 29
	if not (RT.farmNeed or RT.pvpNeed or keepW) or not (autoEquip or keepW) then
		-- không cần đánh: cất vũ khí mà script đã cầm (không đụng vào đồ người chơi tự cầm)
		if held and RT.scriptEquipped and held == RT.scriptEquipped and RT.farmActive then hum:UnequipTools() end -- BẢN 19: chỉ cất khi farm còn chạy (Ken / nhặt đồ); tắt farm rồi thì giữ vũ khí đang cầm
		RT.scriptEquipped = nil
		return
	end
	local want = RT.weaponOverride or sf["Select Weapon"]
	RT.rotWeapon = nil
	if not RT.weaponOverride and sf["Rotate Weapons"] and type(sf["Rotate List"]) == "table" then
		local bpk = player:FindFirstChildOfClass("Backpack")
		local have = {}
		for _, t in ipairs(bpk and bpk:GetChildren() or {}) do if t:IsA("Tool") then have[t.ToolTip] = true end end
		if held then have[held.ToolTip] = true end
		local list = {}
		for _, n in ipairs(sf["Rotate List"]) do if have[n] then list[#list + 1] = n end end
		if #list > 0 then
			local iv = math.clamp(tonumber(sf["Rotate Interval"]) or 1.5, 0.3, 10)
			want = list[(math.floor(os.clock() / iv) % #list) + 1]
			RT.rotWeapon = want
		end
	end
	local byName = type(want) == "string" and want:match("^name:(.+)$") -- "name:xxx" = chọn đúng tên tool (vd Dragonstorm)
	if held and ((byName and held.Name:lower():find(byName, 1, true)) or (not byName and held.ToolTip == want)) then RT.scriptEquipped = held return end -- đã cầm đúng loại
	local bp = player:FindFirstChildOfClass("Backpack")
	if not bp then return end
	for _, t in ipairs(bp:GetChildren()) do
		if t:IsA("Tool") and ((byName and t.Name:lower():find(byName, 1, true)) or (not byName and t.ToolTip == want)) then
			hum:EquipTool(t) -- tự cất vũ khí đang cầm (loại cũ) rồi cầm loại mới
			RT.scriptEquipped = t
			return
		end
	end
end

task.spawn(function()
	while gui.Parent do
		pcall(hakiStep)
		task.wait(1)
	end
end)
task.spawn(function()
	while gui.Parent do
		pcall(equipStep)
		task.wait(0.25)
	end
end)
-- Đổi loại vũ khí trong menu: đổi ngay, loại cũ được cất
Hooks["Select Weapon"] = function() pcall(equipStep) end
-- Tắt rồi bật lại công tắc Quan sát thì cho phép bật Ken lại
Hooks["Auto Turn On Observation"] = function() kenChar = nil; lastKen = 0; pcall(hakiStep, true) end
Hooks["Auto Turn On Buso"] = function() lastBuso = 0; pcall(hakiStep, true) end
Hooks["Auto Use Ken"] = function() kenChar = nil; lastKen = 0; pcall(hakiStep, true) end
Hooks["Auto Use Buso"] = function() lastBuso = 0; pcall(hakiStep, true) end

-- ===== BẢN 37: KHUNG NHIỆM VỤ BÍ ẨN (Auto Secret Quest / Boss / Side) =====
-- Chỉ là khung dùng chung: kiểm tra Sea + cấp, đọc tiến độ, chạy từng bước, xử lý lỗi, lưu tiến độ, báo trạng thái.
-- Nội dung từng nhiệm vụ nằm trong bảng đăng ký (ENV.HalloweenSecret.Register). Bảng đang TRỐNG vì chưa có dữ liệu thật từ game.
-- Mỗi nhiệm vụ: { id, group = "main" | "boss" | "side", name, sea = 1|2|3, minLevel, steps = { { name, run = function(ctx) return "done" | "wait" | "fail", lý do end } } }
-- Mỗi bước phải chạy ngắn, tự kiểm tra điều kiện (bước làm lại nhiều lần vẫn an toàn) và kiểm tra ctx.enabled() nếu có vòng chờ.
do
	local HttpService = game:GetService("HttpService")
	local FILE = "Halloween_SecretProgress.json"
	local SEC = ENV.HalloweenSecret or {}
	ENV.HalloweenSecret = SEC
	SEC.Quests = SEC.Quests or {}
	SEC.Status = SEC.Status or {}
	local GROUP_KEY = { main = "Auto Secret Quest", boss = "Auto Secret Quest Boss", side = "Auto Secret Quest Side" }
	local progress = SEC.Progress -- [id] = { step = số bước đã xong, done = true/nil }

	if not progress then
		progress = {}
		pcall(function()
			if type(isfile) == "function" and isfile(FILE) then
				local data = HttpService:JSONDecode(readfile(FILE))
				if type(data) == "table" then progress = data end
			end
		end)
		SEC.Progress = progress
	end
	local function save()
		pcall(function()
			if type(writefile) == "function" then writefile(FILE, HttpService:JSONEncode(progress)) end
		end)
	end

	local function toast(msg)
		pcall(function()
			local n = ENV.HalloweenNotify
			if n then n("Nhiệm vụ bí ẩn", msg, 6) end
		end)
	end

	function SEC.Register(def)
		if type(def) ~= "table" or not def.id or not GROUP_KEY[def.group] or type(def.steps) ~= "table" then return false end
		for i, q in ipairs(SEC.Quests) do if q.id == def.id then SEC.Quests[i] = def return true end end
		SEC.Quests[#SEC.Quests + 1] = def
		return true
	end
	function SEC.Reset(id) if id then progress[id] = nil else for k in pairs(progress) do progress[k] = nil end end save() end

	local function playerLv()
		local d = player:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		return l and tonumber(l.Value) or 1
	end
	local function currentSea()
		local pid = game.PlaceId
		return (pid == 2753915549 and 1) or (pid == 4442272183 and 2) or (pid == 7449423635 and 3) or nil
	end

	-- hàm phụ cho các bước
	local ctx = { toast = toast }
	function ctx.sea() return currentSea() end
	function ctx.level() return playerLv() end
	function ctx.invoke(...)
		local args = table.pack(...)
		local r = getRemote("CommF_")
		if not r then return false, nil end
		return pcall(function() return r:InvokeServer(table.unpack(args, 1, args.n)) end)
	end
	function ctx.findNPC(name)
		local want = tostring(name):lower()
		for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), game:GetService("ReplicatedStorage"):FindFirstChild("NPCs") }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					if n.Name:lower():find(want, 1, true) then return n end
				end
			end
		end
	end
	function ctx.hasItem(name)
		local want = tostring(name):lower()
		for _, holder in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.Name:lower() == want then return true end
				end
			end
		end
		return false
	end
	function ctx.bossAlive(name)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb.Name:lower():find(tostring(name):lower(), 1, true) then return mb end
		end
	end

	local backoff = {} -- [id] = thời điểm được thử lại (sau khi lỗi)
	local warned = {}
	local function status(group, t)
		t.group, t.sea = group, currentSea()
		SEC.Status[group] = t
	end

	local function runGroup(group)
		local key = GROUP_KEY[group]
		if not (cfg.Quest or {})[key] then SEC.Status[group] = nil return end
		local sea, lv, now = currentSea(), playerLv(), os.clock()
		local any, pick = false, nil
		for _, q in ipairs(SEC.Quests) do
			if q.group == group then
				any = true
				local pr = progress[q.id] or {}
				if not pr.done and q.sea == sea and lv >= (q.minLevel or 0) and (backoff[q.id] or 0) <= now then pick = q break end
			end
		end
		if not any then
			status(group, { state = "Chưa có nhiệm vụ nào được đăng ký cho nhóm này" })
			if not warned[group] then warned[group] = true; toast("Nhóm \"" .. key .. "\" chưa có nhiệm vụ nào trong bảng đăng ký") end
			return
		end
		if not pick then
			status(group, { state = "Không có nhiệm vụ phù hợp (sai Sea, chưa đủ cấp, đã xong hoặc đang chờ thử lại)" })
			return
		end
		local pr = progress[pick.id] or { step = 0 }
		progress[pick.id] = pr
		local idx = (pr.step or 0) + 1
		if idx > #pick.steps then pr.done = true; save(); toast("Hoàn thành: " .. tostring(pick.name or pick.id)); return end
		local step = pick.steps[idx]
		status(group, { quest = pick.name or pick.id, step = tostring(step.name or idx) .. " (" .. idx .. "/" .. #pick.steps .. ")", state = "Đang làm" })
		local ok, res, reason = pcall(step.run, ctx)
		if not ok then res, reason = "fail", tostring(res) end
		if res == "done" then
			pr.step = idx; save()
		elseif res == "fail" then
			backoff[pick.id] = os.clock() + 30
			status(group, { quest = pick.name or pick.id, step = tostring(step.name or idx), state = "Lỗi: " .. tostring(reason or "không rõ") })
			toast((pick.name or pick.id) .. ": " .. tostring(reason or "bước thất bại") .. " (thử lại sau 30 giây)")
		else -- "wait": NPC chưa ra / boss chưa triệu hồi / thiếu vật phẩm...
			status(group, { quest = pick.name or pick.id, step = tostring(step.name or idx), state = "Chờ: " .. tostring(reason or "chưa đủ điều kiện") })
		end
	end

	ctx.enabled = function() -- bước dài dùng để biết còn được phép chạy không
		local q = cfg.Quest or {}
		return q["Auto Secret Quest"] or q["Auto Secret Quest Boss"] or q["Auto Secret Quest Side"]
	end

	task.spawn(function()
		while gui.Parent do
			for _, g in ipairs({ "main", "boss", "side" }) do pcall(runGroup, g) end
			task.wait(1)
		end
	end)
	for g, key in pairs(GROUP_KEY) do
		Hooks[key] = function() warned[g] = nil end -- bật lại công tắc: cho phép báo lại
	end
end

-- ===== Người chơi: tốc độ chạy, nhảy cao, đi trên nước, xuyên tường, bay =====
-- Chỉ chỉnh thuộc tính của nhân vật phía client, không gọi remote nào. Game có thể tự đặt lại giá trị.
do
	local FLY_SPEED = 200
	local orig = { speed = nil, jump = nil, waterSize = nil, water = nil }
	local noclipParts = {}
	local flyVel
	local function pcfg(k) return (cfg.Player or {})[k] end
	local function numCfg(k, lo, hi, d)
		local n = tonumber(pcfg(k)) or d
		return math.clamp(n, lo, hi)
	end

	local function stopFly()
		if flyVel then flyVel:Destroy(); flyVel = nil end
	end
	ENV.HalloweenStopFly = stopFly
	-- Game hay tự đặt lại WalkSpeed / JumpPower: nghe thay đổi và đặt lại ngay khi công tắc đang bật
	local watchedHum = setmetatable({}, { __mode = "k" })
	local function watchHum(hum)
		if watchedHum[hum] then return end
		watchedHum[hum] = true
		hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			if pcfg("Change WalkSpeed") then
				local t = numCfg("Input WalkSpeed", 0, 500, 16)
				if hum.WalkSpeed ~= t then hum.WalkSpeed = t end
			end
		end)
		hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
			if pcfg("Change JumpPower") then
				local t = numCfg("Input JumpPower", 0, 500, 50)
				if hum.JumpPower ~= t then hum.JumpPower = t end
			end
		end)
	end
	local function restoreNoclip()
		for part in pairs(noclipParts) do
			if part.Parent then part.CanCollide = true end
		end
		table.clear(noclipParts)
	end

	track(RunService.Heartbeat:Connect(function()
		local ch = aliveCharacter()
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")

		-- Tốc độ chạy
		if hum then
			watchHum(hum)
			if pcfg("Change WalkSpeed") then
				orig.speed = orig.speed or hum.WalkSpeed
				hum.WalkSpeed = numCfg("Input WalkSpeed", 0, 500, 16)
			elseif orig.speed then
				hum.WalkSpeed = orig.speed
				orig.speed = nil
			end
			-- Nhảy cao
			if pcfg("Change JumpPower") then
				orig.jump = orig.jump or hum.JumpPower
				hum.UseJumpPower = true
				hum.JumpPower = numCfg("Input JumpPower", 0, 500, 50)
			elseif orig.jump then
				hum.JumpPower = orig.jump
				orig.jump = nil
			end
		end

		-- Đi trên mặt nước: làm dày mặt phẳng nước ở phía client để đứng lên được
		local map = workspace:FindFirstChild("Map")
		local water = map and map:FindFirstChild("WaterBase-Plane")
		if water and water:IsA("BasePart") then
			if pcfg("Walk On Water ") then
				if not orig.waterSize then orig.water, orig.waterSize = water, water.Size end
				water.Size = Vector3.new(1000, 112, 1000)
			elseif orig.waterSize and orig.water == water then
				water.Size = orig.waterSize
				orig.waterSize = nil
			end
		end

		-- Xuyên tường
		if ch and pcfg("Noclip") then
			for _, d in ipairs(ch:GetDescendants()) do
				if d:IsA("BasePart") and d.CanCollide then
					noclipParts[d] = true
					d.CanCollide = false
				end
			end
		elseif next(noclipParts) then
			restoreNoclip()
		end

		-- Bay
		if hum and hrp and pcfg("Fly") then
			if not flyVel or flyVel.Parent ~= hrp then
				stopFly()
				flyVel = Instance.new("BodyVelocity")
				flyVel.MaxForce = Vector3.new(1e5, 1e5, 1e5)
				flyVel.Velocity = Vector3.zero
				flyVel.Parent = hrp
			end
			local cam = workspace.CurrentCamera
			local move = hum.MoveDirection
			local vel = Vector3.zero
			if cam and move.Magnitude > 0 then
				local look = cam.CFrame.LookVector
				local flat = Vector3.new(look.X, 0, look.Z)
				local fwd = flat.Magnitude > 0 and move:Dot(flat.Unit) or 0
				vel = move * FLY_SPEED + Vector3.new(0, look.Y * fwd * FLY_SPEED, 0)
			end
			flyVel.Velocity = flyVel.Velocity:Lerp(vel, 0.3) -- tăng/giảm tốc mượt
		else
			stopFly()
		end
	end))
end

-- ===== Fix Lag / Boost Fps / Clear Map (xóa đá) =====
-- Chỉ đổi thuộc tính hiển thị ở phía client và khôi phục lại khi tắt công tắc. Không xóa object thật.
do
	local Lighting = game:GetService("Lighting")

	-- Tạo một "tính năng" có thể bật/tắt: duyệt các object, ghi nhớ giá trị gốc để khôi phục
	local function feature(rootFn, applyOne, onStart, onStop)
		local f, recs, conn = { on = false }, {}, nil
		local function mark(inst, prop, value)
			local ok, old = pcall(function() return inst[prop] end)
			if not ok or old == value then return end
			local rec = recs[inst]
			if not rec then rec = {}; recs[inst] = rec end
			if rec[prop] == nil then rec[prop] = old end
			pcall(function() inst[prop] = value end)
		end
		function f.start()
			if f.on then return end
			f.on = true
			if onStart then pcall(onStart, mark) end
			local root = rootFn()
			if not root then return end
			task.spawn(function()
				local n = 0
				for _, d in ipairs(root:GetDescendants()) do
					if not f.on then return end
					pcall(applyOne, d, mark)
					n = n + 1
					if n % 400 == 0 then task.wait() end -- chia nhỏ để không đứng hình
				end
			end)
			conn = root.DescendantAdded:Connect(function(d)
				if f.on then pcall(applyOne, d, mark) end
			end)
		end
		function f.stop()
			if not f.on then return end
			f.on = false
			if conn then conn:Disconnect(); conn = nil end
			for inst, props in pairs(recs) do
				if inst.Parent then
					for prop, v in pairs(props) do pcall(function() inst[prop] = v end) end
				end
			end
			table.clear(recs)
			if onStop then pcall(onStop) end
		end
		return f
	end

	-- Fix Lag: tắt hiệu ứng, bóng đổ, hậu kỳ, hạ chất lượng đồ họa
	local origQuality
	local fixLag = feature(function() return workspace end, function(d, mark)
		if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Fire")
			or d:IsA("Smoke") or d:IsA("Sparkles") then
			mark(d, "Enabled", false)
		end
	end, function(mark)
		mark(Lighting, "GlobalShadows", false)
		for _, e in ipairs(Lighting:GetChildren()) do
			if e:IsA("PostEffect") or e:IsA("Atmosphere") then pcall(function() mark(e, "Enabled", false) end) end
		end
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if terrain then mark(terrain, "WaterWaveSize", 0); mark(terrain, "WaterReflectance", 0) end
		pcall(function()
			local r = settings().Rendering
			origQuality = origQuality or r.QualityLevel
			r.QualityLevel = Enum.QualityLevel.Level01
		end)
	end, function()
		pcall(function()
			if origQuality then settings().Rendering.QualityLevel = origQuality; origQuality = nil end
		end)
	end)

	-- Boost Fps: vật liệu đơn giản, bỏ phản chiếu và decal/texture (bỏ qua nhân vật)
	local function isCharacterPart(d)
		return d:FindFirstAncestorOfClass("Model") and d:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid") ~= nil
	end
	local boost = feature(function() return workspace end, function(d, mark)
		if d:IsA("BasePart") and not d:IsA("Terrain") and not isCharacterPart(d) then
			mark(d, "Material", Enum.Material.SmoothPlastic)
			mark(d, "Reflectance", 0)
		elseif (d:IsA("Decal") or d:IsA("Texture")) and not isCharacterPart(d) then
			mark(d, "Transparency", 1)
		end
	end)

	-- Clear Map (xóa đá): ẩn hình các phần có tên rock / stone / boulder trong workspace.Map
	local function nameIsRock(n)
		n = n:lower()
		return n:find("rock", 1, true) or n:find("stone", 1, true) or n:find("boulder", 1, true)
	end
	local clearMap = feature(function() return workspace:FindFirstChild("Map") end, function(d, mark)
		if not d:IsA("BasePart") or d:IsA("Terrain") then return end
		local hit = nameIsRock(d.Name)
		local a = d.Parent
		for _ = 1, 3 do -- kiểm tra tên của tối đa 3 cấp cha (vd: Model "Rocks")
			if hit or not a or a == workspace then break end
			hit = nameIsRock(a.Name)
			a = a.Parent
		end
		if hit then
			mark(d, "Transparency", 1)
			for _, c in ipairs(d:GetChildren()) do
				if c:IsA("Decal") or c:IsA("Texture") then mark(c, "Transparency", 1) end
			end
		end
	end)

	local function bind(key, f)
		local function sync()
			if cfg.Setting[key] then f.start() else f.stop() end
		end
		Hooks[key] = sync
		sync() -- áp dụng giá trị đã lưu khi mở menu
	end
	bind("Fix Lag", fixLag)
	bind("Boost Fps", boost)
	bind("Clear Map", clearMap)
end

-- ===== ESP: hiện tên, khoảng cách (và số máu) với màu riêng cho từng loại =====
-- Chỉ vẽ nhãn ở phía client. Tên object theo trí nhớ nên một số loại có thể không tìm thấy.
-- Quét nhẹ 4 lần/giây cho loại thường; loại "nặng" (rương, berry...) quét 1 lần rồi nghe DescendantAdded để không giật.
do
	local ESP_ORANGE = Color3.fromRGB(255, 190, 120) -- ESP chỉ dùng 1 màu: cam nhạt
	local ESP_CATS = {
		{ key = "ESP Fruit", color = ESP_ORANGE, hl = true },
		{ key = "ESP Boss", color = ESP_ORANGE, hl = true },
		{ key = "ESP Island", color = ESP_ORANGE },
		{ key = "ESP Boat", color = ESP_ORANGE, hl = true },
		{ key = "ESP NPC", color = ESP_ORANGE },
		{ key = "ESP Berry", color = ESP_ORANGE, heavy = true, needle = "berry" },
		{ key = "ESP Gear", color = ESP_ORANGE, heavy = true, needle = "gear" },
		{ key = "ESP Player", color = ESP_ORANGE, hl = true },
		{ key = "ESP Monster", color = ESP_ORANGE, maxDist = 500, maxCount = 30 },
		{ key = "ESP Sea", color = ESP_ORANGE, hl = true },
		{ key = "ESP Chest", color = ESP_ORANGE, heavy = true, needle = "chest" },
	}
	local folder = new("Folder", { Name = "HalloweenESP" }, playerGui)
	gui.Destroying:Connect(function() folder:Destroy() end)

	local entries = {} -- [target] = { cat, adornee, label, bb, name, hum, last }
	local function removeEntry(target)
		local e = entries[target]
		if e then
			e.bb:Destroy()
			if e.hl then e.hl:Destroy() end
			entries[target] = nil
		end
	end
	local function partOf(o)
		if o:IsA("BasePart") then return o end
		if o:IsA("Model") then return o:FindFirstChild("HumanoidRootPart") or o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true) end -- ưu tiên HRP để thanh không nhảy theo hoạt ảnh
		if o:IsA("Tool") then return o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart", true) end
	end
	local function findHum(target)
		return target:FindFirstChildOfClass("Humanoid") or target:FindFirstChildWhichIsA("Humanoid", true)
	end
	local function addEntry(cat, target, name)
		if entries[target] then return end
		-- Không hiện ESP cho "mắt" của Tyrant (tên có cả "tyrant" và "eye"); boss Tyrant of the Skies vẫn hiện
		local low = (tostring(name) .. " " .. target.Name):lower()
		if low:find("tyrant", 1, true) and low:find("eye", 1, true) then return end
		local adornee = partOf(target)
		if not adornee then return end
		local bb = new("BillboardGui", {
			Size = UDim2.fromOffset(230, 46), AlwaysOnTop = true, StudsOffset = Vector3.new(0, 3, 0),
			Adornee = adornee, LightInfluence = 0, ResetOnSpawn = false,
		}, folder)
		local lbl = new("TextLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.Arcade, TextSize = 18, -- chữ pixel kiểu Minecraft (font Arcade của Roblox), trắng, to, viền đen
			TextColor3 = Color3.new(1, 1, 1), TextStrokeTransparency = 0, TextStrokeColor3 = Color3.new(0, 0, 0), Text = name,
		}, bb)
		local bar, fill
		if cat.health then -- thanh máu đổi màu xanh -> đỏ
			bar = new("Frame", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(0.8, 0, 0, 5), BackgroundColor3 = Color3.fromRGB(30, 30, 30), BorderSizePixel = 0 }, bb)
			fill = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = ESP_ORANGE, BorderSizePixel = 0 }, bar)
			lbl.Size = UDim2.new(1, 0, 1, -7)
		end
		local hl
		if cat.hl and (target:IsA("Model") or target:IsA("Tool")) then -- viền sáng nhìn xuyên vật (Roblox chỉ vẽ tối đa ~31 viền: loại nào bật mới tạo)
			local okh, h = pcall(function()
				return new("Highlight", { Adornee = target, FillColor = cat.color, OutlineColor = cat.color, FillTransparency = 0.82, OutlineTransparency = 0.1, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop }, folder)
			end)
			if okh then hl = h end
		end
		entries[target] = { cat = cat, adornee = adornee, label = lbl, bb = bb, name = name, hum = cat.health and findHum(target) or nil, fill = fill, hl = hl }
		return entries[target]
	end

	local function isCharacterObj(o)
		local m = o:FindFirstAncestorOfClass("Model")
		return m and m:FindFirstChildOfClass("Humanoid") ~= nil
	end

	local function matchNeedle(cat, o)
		if not (o:IsA("BasePart") or o:IsA("Model")) then return false end
		if not o.Name:lower():find(cat.needle, 1, true) then return false end
		local p = o.Parent
		if p and p.Name:lower():find(cat.needle, 1, true) then return false end -- chỉ lấy object ngoài cùng
		return not isCharacterObj(o)
	end

	-- Quét nhẹ: trả về tập các target còn tồn tại của loại này
	local function scan(cat)
		local seen = {}
		local function add(target, name) seen[target] = true; addEntry(cat, target, name) end
		if cat.key == "ESP Fruit" then
			for _, o in ipairs(workspace:GetChildren()) do
				if o:IsA("Tool") and o.Name:find("Fruit", 1, true) then add(o, o.Name) end
			end
		elseif cat.key == "ESP Boss" then
			local en = workspace:FindFirstChild("Enemies")
			if en then
				for _, m in ipairs(en:GetChildren()) do
					local h = m:FindFirstChildOfClass("Humanoid")
					if h and h.Health > 0 and m:FindFirstChild("HumanoidRootPart") then
						for _, bn in ipairs(OPTIONS["Boss ESP List"]) do
							if bossNameIs(m.Name, bn == "Rip Indra" and "rip_indra" or bn) then add(m, m.Name == "rip_indra" and "Rip Indra" or m.Name); break end
						end
					end
				end
			end
		elseif cat.key == "ESP Player" then
			for _, plr in ipairs(Players:GetPlayers()) do
				local ch = plr.Character
				if plr ~= player and ch and ch.Parent and ch:FindFirstChildOfClass("Humanoid") and ch:FindFirstChild("HumanoidRootPart") then
					add(ch, (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name)
				end
			end
		elseif cat.key == "ESP Monster" then
			local en = workspace:FindFirstChild("Enemies")
			local me = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if en and me then
				local list = {}
				for _, m in ipairs(en:GetChildren()) do
					local r, h = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChildOfClass("Humanoid")
					if r and h and h.Health > 0 then
						local d = (r.Position - me.Position).Magnitude
						if d <= cat.maxDist then list[#list + 1] = { m, d } end
					end
				end
				table.sort(list, function(x, y) return x[2] < y[2] end)
				for i = 1, math.min(#list, cat.maxCount) do add(list[i][1], list[i][1].Name) end
			end
		elseif cat.key == "ESP Sea" then
			for _, fname in ipairs({ "SeaBeasts", "Boats", "SeaEvents" }) do
				local f = workspace:FindFirstChild(fname)
				if f then
					for _, o in ipairs(f:GetChildren()) do
						if o:IsA("Model") or o:IsA("BasePart") then add(o, o.Name) end
					end
				end
			end
			local en = workspace:FindFirstChild("Enemies")
			if en then
				for _, m in ipairs(en:GetChildren()) do
					local n = m.Name:lower()
					if n:find("shark", 1, true) or n:find("leviathan", 1, true) or n:find("seabeast", 1, true)
						or n:find("sea beast", 1, true) or n:find("piranha", 1, true) then
						add(m, m.Name)
					end
				end
			end
		elseif cat.key == "ESP Boat" then
			local f = workspace:FindFirstChild("Boats")
			if f then
				for _, o in ipairs(f:GetChildren()) do
					if o:IsA("Model") or o:IsA("BasePart") then add(o, o.Name) end
				end
			end
		elseif cat.key == "ESP NPC" then
			local f = workspace:FindFirstChild("NPCs")
			if f then
				for _, o in ipairs(f:GetChildren()) do
					if o:IsA("Model") and partOf(o) then add(o, o.Name) end
				end
			end
		elseif cat.key == "ESP Island" then
			local w = workspace:FindFirstChild("_WorldOrigin")
			local locs = w and w:FindFirstChild("Locations")
			if locs then
				for _, o in ipairs(locs:GetChildren()) do add(o, o.Name) end
			else -- dự phòng: các Model đảo trực tiếp trong workspace.Map
				local map = workspace:FindFirstChild("Map")
				if map then
					for _, o in ipairs(map:GetChildren()) do
						if o:IsA("Model") and partOf(o) then add(o, o.Name) end
					end
				end
			end
		end
		return seen
	end

	local function isOn(cat) return cfg.ESP and cfg.ESP[cat.key] == true end

	local function cleanCat(cat, seen)
		for target, e in pairs(entries) do
			if e.cat == cat and (not seen or not seen[target]) then removeEntry(target) end
		end
	end

	-- Loại nặng: quét toàn map đúng 1 lần (chia nhỏ), sau đó chỉ thêm khi có object mới xuất hiện
	local heavyScanned, descConn = {}, nil
	local function anyHeavyOn()
		for _, cat in ipairs(ESP_CATS) do
			if cat.heavy and isOn(cat) then return true end
		end
		return false
	end
	local function onDescAdded(o)
		if not (o:IsA("BasePart") or o:IsA("Model")) then return end
		for _, cat in ipairs(ESP_CATS) do
			if cat.heavy and isOn(cat) and heavyScanned[cat.key] and matchNeedle(cat, o) then
				addEntry(cat, o, o.Name)
			end
		end
	end
	local function initialHeavyScan(cat)
		heavyScanned[cat.key] = "running"
		task.spawn(function()
			local n = 0
			for _, o in ipairs(workspace:GetDescendants()) do
				n = n + 1
				if n % 2000 == 0 then task.wait() end
				if matchNeedle(cat, o) then addEntry(cat, o, o.Name) end
			end
			heavyScanned[cat.key] = true
		end)
	end

	local cycling = false
	local function cycle(tickN)
		if cycling then return end
		cycling = true
		for _, cat in ipairs(ESP_CATS) do
			if isOn(cat) then
				if cat.heavy then
					if not heavyScanned[cat.key] then initialHeavyScan(cat) end
				elseif cat.key ~= "ESP Monster" or tickN % 2 == 0 then
					local ok, seen = pcall(scan, cat)
					if ok then cleanCat(cat, seen) end
				end
			else
				heavyScanned[cat.key] = nil
				cleanCat(cat, nil)
			end
		end
		if anyHeavyOn() then
			if not descConn then descConn = workspace.DescendantAdded:Connect(onDescAdded) end
		elseif descConn then
			descConn:Disconnect(); descConn = nil
		end
		cycling = false
	end

	-- Bật công tắc là quét ngay, không chờ vòng lặp
	for _, cat in ipairs(ESP_CATS) do
		Hooks[cat.key] = function() cycle(0) end
	end
	-- Người chơi vào / nhân vật hồi sinh là hiện ngay
	local function watchPlayer(plr)
		plr.CharacterAdded:Connect(function() task.wait(0.2); cycle(0) end)
	end
	for _, plr in ipairs(Players:GetPlayers()) do watchPlayer(plr) end
	Players.PlayerAdded:Connect(watchPlayer)
	local enemies = workspace:FindFirstChild("Enemies")
	if enemies then enemies.ChildAdded:Connect(function() task.defer(cycle, 0) end) end

	task.spawn(function()
		local tickN = 0
		while gui.Parent do
			pcall(cycle, tickN)
			tickN = tickN + 1
			task.wait(0.25)
		end
		if descConn then descConn:Disconnect() end
	end)

	-- Cập nhật khoảng cách và số máu (chỉ ghi lại khi chữ thay đổi)
	task.spawn(function()
		while gui.Parent do
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			for target, e in pairs(entries) do
				if not e.adornee.Parent or not target.Parent then
					removeEntry(target)
				else
					if e.cat.health and (not e.hum or not e.hum.Parent) then e.hum = findHum(target) end
					local txt = e.name
					if hrp then txt = txt .. "\n" .. math.floor((e.adornee.Position - hrp.Position).Magnitude) .. "m" end
					if e.hum then
						txt = txt .. "\n❤ " .. math.floor(e.hum.Health) .. " / " .. math.floor(e.hum.MaxHealth)
						if e.fill and e.hum.MaxHealth > 0 then
							local r = math.clamp(e.hum.Health / e.hum.MaxHealth, 0, 1)
							e.fill.Size = UDim2.fromScale(r, 1)
						end
					end
					if txt ~= e.last then e.last = txt; e.label.Text = txt end
				end
			end
			task.wait(0.15)
		end
	end)
end

-- ===== Rương: bay tới rương gần nhất, nhặt xong (hoặc rương biến mất) là bay ngay sang rương khác =====
do
	local CollectionService = game:GetService("CollectionService")
	local busy = false
	local skip = {} -- [part] = thời điểm hết hạn bỏ qua (rương vừa nhặt / không tới được)
	local function skipFor(part, sec) skip[part] = os.clock() + sec end
	local function chestValid(p)
		return p and p.Parent and p:IsDescendantOf(workspace) and not (skip[p] and skip[p] > os.clock())
	end
	local function chestParts()
		local list, seen = {}, {}
		local function add(o)
			local p = o:IsA("BasePart") and o or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
			if p and not seen[p] and chestValid(p) then seen[p] = true; list[#list + 1] = p end
		end
		local ok, tagged = pcall(function() return CollectionService:GetTagged("_ChestTagged") end)
		if ok then for _, o in ipairs(tagged) do add(o) end end
		local cm = workspace:FindFirstChild("ChestModels")
		if cm then for _, o in ipairs(cm:GetChildren()) do add(o) end end
		if #list == 0 then
			for _, o in ipairs(workspace:GetChildren()) do
				if o.Name:lower():find("chest", 1, true) and (o:IsA("Model") or o:IsA("BasePart")) then add(o) end
			end
		end
		for p, t in pairs(skip) do if t <= os.clock() or not p.Parent then skip[p] = nil end end
		return list
	end
	local function nearest(hrp)
		local best, bd
		for _, p in ipairs(chestParts()) do
			local d = (p.Position - hrp.Position).Magnitude
			if not bd or d < bd then best, bd = p, d end
		end
		return best, bd
	end
	local function chestActive()
		local c = cfg.Chest or {}
		return c["Auto Chest"] or c["Auto Chest Hop"]
	end

	local HttpService = game:GetService("HttpService")
	local TeleportService = game:GetService("TeleportService")
	local collected, hopping, lastJob = 0, false, game.JobId
	local hopToken = 0 -- tăng lên khi tắt Auto Chest Hop để huỷ lần hop đang chạy
	local function hopWanted() return (cfg.Chest or {})["Auto Chest Hop"] == true end

	-- Tìm 1 server bất kỳ trong game này (còn chỗ, khác server hiện tại) rồi dịch chuyển sang
	local function httpGet(url)
		local ok, body = pcall(function() return game:HttpGet(url) end)
		if ok and type(body) == "string" and body ~= "" then return body end
		local req = (type(request) == "function" and request) or (type(http_request) == "function" and http_request)
		if req then
			local ok2, res = pcall(req, { Url = url, Method = "GET" })
			if ok2 and type(res) == "table" and res.Body then return res.Body end
		end
	end
	local function hopRandomServer()
		if hopping then return end
		hopping = true
		hopToken = hopToken + 1
		local myToken = hopToken
		local servers = {}
		local cursor = ""
		for _ = 1, 3 do -- tối đa 3 trang x 100 server
			local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
			if cursor ~= "" then url = url .. "&cursor=" .. cursor end
			local body = httpGet(url)
			if not hopWanted() or myToken ~= hopToken then hopping = false; return end
			local ok, data = pcall(function() return body and HttpService:JSONDecode(body) end)
			if not ok or type(data) ~= "table" or type(data.data) ~= "table" then break end
			for _, sv in ipairs(data.data) do
				if sv.id ~= game.JobId and sv.id ~= lastJob and (sv.playing or 0) < (sv.maxPlayers or 12) - 1 then
					servers[#servers + 1] = sv.id
				end
			end
			cursor = data.nextPageCursor or ""
			if cursor == "" then break end
		end
		if not hopWanted() or myToken ~= hopToken then hopping = false; return end
		local okTp
		if #servers > 0 then
			okTp = pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, servers[math.random(#servers)], player)
			end)
		else -- không lấy được danh sách: để Roblox tự chọn server
			okTp = pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
		end
		task.delay(12, function() if myToken == hopToken then hopping = false end end) -- thử lại nếu dịch chuyển thất bại
		return okTp
	end

	-- Bay tới rương theo từng khung hình. Trả về: "reached" | "gone" | "stopped" | "timeout"
	local function flyTo(hrp, target, speed)
		local t0 = os.clock()
		while true do
			if not chestActive() or not hrp.Parent then return "stopped" end
			if not chestValid(target) then return "gone" end -- rương mất giữa chừng
			local goal = target.Position + Vector3.new(0, 3, 0)
			local delta = goal - hrp.Position
			local dist = delta.Magnitude
			if dist <= 4 then return "reached" end
			if os.clock() - t0 > 25 then return "timeout" end
			local dt = RunService.Heartbeat:Wait()
			local newPos = hrp.Position + delta.Unit * math.min(dist, speed * math.min(dt, 0.1))
			hrp.CFrame = CFrame.new(newPos) * (hrp.CFrame - hrp.CFrame.Position)
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
	end

	local function step()
		local ch = aliveCharacter()
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local target = nearest(hrp)
		if not target then return end
		local speed = math.clamp(tonumber((cfg.Chest or {})["Chest Fly Speed"]) or 200, 50, 600)
		busy = true
		local res = flyTo(hrp, target, speed)
		if res == "reached" and chestValid(target) and hrp.Parent then
			hrp.CFrame = target.CFrame
			if type(firetouchinterest) == "function" then
				pcall(firetouchinterest, hrp, target, 0)
				pcall(firetouchinterest, hrp, target, 1)
			end
			-- chờ rương biến mất (đã nhặt); tối đa 0.8s rồi bỏ qua rương này 30s
			local t0 = os.clock()
			while chestValid(target) and os.clock() - t0 < 0.8 and chestActive() do
				hrp.CFrame = target.CFrame
				task.wait(0.05)
			end
			skipFor(target, 30)
			collected = collected + 1
		elseif res == "timeout" then
			skipFor(target, 60) -- không tới được thì thử rương khác
		end
		busy = false -- "gone": quay lại chọn rương khác ngay, không chờ
	end

	task.spawn(function()
		while gui.Parent do
			local c = cfg.Chest or {}
			local hopOn = c["Auto Chest Hop"]
			if chestActive() and not busy and not hopping then
				local ch = aliveCharacter()
				local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
				if hrp then
					local limit = math.max(1, tonumber(c["Value Collect Chest to Hop"]) or 20)
					local left = nearest(hrp)
					if hopOn and (collected >= limit or not left) then
						collected = 0
						pcall(hopRandomServer)
					else
						pcall(step)
						busy = false
						if left then task.wait() else task.wait(0.3) end
					end
				else
					task.wait(0.3)
				end
			else
				task.wait(0.3)
			end
		end
	end)
	Hooks["Auto Chest Hop"] = function()
		if not hopWanted() then
			hopToken = hopToken + 1 -- huỷ hop đang chờ
			hopping = false
			collected = 0
		end
	end
end

-- ===== Giữ logo để xem các chức năng đang bật =====
local panelToken = 0
activePanel = new("Frame", {
	Name = "HalloweenActiveList", Visible = false, BackgroundColor3 = C.panel,
	Size = UDim2.fromOffset(260, 80), ZIndex = 60,
}, gui)
corner(activePanel, 12)
stroke(activePanel, C.border, 2)
local panelTitle = new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -24, 0, 22),
	Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = C.yellow,
	TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 61, Text = "",
}, activePanel)
local panelList = new("ScrollingFrame", {
	BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 32),
	Size = UDim2.new(1, -16, 1, -40), ScrollBarThickness = 3, ScrollBarImageColor3 = C.orange,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 61,
}, activePanel)
new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, panelList)

local PANEL_W, PANEL_ROW, PANEL_MAX_ROWS = 260, 22, 12
local function collectActive()
	local items = {}
	local function addSection(sec)
		local data = cfg[sec]
		if type(data) ~= "table" then return end
		for _, k in ipairs(sortedKeys(data)) do
			if data[k] == true then items[#items + 1] = { tab = tabName(sec), name = k } end
		end
	end
	for _, sec in ipairs(order) do
		if not MERGED[sec] then -- tab đã gộp được duyệt qua GROUPS của tab cha
			addSection(sec)
			for _, g in ipairs(GROUPS[sec] or {}) do
				if g ~= sec and g ~= "Customize" then addSection(g) end -- Customize chỉ là tuỳ chỉnh giao diện logo/menu
			end
		end
	end
	return items
end

local function placeActivePanel(w, h)
	local vp = gui.AbsoluteSize
	local ap, as = toggleButton.AbsolutePosition, toggleButton.AbsoluteSize
	local onLeftHalf = (ap.X + as.X / 2) < vp.X / 2
	local x = onLeftHalf and (ap.X + as.X + 10) or (ap.X - w - 10)
	local y = ap.Y + as.Y / 2 - h / 2
	x = math.clamp(x, 8, math.max(8, vp.X - w - 8))
	y = math.clamp(y, 8, math.max(8, vp.Y - h - 8))
	activePanel.Position = UDim2.fromOffset(x, y)
end

hideActivePanel = function()
	panelToken = panelToken + 1
	activePanel.Visible = false
end

showActivePanel = function()
	for _, c in ipairs(panelList:GetChildren()) do
		if c:IsA("TextLabel") then c:Destroy() end
	end
	local items = collectActive()
	panelTitle.Text = (isVI() and "🎃 Đang bật (" or "🎃 Active (") .. #items .. ")"
	if #items == 0 then
		items = { { tab = "", name = isVI() and "Chưa có chức năng nào bật" or "No feature is on" } }
	end
	for i, it in ipairs(items) do
		new("TextLabel", {
			LayoutOrder = i, BackgroundTransparency = 1, Size = UDim2.new(1, -6, 0, PANEL_ROW - 2),
			Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = C.text, ZIndex = 62,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			RichText = false,
			Text = it.tab ~= "" and ("● [" .. it.tab .. "] " .. it.name) or it.name,
		}, panelList)
	end
	local h = 40 + math.min(#items, PANEL_MAX_ROWS) * PANEL_ROW
	activePanel.Size = UDim2.fromOffset(PANEL_W, h)
	placeActivePanel(PANEL_W, h)
	activePanel.Visible = true

	panelToken = panelToken + 1
	local myToken = panelToken
	task.delay(8, function() -- tự ẩn sau 8 giây
		if panelToken == myToken then hideActivePanel() end
	end)
end


-- ===== Tùy chỉnh vị trí menu / logo =====
local MENU_ANCHOR = {
	["Center"] = { 0.5, 0.5 }, ["Top Left"] = { 0, 0 }, ["Top"] = { 0.5, 0 }, ["Top Right"] = { 1, 0 },
	["Bottom Left"] = { 0, 1 }, ["Bottom"] = { 0.5, 1 }, ["Bottom Right"] = { 1, 1 },
}
local function num(key, default, lo, hi)
	local n = tonumber(cfg.Customize[key]) or default
	return math.clamp(n, lo, hi)
end

local function applyMenuPosition()
	local a = MENU_ANCHOR[cfg.Customize["Menu Position"]] or MENU_ANCHOR.Center
	local sc = menuScale.Scale
	local halfW, halfH = 350 * sc, (main.Size.Y.Offset / 2) * sc
	local ox = a[1] == 0 and (halfW + 8) or (a[1] == 1 and -(halfW + 8)) or 0
	local oy = a[2] == 0 and (halfH + 8) or (a[2] == 1 and -(halfH + 8)) or 0
	local pos = UDim2.new(a[1], ox + num("Menu Offset X", 0, -2000, 2000), a[2], oy + num("Menu Offset Y", 0, -2000, 2000))
	if collapsed then expandedPos = pos else main.Position = pos end -- đang thu nhỏ: giữ thanh ở trên cùng, áp vị trí mới khi mở lại
end

local function applyLogoSize()
	local s = num("Logo Size", 44, 28, 90)
	toggleButton.Size = UDim2.fromOffset(s, s)
end

local function applyLogoPosition()
	local s = num("Logo Size", 44, 28, 90)
	local m = s / 2 + 12
	local p = cfg.Customize["Logo Position"]
	if p == "Right" then toggleButton.Position = UDim2.new(1, -m, 0.5, 0)
	elseif p == "Top" then toggleButton.Position = UDim2.new(0.5, 0, 0, m)
	elseif p == "Bottom" then toggleButton.Position = UDim2.new(0.5, 0, 1, -m)
	else toggleButton.Position = UDim2.new(0, m, 0.5, 0) end
end

Hooks["Menu Position"] = applyMenuPosition
Hooks["Menu Offset X"] = applyMenuPosition
Hooks["Menu Offset Y"] = applyMenuPosition
Hooks["Menu Scale"] = function()
	userScale = num("Menu Scale", 100, 50, 130) / 100
	fitMenuToScreen()
	applyMenuPosition()
end
Hooks["Logo Position"] = applyLogoPosition
Hooks["Logo Size"] = function() applyLogoSize(); applyLogoPosition() end

-- ===== Xóa thông báo (Setting > Remove Notifications) =====
-- Ẩn các ScreenGui thông báo của game (tên có chữ "notif"); tắt công tắc hoặc xóa menu sẽ khôi phục lại.
local notifHidden, notifConn = {}, nil
local function isNotifGui(o)
	return o ~= gui and o:IsA("ScreenGui") and o.Name:lower():find("notif", 1, true) ~= nil
end
local function hideNotif(o)
	if o.Enabled then notifHidden[o] = true; o.Enabled = false end
end
local function applyNotifications()
	if cfg.Setting["Remove Notifications"] then
		for _, o in ipairs(playerGui:GetChildren()) do
			if isNotifGui(o) then hideNotif(o) end
		end
		if not notifConn then
			notifConn = playerGui.ChildAdded:Connect(function(o)
				task.defer(function()
					if cfg.Setting["Remove Notifications"] and isNotifGui(o) then hideNotif(o) end
				end)
			end)
		end
	else
		if notifConn then notifConn:Disconnect(); notifConn = nil end
		for o in pairs(notifHidden) do
			if o.Parent then o.Enabled = true end
		end
		table.clear(notifHidden)
	end
end
Hooks["Remove Notifications"] = applyNotifications
restoreNotifications = function()
	if notifConn then notifConn:Disconnect(); notifConn = nil end
	for o in pairs(notifHidden) do
		if o.Parent then o.Enabled = true end
	end
	table.clear(notifHidden)
end

-- Áp dụng giá trị đã lưu khi mở menu
userScale = num("Menu Scale", 100, 50, 130) / 100
fitMenuToScreen()
applyMenuPosition()
applyLogoSize()
applyLogoPosition()
applyNotifications()

-- ===== Auto Load Script: lưu cấu hình + tự chạy lại script sau khi teleport / đổi server =====
-- Cần executor hỗ trợ queue_on_teleport, writefile, readfile. Đặt file script vào thư mục workspace
-- (tên khớp "Script File") hoặc nhập link raw vào "Script URL".
do
	local HttpService = game:GetService("HttpService")
	local CONFIG_FILE = "Halowinscript_Config.json"
	local queueFn = (type(queue_on_teleport) == "function" and queue_on_teleport)
		or (type(syn) == "table" and syn.queue_on_teleport) or (type(fluxus) == "table" and fluxus.queue_on_teleport)

	local lastSaved
	local function saveConfig()
		if type(writefile) ~= "function" then return end
		local ok, enc = pcall(function() return HttpService:JSONEncode(cfg) end)
		if ok and enc ~= lastSaved then
			if pcall(writefile, CONFIG_FILE, enc) then lastSaved = enc end
		end
	end

	local function buildLoader()
		local st = cfg.Setting
		local url = tostring(st["Script URL"] or "")
		local file = tostring(st["Script File"] or "")
		return ([[
repeat task.wait() until game:IsLoaded()
repeat task.wait() until game:GetService("Players").LocalPlayer
task.wait(3)
local GE = (type(getgenv) == "function" and getgenv()) or _G
if game.JobId ~= "" and GE.__HaloAutoLoadJob == game.JobId then return end -- đã tự chạy trong server này: không chạy lần 2
GE.__HaloAutoLoadJob = game.JobId
local HS = game:GetService("HttpService")
local on = false
pcall(function()
	if isfile(%q) then on = HS:JSONDecode(readfile(%q)).Setting["Auto Load Script"] == true end
end)
if not on then return end
local src
local url, file = %q, %q
if url ~= "" then
	local ok, r = pcall(function() return game:HttpGet(url) end)
	if ok then src = r end
end
if not src and file ~= "" and isfile and isfile(file) then src = readfile(file) end
-- không thấy file theo tên đã ghi: tự tìm file Halowinscript*.lua (số phiên bản lớn nhất) trong thư mục workspace
if not src and type(listfiles) == "function" then
	local best, bestN = nil, -1
	for _, dir in ipairs({ "", "." }) do
		local okL, list = pcall(listfiles, dir)
		if okL and type(list) == "table" then
			for _, f in ipairs(list) do
				local nm = tostring(f):gsub("\\", "/"):match("([^/]+)$")
				if nm and nm:lower():find("^halowin") and nm:lower():find("%%.lua$") then
					local n = tonumber(nm:match("(%%d+)%%.lua$")) or 0
					if n > bestN then best, bestN = f, n end
				end
			end
		end
		if best then break end
	end
	if best then pcall(function() src = readfile(best) end) end
end
if src then
	local f, e = loadstring(src)
	if f then
		local okRun, eRun = pcall(f)
		if not okRun then warn("[Halowinscript] lỗi khi chạy lại: " .. tostring(eRun)) end
	else
		warn("[Halowinscript] không nạp được script: " .. tostring(e))
	end
else
	warn("[Halowinscript] không tìm thấy file script để chạy lại (đặt file Halowinscript*.lua vào thư mục workspace)")
end
]]):format(CONFIG_FILE, CONFIG_FILE, url, file)
	end

	local queued = false
	local function queueReload()
		if not queueFn or queued or not cfg.Setting["Auto Load Script"] then return end
		saveConfig()
		if pcall(queueFn, buildLoader()) then queued = true end
	end

	Hooks["Auto Load Script"] = function() saveConfig(); queueReload() end
	Hooks["Script URL"] = function() queued = false; saveConfig(); queueReload() end
	Hooks["Script File"] = Hooks["Script URL"]

	track(player.OnTeleport:Connect(function()
		saveConfig()
		queueReload() -- đã xếp hàng từ trước thì không xếp thêm (tránh chạy 2 lần)
	end))
	-- Xếp hàng ngay khi vừa chạy script nếu đã bật sẵn: trước đây chỉ xếp lúc bấm công tắc / lúc đang teleport nên hay không kịp chạy lại
	task.defer(queueReload)

	task.spawn(function() -- lưu cấu hình định kỳ để giữ lại các công tắc đã bật
		while gui.Parent do
			saveConfig()
			task.wait(3)
		end
	end)
	queueReload()
end

-- ===== Ẩn chữ "Chết Gần Đây - Đã tắt PvP" (và bảng trạng thái PvP tương tự) hiện giữa màn hình / trên đầu nhân vật =====
do
	local PAT = { "chết gần đây", "recently died", "đã tắt pvp", "pvp disabled", "pvp is off" }
	local function isBanner(t)
		t = tostring(t or ""):lower()
		for _, k in ipairs(PAT) do if t:find(k, 1, true) then return true end end
		return false
	end
	local function hideIn(root)
		if not root then return end
		for _, d in ipairs(root:GetDescendants()) do
			if d:IsA("TextLabel") and isBanner(d.Text) then
				pcall(function()
					d.Visible = false
					d.TextTransparency = 1
					local bb = d:FindFirstAncestorWhichIsA("BillboardGui")
					if bb then bb.Enabled = false end
				end)
			end
		end
	end
	task.spawn(function()
		while gui.Parent do
			if (cfg.Setting or {})["Hide PvP Banner"] ~= false then
				pcall(hideIn, player.Character)
				pcall(hideIn, playerGui:FindFirstChild("Main"))
			end
			task.wait(0.5)
		end
	end)
end

-- ===== Farm: cày quái, nhận nhiệm vụ, bay lại gần chỗ quái và bắt đầu đánh =====
-- Dùng vũ khí và kỹ năng đã chọn ở Setting Farm / Skills. Chưa thử trong game: tên quái, tên nhiệm vụ và remote theo trí nhớ.
do
	local VIM = game:GetService("VirtualInputManager")
	local VU = game:GetService("VirtualUser")
	local RT = ENV.HalloweenRT
	local CollectionService = game:GetService("CollectionService")
	local function commF() return getRemote("CommF_") or getRemote("CommonF") end

	-- ===== M1 không click màn hình =====
	-- Gửi thẳng đòn đánh thường lên server (RegisterAttack + RegisterHit) cho quái trong tầm, kèm tool:Activate().
	-- KHÔNG dùng VirtualUser / VirtualInputManager nên không có click chuột ảo lên màn hình.
	do
		local okNet, Net = pcall(function() return game:GetService("ReplicatedStorage"):WaitForChild("Modules", 3):WaitForChild("Net", 3) end)
		local regAttack = okNet and Net and Net:FindFirstChild("RE/RegisterAttack")
		local regHit = okNet and Net and Net:FindFirstChild("RE/RegisterHit")
		local HIT_PARTS = { "RightLowerArm", "RightUpperArm", "LeftLowerArm", "LeftUpperArm", "RightHand", "LeftHand", "HumanoidRootPart" }
		RT.m1Hit = function(tool, range)
			if tool then pcall(function() tool:Activate() end) end
			if not (regAttack and regHit) then return end
			local ch = player.Character
			local root = ch and ch:FindFirstChild("HumanoidRootPart")
			local en = workspace:FindFirstChild("Enemies")
			if not (root and en) then return end
			range = range or 60
			-- BẢN 28: đánh nhiều con cùng lúc (tối đa 12 con trong tầm), nhịp đánh nhanh
			local targets, first = {}, nil
			for _, mb in ipairs(en:GetChildren()) do
				local h = mb:FindFirstChildOfClass("Humanoid")
				local r = mb:FindFirstChild("HumanoidRootPart")
				if h and r and h.Health > 0 and (r.Position - root.Position).Magnitude <= range then
					local part
					for _, n in ipairs(HIT_PARTS) do part = mb:FindFirstChild(n); if part then break end end
					part = part or r
					targets[#targets + 1] = { mb, part }
					first = first or part
					if #targets >= 12 then break end
				end
			end
			if not first then return end
			pcall(function() regAttack:FireServer(0) end)
			pcall(function() regHit:FireServer(first, targets) end)
		end
	end

	-- Nhiệm vụ Sea 1: { cấp tối thiểu, tên nhiệm vụ, số thứ tự, tên quái }
	local SEA1 = {
		{ 1, "BanditQuest1", 1, "Bandit" }, { 10, "JungleQuest", 1, "Monkey" }, { 15, "JungleQuest", 2, "Gorilla" },
		{ 30, "BuggyQuest1", 1, "Pirate" }, { 40, "BuggyQuest1", 2, "Brute" }, { 60, "DesertQuest", 1, "Desert Bandit" },
		{ 75, "DesertQuest", 2, "Desert Officer" }, { 90, "SnowQuest", 1, "Snow Bandit" }, { 100, "SnowQuest", 2, "Snowman" },
		{ 120, "MarineQuest2", 1, "Chief Petty Officer" }, { 150, "SkyQuest", 1, "Sky Bandit" }, { 175, "SkyQuest", 2, "Dark Master" },
		{ 190, "PrisonerQuest", 1, "Prisoner" }, { 210, "PrisonerQuest", 2, "Dangerous Prisoner" },
		{ 250, "ColosseumQuest", 1, "Toga Warrior" }, { 275, "ColosseumQuest", 2, "Gladiator" },
		{ 300, "MagmaQuest", 1, "Military Soldier" }, { 325, "MagmaQuest", 2, "Military Spy" },
		{ 375, "FishmanQuest", 1, "Fishman Warrior" }, { 400, "FishmanQuest", 2, "Fishman Commando" },
		{ 450, "SkyExp1Quest", 1, "God's Guard" }, { 475, "SkyExp1Quest", 2, "Shanda" },
		{ 525, "SkyExp2Quest", 1, "Royal Squad" }, { 550, "SkyExp2Quest", 2, "Royal Soldier" },
		{ 625, "FountainQuest", 1, "Galley Pirate" }, { 650, "FountainQuest", 2, "Galley Captain" },
	}
	local SEA2 = {
		{ 700, "Area1Quest", 1, "Raider" }, { 725, "Area1Quest", 2, "Mercenary" }, { 775, "Area2Quest", 1, "Swan Pirate" },
		{ 800, "Area2Quest", 2, "Factory Staff" }, { 875, "MarineQuest3", 1, "Marine Lieutenant" }, { 900, "MarineQuest3", 2, "Marine Captain" },
		{ 950, "ZombieQuest", 1, "Zombie" }, { 975, "ZombieQuest", 2, "Vampire" }, { 1000, "SnowMountainQuest", 1, "Snow Trooper" },
		{ 1050, "SnowMountainQuest", 2, "Winter Warrior" }, { 1100, "IceSideQuest", 1, "Lab Subordinate" }, { 1125, "IceSideQuest", 2, "Horned Warrior" },
		{ 1175, "FireSideQuest", 1, "Magma Ninja" }, { 1200, "FireSideQuest", 2, "Lava Pirate" }, { 1250, "ShipQuest1", 1, "Ship Deckhand" },
		{ 1275, "ShipQuest1", 2, "Ship Engineer" }, { 1300, "ShipQuest2", 1, "Ship Steward" }, { 1325, "ShipQuest2", 2, "Ship Officer" },
		{ 1350, "FrostQuest", 1, "Arctic Warrior" }, { 1375, "FrostQuest", 2, "Snow Lurker" }, { 1425, "ForgottenQuest", 1, "Sea Soldier" },
		{ 1450, "ForgottenQuest", 2, "Water Fighter" },
	}
	local SEA3 = {
		{ 1500, "PiratePortQuest", 1, "Pirate Millionaire" }, { 1525, "PiratePortQuest", 2, "Pistol Billionaire" },
		{ 1575, "AmazonQuest", 1, "Dragon Crew Warrior" }, { 1600, "AmazonQuest", 2, "Dragon Crew Archer" },
		{ 1625, "AmazonQuest2", 1, "Female Islander" }, { 1650, "AmazonQuest2", 2, "Giant Islander" },
		{ 1700, "MarineTreeIsland", 1, "Marine Commodore" }, { 1725, "MarineTreeIsland", 2, "Marine Rear Admiral" },
		{ 1775, "DeepForestIsland3", 1, "Fishman Raider" }, { 1800, "DeepForestIsland3", 2, "Fishman Captain" },
		{ 1825, "DeepForestIsland", 1, "Forest Pirate" }, { 1850, "DeepForestIsland", 2, "Mythological Pirate" },
		{ 1900, "DeepForestIsland2", 1, "Jungle Pirate" }, { 1925, "DeepForestIsland2", 2, "Musketeer Pirate" },
		{ 1975, "HauntedQuest1", 1, "Reborn Skeleton" }, { 2000, "HauntedQuest1", 2, "Living Zombie" },
		{ 2025, "HauntedQuest2", 1, "Demonic Soul" }, { 2050, "HauntedQuest2", 2, "Posessed Mummy" },
		{ 2075, "NutsIslandQuest", 1, "Peanut Scout" }, { 2100, "NutsIslandQuest", 2, "Peanut President" },
		{ 2125, "IceCreamIslandQuest", 1, "Ice Cream Chef" }, { 2150, "IceCreamIslandQuest", 2, "Ice Cream Commander" },
		{ 2200, "CakeQuest1", 1, "Cookie Crafter" }, { 2225, "CakeQuest1", 2, "Cake Guard" },
		{ 2250, "CakeQuest2", 1, "Baking Staff" }, { 2275, "CakeQuest2", 2, "Head Baker" },
		{ 2300, "ChocQuest1", 1, "Cocoa Warrior" }, { 2325, "ChocQuest1", 2, "Chocolate Bar Battler" },
		{ 2350, "ChocQuest2", 1, "Sweet Thief" }, { 2375, "ChocQuest2", 2, "Candy Rebel" },
		{ 2400, "CandyQuest1", 1, "Candy Pirate" }, { 2425, "CandyQuest1", 2, "Snow Demon" },
		{ 2450, "TikiQuest1", 1, "Isle Outlaw" }, { 2475, "TikiQuest1", 2, "Island Boy" },
		{ 2500, "TikiQuest2", 1, "Sun-kissed Warrior" }, { 2525, "TikiQuest2", 2, "Isle Champion" },
		{ 2550, "TikiQuest3", 1, "Serpent Hunter" }, { 2575, "TikiQuest3", 2, "Skull Slayer" },
	}
	local function playerLevel()
		local d = player:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		return l and tonumber(l.Value) or 1
	end
	local function questTable()
		local pid = ENV.HalloweenPid()
		return (pid == 2753915549 and SEA1) or (pid == 4442272183 and SEA2) or (pid == 7449423635 and SEA3) or nil
	end
	-- Farm Bones / Katakuri / Tyrant: CHỈ nhận nhiệm vụ ở đúng 3 NPC (Lâu Đài Bóng Tối 2, Bánh Kem 2, Tiki 3), không dùng NPC nhiệm vụ nào khác
	local SPECIAL_NPC = { HauntedQuest = "HauntedQuest2", CakeQuest = "CakeQuest2", TikiQuest = "TikiQuest3" }
	-- Nhiệm vụ phù hợp cấp hiện tại; prefixes (nếu có) giới hạn theo nhóm nhiệm vụ
	local function questFor(level, prefixes)
		local tbl = questTable()
		if not tbl then return nil end
		local pick, first
		for _, q in ipairs(tbl) do
			local okPrefix = not prefixes
			if prefixes then
				for _, pf in ipairs(prefixes) do if q[2]:sub(1, #pf) == pf and (not SPECIAL_NPC[pf] or q[2] == SPECIAL_NPC[pf]) then okPrefix = true end end
			end
			if okPrefix then
				first = first or q
				if level >= q[1] then pick = q end
			end
		end
		return pick or first
	end
	local qCache = { t = -1, v = false }
	local function questActive()
		-- BẢN 29: nhiệm vụ còn hiệu lực khi bảng còn hiện, HOẶC chữ tiến độ "(x/y)" còn x < y; chỉ coi là xong khi đủ số quái hoặc bảng mất liên tục > 4 giây
		local now = os.clock()
		if now - qCache.t < 0.25 then return qCache.v end
		local RTq = ENV.HalloweenRT
		local v = false
		local main = playerGui:FindFirstChild("Main")
		local q = main and main:FindFirstChild("Quest")
		local pa, pb
		if q then
			local a, b
			for _, d in ipairs(q:GetDescendants()) do
				if d:IsA("TextLabel") or d:IsA("TextButton") then
					local x, y = tostring(d.Text):match("(%d+)%s*/%s*(%d+)")
					if x then a, b = tonumber(x), tonumber(y) break end
				end
			end
			pa, pb = a, b
			if a and b then
				if a < b then v = true end -- chưa đủ số quái: chưa xong, dù bảng chớp tắt
			elseif q.Visible then v = true end
		end
		if v and RTq then RTq.qLastActive = now end
		if not v and RTq then
			if RTq.questAcceptedAt and now - RTq.questAcceptedAt < 6 then v = true end -- vừa nhận: bảng hiện trễ
			local doneByCount = false
			if q then
				for _, d in ipairs(q:GetDescendants()) do
					if d:IsA("TextLabel") then
						local x, y = tostring(d.Text):match("(%d+)%s*/%s*(%d+)")
						if x and tonumber(x) >= tonumber(y) then doneByCount = true break end
					end
				end
			end
			if not v and not doneByCount and RTq.qLastActive and now - RTq.qLastActive < 2 then v = true end -- bảng chớp tắt thoáng qua
		end
		-- BẢN 30: KHOÁ NHIỆM VỤ. Có nhiệm vụ đang làm (script nhận hoặc nhận tay) thì coi là CHƯA XONG cho tới khi:
		--  (a) bảng ghi đủ số quái (x >= y), hoặc (b) bảng biến mất LIÊN TỤC > 6 giây khi đã làm gần đủ (x >= y-1), hoặc (c) bảng mất liên tục > 90 giây (bị bỏ / mất thật).
		-- Bảng chớp / ẩn / hồi sinh / hết quái chờ spawn đều KHÔNG mở khoá, nên không nhận nhiệm vụ khác giữa chừng.
		if RTq then
			local lock = RTq.questLock
			if lock then
				if pa and pb then
					if lock.a and pa < lock.a then lock.a = nil end -- số quái tụt về (nhiệm vụ mới thay thế): đọc lại từ đầu
					lock.a, lock.b = pa, pb
				end
				if pa and pb and pa >= pb then
					RTq.questLock = nil; v = false -- đủ số quái: xong thật
				elseif v then
					lock.goneAt = nil
				else
					lock.goneAt = lock.goneAt or now
					local gone = now - lock.goneAt
					local near = lock.a and lock.b and lock.a >= lock.b - 1
					if (near and gone > 6) or gone > 60 then RTq.questLock = nil else v = true end -- BẢN 34: 20 -> 60 giây, tránh nhận nhiệm vụ khác khi bảng ẩn tạm
				end
			elseif v then
				RTq.questLock = { key = "manual", at = now } -- nhiệm vụ có sẵn (nhận tay / từ lần trước): cũng giữ, không nhận cái khác
			end
		end
		qCache.t, qCache.v = now, v
		return v
	end

	-- Nhiệm vụ của từng boss (ghi theo trí nhớ, chưa thử trong game; sai thì sửa ở đây). Boss không có trong bảng thì dùng nhiệm vụ theo cấp.
	-- Dạng: [tên boss] = { tên nhiệm vụ, số thứ tự }
	ENV.HalloweenBossQuest = {
		["Gorilla King"] = { "JungleQuest", 3 }, ["Bobby"] = { "BuggyQuest1", 3 }, ["Yeti"] = { "SnowQuest", 3 },
		["Vice Admiral"] = { "MarineQuest2", 2 }, ["Warden"] = { "ImpelQuest", 1 }, ["Chief Warden"] = { "ImpelQuest", 2 }, ["Swan"] = { "ImpelQuest", 3 },
		["Magma Admiral"] = { "MagmaQuest", 3 }, ["Fishman Lord"] = { "FishmanQuest", 3 }, ["Wysper"] = { "SkyExp1Quest", 3 },
		["Thunder God"] = { "SkyExp2Quest", 3 }, ["Cyborg"] = { "FountainQuest", 3 }, ["Diamond"] = { "Area1Quest", 3 },
		["Jeremy"] = { "Area2Quest", 3 }, ["Fajita"] = { "MarineQuest3", 3 }, ["Smoke Admiral"] = { "IceSideQuest", 3 },
		["Tide Keeper"] = { "ForgottenQuest", 3 }, ["Stone"] = { "PiratePortQuest", 3 }, ["Island Empress"] = { "AmazonQuest2", 3 },
		["Kilo Admiral"] = { "MarineTreeIsland", 3 }, ["Captain Elephant"] = { "DeepForestIsland", 3 },
		["Beautiful Pirate"] = { "DeepForestIsland2", 3 }, ["Cake Queen"] = { "IceCreamIslandQuest", 3 },
	}
	ENV.HalloweenBossQuestFor = function(bossName)
		if not bossName then return nil end
		local want = tostring(bossName):lower()
		for n, v in pairs(ENV.HalloweenBossQuest) do
			if n:lower() == want then return { 0, v[1], v[2], n } end
		end
	end

	local BONE_MOBS = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
	-- Katakuri (Cake Prince) xuất hiện sau khi cày quái đảo Cake / Chocolate; Tyrant of the Skies ở đảo Tiki Outpost.
	-- Ghi theo trí nhớ, chưa thử trong game.
	local CAKE_MOBS = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker", "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief", "Candy Rebel" }
	local CAKE_LAND_MOBS = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
	local TYRANT_MOBS = { "Isle Outlaw", "Island Boy", "Sun-kissed Warrior", "Isle Champion", "Serpent Hunter", "Skull Slayer" } -- quái đảo Tiki Outpost
	local function enemyPresent(prefix)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and bossNameIs(mb.Name, prefix) then return mb.Name end
		end
	end
	-- Nguyên liệu -> quái rơi ra nó (gom đủ 3 sea; quái không có ở sea hiện tại sẽ tự bị bỏ qua). Ghi theo trí nhớ, sai thì sửa ở đây.
	local MATERIAL_MOBS = {
		["Magma Ore"] = { "Military Soldier", "Military Spy", "Lava Pirate", "Magma Ninja" },
		["Fish Tail"] = { "Fishman Warrior", "Fishman Commando", "Fishman Raider", "Fishman Captain" },
		["Scrap Metal"] = { "Pirate", "Brute", "Mercenary", "Swan Pirate", "Factory Staff" },
		["Leather"] = { "Brute", "Marine Captain", "Jungle Pirate", "Forest Pirate" },
		["Angel Wings"] = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
		["Mystic Droplet"] = { "Sea Soldier", "Water Fighter" },
		["Radioactive Material"] = { "Factory Staff" },
		["Vampire Fangs"] = { "Vampire" },
		["Demonic Wisp"] = { "Demonic Soul" },
		["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
		["Dragon Scale"] = { "Dragon Crew Warrior", "Dragon Crew Archer" },
		["Gunpowder"] = { "Pistol Billionaire" },
		["Mini Tusk"] = { "Mythological Pirate" },
	}

	-- Xác định đang farm kiểu nào. Trả về { mobs, quest, weapon, noAttack, aura } hoặc nil
	-- Chạy đúng 1 kiểu: "Start Farm" (Level / Bones / Aura) được ưu tiên, sau đó tới "Start Farm Material", rồi "Start Farm Mastery".
	-- Thông thạo của vũ khí loại kind (Melee / Sword): lấy tool đầu tiên đang có, không có tool nào thì coi như đủ 600 để không farm
	local function masteryOf(kind)
		for _, holder in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.ToolTip == kind then
						local lv = t:FindFirstChild("Level")
						return lv and tonumber(lv.Value) or 0
					end
				end
			end
		end
		return 600
	end

		-- ===== Nhiệm vụ thông minh =====
	-- Luôn ưu tiên nhiệm vụ CAO NHẤT hợp cấp. Nếu quái của nhiệm vụ đó chưa spawn (đang trống / chưa ra đủ) hơn vài giây
	-- thì nhận nhiệm vụ cao thứ hai (rồi thứ ba...) có quái đang sống. Đang làm dở nhiệm vụ nào mà quái của nó còn thì GIỮ NGUYÊN,
	-- xong nhiệm vụ mới xét lại từ nhiệm vụ cao nhất. sameGroup = true: chỉ đổi trong cùng 1 nhóm nhiệm vụ (cùng NPC / đảo) — dùng cho farm Level.
	do
	local SQ = { cur = {}, lowSince = {} }
	local SQ_MIN_ALIVE = 1 -- số quái đang sống tối thiểu để coi là "đã spawn"
	local SQ_WAIT = 4      -- giây chờ quái nhiệm vụ cao nhất spawn trước khi chuyển sang nhiệm vụ kế
	local function sqAlive(mobName)
		local en = workspace:FindFirstChild("Enemies")
		local n = 0
		if en then
			for _, mb in ipairs(en:GetChildren()) do
				local h = mb:FindFirstChildOfClass("Humanoid")
				if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and bossNameIs(mb.Name, mobName) then n = n + 1 end
			end
		end
		return n
	end
	function RT.smartQuest(level, prefixes, sameGroup)
		local tbl = questTable()
		if not tbl then return nil end
		-- BẢN 34: đã nhận nhiệm vụ nào thì GIỮ ĐÚNG nhiệm vụ + quái đó cho tới khi xong.
		-- Trước đây quái nhiệm vụ chưa spawn kịp > 4 giây là script đổi sang nhiệm vụ / quái khác (sang bãi khác) dù nhiệm vụ cũ chưa xong.
		do
			local acc = RT.acceptedQuest
			if acc then
				if not questActive() then
					RT.acceptedQuest, RT.accNoMobAt = nil, nil -- nhiệm vụ đã xong / mất thật: xét lại từ đầu
				else
					local okGroup, inTbl = true, false
					for _, e in ipairs(tbl) do if e[2] == acc[2] and e[3] == acc[3] then inTbl = true end end
					if prefixes then
						okGroup = false
						for _, pf in ipairs(prefixes) do if acc[2]:sub(1, #pf) == pf then okGroup = true end end
					end
					if okGroup and inTbl then
						if sqAlive(acc[4]) >= 1 then RT.accNoMobAt = nil else RT.accNoMobAt = RT.accNoMobAt or os.clock() end
						if not RT.accNoMobAt or os.clock() - RT.accNoMobAt < 90 then return acc end
						RT.acceptedQuest, RT.accNoMobAt = nil, nil -- quái nhiệm vụ không ra suốt 90 giây: thả ra, chọn lại
					end
				end
			end
		end
		local list = {}
		for _, q in ipairs(tbl) do
			local okPrefix = not prefixes
			if prefixes then
				for _, pf in ipairs(prefixes) do if q[2]:sub(1, #pf) == pf and (not SPECIAL_NPC[pf] or q[2] == SPECIAL_NPC[pf]) then okPrefix = true end end
			end
			if okPrefix and level >= q[1] then list[#list + 1] = q end
		end
		if #list == 0 then return questFor(level, prefixes) end
		table.sort(list, function(a, b) return a[1] > b[1] end)
		local top = list[1]
		if sameGroup then
			local same = {}
			for _, q in ipairs(list) do if q[2] == top[2] then same[#same + 1] = q end end
			list = same
		end
		local gkey = table.concat(prefixes or { "*" }, ",") .. (sameGroup and ("|" .. top[2]) or "")
		local now = os.clock()
		-- đang làm dở nhiệm vụ này và quái của nó còn: giữ nguyên, không bỏ giữa chừng
		local cur = SQ.cur[gkey]
		if cur and questActive() and sqAlive(cur[4]) >= 1 then return cur end
		-- nhiệm vụ cao nhất có quái -> dùng luôn
		if sqAlive(top[4]) >= SQ_MIN_ALIVE then
			SQ.lowSince[gkey] = nil
			SQ.cur[gkey] = top
			return top
		end
		-- quái nhiệm vụ cao nhất chưa spawn: chờ một chút (có thể do map chưa tải), rồi qua nhiệm vụ kế tiếp có quái
		SQ.lowSince[gkey] = SQ.lowSince[gkey] or now
		if now - SQ.lowSince[gkey] >= SQ_WAIT then
			for i = 2, #list do
				if sqAlive(list[i][4]) >= SQ_MIN_ALIVE then
					SQ.cur[gkey] = list[i]
					return list[i]
				end
			end
		end
		SQ.cur[gkey] = top
		return top
	end
	end

	-- BẢN 33: xoay vòng NPC nhiệm vụ cho Farm Bones / Katakuri / Tyrant (chim). Trước đây luôn nhận lại nhiệm vụ CAO NHẤT của 1 NPC;
	-- giờ xong nhiệm vụ nào thì đi nhận nhiệm vụ kế tiếp trong nhóm (NPC khác), bỏ qua nhiệm vụ nhận hỏng (60 giây) hoặc quái chưa spawn.
	do
		local base = RT.smartQuest
		local function aliveOf(name)
			local en, n = workspace:FindFirstChild("Enemies"), 0
			if en then
				for _, mb in ipairs(en:GetChildren()) do
					local h = mb:FindFirstChildOfClass("Humanoid")
					if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and bossNameIs(mb.Name, name) then n = n + 1 end
				end
			end
			return n
		end
		RT.smartQuest = function(level, prefixes, sameGroup)
			local q = base(level, prefixes, sameGroup)
			if (cfg.Farm or {})["Rotate Quest NPCs"] == false or sameGroup or not prefixes or not q then return q end
			local pf = prefixes[1]
			local acc = RT.specialAccepted
			if acc and acc[2]:sub(1, #pf) == pf then
				if questActive() then return acc end -- đang làm dở: giữ nguyên
				RT.rotLast = RT.rotLast or {}
				RT.rotLast[pf] = acc[2] .. acc[3]
				RT.specialAccepted = nil
			end
			local last = RT.rotLast and RT.rotLast[pf]
			if not last then return q end
			local list = {}
			for _, e in ipairs(questTable() or {}) do
				if e[2]:sub(1, #pf) == pf and level >= e[1] and (not SPECIAL_NPC[pf] or e[2] == SPECIAL_NPC[pf]) then list[#list + 1] = e end
			end
			if #list <= 1 then return q end
			table.sort(list, function(a, b) return a[1] < b[1] end)
			local idx = 0
			for i, e in ipairs(list) do if e[2] .. e[3] == last then idx = i end end
			local now = os.clock()
			for step = 1, #list do
				local e = list[(idx + step - 1) % #list + 1]
				if not (RT.rotBad and (RT.rotBad[e[2] .. e[3]] or 0) > now) and aliveOf(e[4]) >= 1 then return e end
			end
			return q
		end
	end

	local function baseMode()
		if RT.flyBusy then return nil end -- Raid / nhặt Trái đang tự bay: engine farm đứng yên, không kéo nhân vật về điểm cũ
		local bm = RT.bossMode and RT.bossMode()
		-- BẢN 31: còn quái đã gom chưa chết thì đánh hết rồi mới chuyển sang boss (đã vào trận boss thì giữ nguyên)
		if bm and not (RT.bossLatchAt and os.clock() - RT.bossLatchAt < 3) and RT.gatheredAlive and RT.gatheredAlive() then bm = nil end
		if bm then RT.bossLatchAt = os.clock(); bm.boss = true return bm end -- boss đang có mặt: ưu tiên đánh boss (đánh dấu để vẫn nhận nhiệm vụ theo level)
		if RT.bossSummoning then return nil end -- đang đi triệu hồi boss: dừng farm thường
		local rm = RT.raidMode and RT.raidMode()
		if rm then return rm end -- đang trong Raid
		local f = cfg.Farm or {}
		local lv = playerLevel()
					if f["Auto Farm Level"] and not f["Start Farm"] then
				local q = RT.smartQuest(lv, nil, true)
			local sel = f["Select Monster"]
			if sel and sel ~= "" and sel ~= "Auto (by level)" then
				local qq
				for _, e in ipairs(questTable() or {}) do if e[4] == sel then qq = e end end
				return { quest = qq, mobs = { sel }, questKind = "level" }
			end
			return { quest = q, mobs = q and { q[4] } or nil, questKind = "level" }
		end
		if f["Start Farm"] then
			local method = f["Select Method Farm"]
			local useQuest = f["Auto Quest"] ~= false -- chỉ Bones / Katakuri / Tyrant mới dùng công tắc này
			if method == "Farm Bones" then
								-- Nhiệm vụ thông minh: nhận nhiệm vụ cao nhất; quái của nó chưa spawn thì nhận nhiệm vụ cao thứ hai
				local q = RT.smartQuest(lv, { "HauntedQuest" })
				-- Xương rơi từ cả 4 loại quái Haunted Castle: đánh con nào gần nhất, nhưng ưu tiên quái của nhiệm vụ đang làm (prefer)
				return { quest = useQuest and q or nil, mobs = BONE_MOBS, prefer = q and q[4], questKind = "special" }
			elseif method == "Farm Katakuri" then
				local boss = enemyPresent("Cake Prince")
				if boss then return { mobs = { boss } } end -- Katakuri đã xuất hiện: đánh luôn
				if f["Ignore Summon and Attack Katakuri"] then return nil end -- chỉ đánh khi có, không cày để gọi
				-- Chỉ farm 1 đảo (Cake Land): nhiệm vụ CakeQuest, đánh cả 4 loại quái của đảo này, không chạy sang đảo Chocolate
								local q = RT.smartQuest(lv, { "CakeQuest" })
				return { quest = useQuest and q or nil, mobs = CAKE_LAND_MOBS, prefer = q and q[4], questKind = "special" }
			elseif method == "Farm Tyrant of the Skies" then
				local boss = enemyPresent("Tyrant of the Skies")
				if boss then return { mobs = { boss } } end
				-- Chưa có Tyrant: đánh các "mắt Tyrant" trước (hết mắt thì Tyrant mới ra); tên mắt nhận theo mẫu "tyrant" + "eye" trong workspace.Enemies
				local enE = workspace:FindFirstChild("Enemies")
				if enE then
					for _, m in ipairs(enE:GetChildren()) do
						local nm = m.Name:lower()
						local h = m:FindFirstChildOfClass("Humanoid")
						if nm:find("tyrant", 1, true) and nm:find("eye", 1, true) and h and h.Health > 0 and m:FindFirstChild("HumanoidRootPart") then
							return { mobs = { m.Name } }
						end
					end
				end
				if f["Ignore Summon and Attack Tyrant of the sky"] then return nil end
				-- chưa có Tyrant: cày quái đảo Tiki Outpost chờ (nhiệm vụ TikiQuest; việc gọi Tyrant ra chưa được làm)
								local q = RT.smartQuest(lv, { "TikiQuest" })
				return { quest = useQuest and q or nil, mobs = TYRANT_MOBS, prefer = q and q[4], questKind = "special" } -- BẢN 30: đánh toàn bộ quái đảo Tiki, ưu tiên quái nhiệm vụ
			elseif method == "Farm Dough King" then
				-- Chỉ làm đúng việc này: vòng triệu hồi (tab Boss) tự gọi Dough King bằng Sweet Chalice, có boss thì đánh, không farm gì khác
				local boss = enemyPresent("Dough King")
				if boss then return { mobs = { boss } } end
				return nil
			elseif method == "Farm Boss" then
				-- Chỉ farm boss đã chọn (Select Boss): vòng triệu hồi (nếu bật "Summon Selected Boss") + RT.bossMode lo gọi và đánh; chưa có boss thì đứng chờ
				local sel = tostring((cfg.Boss or {})["Select Boss"] or "")
				local boss = sel ~= "" and enemyPresent(sel == "Rip Indra" and "rip_indra" or sel)
				if boss then return { mobs = { boss } } end
				return nil
			elseif method == "Aura Farm" then
				return { aura = true }
			end
					local q = RT.smartQuest(lv, nil, true) -- Level Farm: nhận nhiệm vụ cấp độ khi farm level
			return { quest = q, mobs = q and { q[4] } or nil, questKind = "level" }
		elseif f["Start Farm Material"] then
			return { mobs = MATERIAL_MOBS[f["Select Material"]] or MATERIAL_MOBS["Magma Ore"], material = true }
		elseif (f["Auto Farm 600 Mastery Melee"] and masteryOf("Melee") < 600) or (f["Auto Farm 600 Mastery Sword"] and masteryOf("Sword") < 600) then
			local w = (f["Auto Farm 600 Mastery Melee"] and masteryOf("Melee") < 600) and "Melee" or "Sword"
			return { weapon = w, healthPct = tonumber(f["Mastery Health %"]) } -- cầm đúng loại vũ khí, farm quái theo cấp cho tới khi đạt 600
		elseif f["Start Farm Mastery"] then
			-- Thông thạo: cầm trái hoặc súng theo lựa chọn, tự hồi máu khi dưới % đã đặt
			return { weapon = f["Select Mastery Weapon"] == "Gun" and "Gun" or "Blox Fruit", healthPct = tonumber(f["Mastery Health %"]) }
		elseif f["Auto Farm Ken"] then
			return { noAttack = true } -- đứng sát quái để luyện Ken, không đánh
		end
	end

	local function activeMode()
		local mode = baseMode()
		-- BẢN 34: Bones / Katakuri / Tyrant đang làm nhiệm vụ đã nhận mà quái của nó còn sống -> chỉ đánh đúng loại quái đó (đứng 1 bãi, tính tiến độ nhiệm vụ)
		if mode and mode.questKind == "special" and not mode.boss and mode.quest and mode.mobs and #mode.mobs > 1 then
			local acc = RT.acceptedQuest
			if acc and mode.quest[2] == acc[2] and mode.quest[3] == acc[3] and questActive() and enemyPresent(acc[4]) then mode.mobs = { acc[4] } end
		end
		-- chỉ farm Mastery mới tự lấy quái nhiệm vụ theo cấp; Aura không bay qua đảo nhiệm vụ
		if mode and mode.weapon and not mode.quest and not mode.mobs then
			local spot = (cfg.Farm or {})["Mastery Farm Spot"] or "Level"
			local lv = playerLevel()
			if spot == "Katakuri" then
				local boss = enemyPresent("Cake Prince")
				if boss then mode.mobs = { boss } else mode.quest, mode.mobs, mode.questKind = RT.smartQuest(lv, { "CakeQuest" }), CAKE_LAND_MOBS, "special" end
			elseif spot == "Bones" then
				mode.quest, mode.mobs, mode.questKind = RT.smartQuest(lv, { "HauntedQuest" }), BONE_MOBS, "special"
				mode.prefer = mode.quest and mode.quest[4]
			elseif spot == "Tyrant of the Skies" then
				local boss = enemyPresent("Tyrant of the Skies")
				if boss then mode.mobs = { boss } else
										local q = RT.smartQuest(lv, { "TikiQuest" })
					mode.quest, mode.mobs, mode.questKind = q, TYRANT_MOBS, "special"; mode.prefer = q and q[4] -- BẢN 30: đánh toàn bộ quái Tiki
				end
			else
								local q = RT.smartQuest(lv, nil, true)
				if q then mode.quest, mode.mobs, mode.questKind = q, { q[4] }, "level" end
			end
		end
		return mode
	end

	local function validMob(mb)
		local h = mb and mb.Parent and mb:FindFirstChildOfClass("Humanoid")
		if not h or h.Health <= 0 or h.MaxHealth <= 0 then return false end
		local r = mb:FindFirstChild("HumanoidRootPart")
		if not r or not r.Parent then return false end
		-- BẢN 19: loại "quái ảo" = xác / model chưa tải đủ / toạ độ hỏng / chìm dưới map
		if h:GetState() == Enum.HumanoidStateType.Dead then return false end
		local pp = r.Position
		if pp ~= pp or pp.Y < -500 then return false end
		local nParts = 0
		for _, c in ipairs(mb:GetChildren()) do
			if c:IsA("BasePart") then nParts = nParts + 1; if nParts >= 2 then break end end
		end
		if nParts < 2 then -- quái có thân nằm trong thư mục / model con: đếm cả các bộ phận lồng bên trong
			for _, d in ipairs(mb:GetDescendants()) do
				if d:IsA("BasePart") then nParts = nParts + 1; if nParts >= 2 then break end end
			end
		end
		if nParts < 2 then return false end
		-- BẢN 19: nhãn tên (gắn ở HumanoidRootPart) nằm xa thân quái = quái ảo (chỉ thấy nhãn, không thấy thân). Quái vừa được kéo thì cho 1,5 giây để thân đuổi kịp
		local hd = mb:FindFirstChild("Head")
		if hd and hd:IsA("BasePart") and (hd.Position - r.Position).Magnitude > 25 then
			local pa = RT.pulledAt and RT.pulledAt[mb]
			if not (pa and os.clock() - pa < 1.5) then return false end
		end
		return r
	end
	local function nameMatches(name, list)
		if not list then return true end
		for _, n in ipairs(list) do if bossNameIs(name, n) then return true end end
		return false
	end
	local badMob = {} -- quái đánh mãi không mất máu (kẹt / bất tử): bỏ qua 30 giây
	task.spawn(function() -- dọn mục đã hết hạn / quái đã biến mất để bảng không phình mãi
		while gui.Parent do
			task.wait(20)
			for mb, t in pairs(badMob) do
				if t < os.clock() or not mb.Parent then badMob[mb] = nil end
			end
		end
	end)
	-- BẢN 31: theo dõi quái đã gom. RT.gatheredAt chỉ ghi quái thường (không ghi boss).
	RT.gatheredAt = RT.gatheredAt or setmetatable({}, { __mode = "k" })
	RT.gatheredAlive = function(hrp)
		if (cfg.Farm or {})["Kill Gathered Before Quest"] == false then return false end
		local en = workspace:FindFirstChild("Enemies")
		if not en then return false end
		if not hrp then local c0 = aliveCharacter(); hrp = c0 and c0:FindFirstChild("HumanoidRootPart") end
		if not hrp then return false end
		local now = os.clock()
		for mb, t in pairs(RT.gatheredAt) do
			if now - t < 12 and mb.Parent == en and not (badMob[mb] and badMob[mb] > now) and validMob(mb) then
				local r = mb:FindFirstChild("HumanoidRootPart")
				if r and (r.Position - hrp.Position).Magnitude < 150 then return true end
			end
		end
		return false
	end
	-- BẢN 31: "chỉ kéo quái không bị kéo về nơi spawn": quái đã kéo >1,2 giây mà bị server đẩy ngược xa chỗ vừa đặt (>60 stud) = đang bị kéo về spawn -> bỏ qua 20 giây
	do
	local pullLog = setmetatable({}, { __mode = "k" })
	local leashed = setmetatable({}, { __mode = "k" })
	RT.canPull = function(mb)
		if (cfg.Farm or {})["Pull Only Free Mobs"] == false then return true end
		local now = os.clock()
		if leashed[mb] and leashed[mb] > now then return false end
		local lg, r = pullLog[mb], mb:FindFirstChild("HumanoidRootPart")
		if lg and r then
			if now - lg.last > 6 then pullLog[mb] = nil
			elseif now - lg.first > 1.2 and (r.Position - lg.pos).Magnitude > 60 then
				leashed[mb] = now + 20; pullLog[mb] = nil
				return false
			end
		end
		return true
	end
	RT.notePull = function(mb, pos, isBoss)
		local now = os.clock()
		local lg = pullLog[mb]
		if lg and now - lg.last <= 6 then lg.last, lg.pos = now, pos else pullLog[mb] = { first = now, last = now, pos = pos } end
		if not isBoss then RT.gatheredAt[mb] = now end
	end
	end
	-- BẢN 34: chọn điểm đứng "trống" để kéo quái ra: ít vật cản (tường / cây / mái che), ít quái loại khác xung quanh,
	-- và không quá xa bãi quái (<= 60 stud) để quái không bị server kéo ngược về chỗ spawn. Lỗi gì thì trả nil -> dùng chỗ con quái như cũ.
	do
	RT.openSpot = function(center, names)
		local ok, res = pcall(function()
			local en = workspace:FindFirstChild("Enemies")
			local ignore = {}
			if en then ignore[#ignore + 1] = en end
			if player.Character then ignore[#ignore + 1] = player.Character end
			local rp = RaycastParams.new()
			rp.FilterType = Enum.RaycastFilterType.Exclude
			rp.FilterDescendantsInstances = ignore
			local op = OverlapParams.new()
			op.FilterType = Enum.RaycastFilterType.Exclude
			op.FilterDescendantsInstances = ignore
			local others = {}
			if en then
				for _, mb in ipairs(en:GetChildren()) do
					local r, h = mb:FindFirstChild("HumanoidRootPart"), mb:FindFirstChildOfClass("Humanoid")
					if r and h and h.Health > 0 and not nameMatches(mb.Name, names) then others[#others + 1] = r.Position end
				end
			end
			local function score(pos)
				local obstacles = #workspace:GetPartBoundsInRadius(pos + Vector3.new(0, 9, 0), 11, op)
				local crowd = 0
				for _, op2 in ipairs(others) do if (op2 - pos).Magnitude < 40 then crowd = crowd + 1 end end
				return obstacles * 2 + crowd * 3 + (pos - center).Magnitude / 20
			end
			local best, bestScore = center, score(center)
			for _, radius in ipairs({ 30, 60 }) do
				for k = 0, 7 do
					local a = k * math.pi / 4
					local c = center + Vector3.new(math.cos(a) * radius, 0, math.sin(a) * radius)
					local hit = workspace:Raycast(c + Vector3.new(0, 60, 0), Vector3.new(0, -160, 0), rp)
					if hit and hit.Material ~= Enum.Material.Water and math.abs(hit.Position.Y - center.Y) < 25 then
						local cand = hit.Position + Vector3.new(0, 3, 0)
						local sc = score(cand)
						if sc < bestScore then best, bestScore = cand, sc end
					end
				end
			end
			return best
		end)
		return ok and typeof(res) == "Vector3" and res or nil
	end
	end
	local function pickMob(hrp, names)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return end
		local best, bd
		for _, mb in ipairs(en:GetChildren()) do
			if validMob(mb) and nameMatches(mb.Name, names) and not (badMob[mb] and badMob[mb] > os.clock()) then
				local d = (mb.HumanoidRootPart.Position - hrp.Position).Magnitude
				if not bd or d < bd then best, bd = mb, d end
			end
		end
		return best
	end
	-- Chưa có quái trong tầm tải map: tìm điểm hồi sinh của quái đó để bay lại gần.
	-- LỖI ĐÃ SỬA ("Không thấy chỗ hồi sinh của ... ở sea này", đứng yên): trước đây chỉ tìm BasePart nằm trực tiếp trong EnemySpawns.
	-- Giờ: (1) tìm cả Model / thư mục con, khớp tên không phân biệt hoa thường; (2) không có thì lấy vị trí con quái đang sống trong Enemies;
	-- (3) vẫn không có thì bay tới toạ độ dự phòng của đảo (theo trí nhớ) để map tải quái ra.
	local findSpawn -- (khai báo 1 local; các hàm phụ nằm trong khối do ... end để không tốn thêm biến local cho hàm chính)
	do
	local FALLBACK_POS = {
		["reborn skeleton"] = Vector3.new(-9515, 142, 5535), ["living zombie"] = Vector3.new(-9515, 142, 5535),
		["demonic soul"] = Vector3.new(-9515, 142, 5535), ["posessed mummy"] = Vector3.new(-9515, 142, 5535), -- Haunted Castle
		["dragon crew warrior"] = Vector3.new(5661, 1013, -335), ["dragon crew archer"] = Vector3.new(5661, 1013, -335),
		["female islander"] = Vector3.new(5661, 1013, -335), ["giant islander"] = Vector3.new(5661, 1013, -335), -- Hydra Island
		["cookie crafter"] = Vector3.new(-1928, 60, -12842), ["cake guard"] = Vector3.new(-1928, 60, -12842),
		["baking staff"] = Vector3.new(-1928, 60, -12842), ["head baker"] = Vector3.new(-1928, 60, -12842), -- Cake Land
	}
	local FALLBACK_SP = {}
	local function fallbackSpawn(names)
		if not names then return end
		for _, n in ipairs(names) do
			local nk = tostring(n):lower()
			local npcP = RT.mobNearNpc and RT.mobNearNpc[nk]
			if npcP and not FALLBACK_POS[nk] then -- không thấy điểm hồi sinh: bay tới chỗ NPC vừa nhận nhiệm vụ (quái cùng đảo) để map tải quái ra
				local c = FALLBACK_SP["npc:" .. nk]
				if not c then c = { Name = n, fallback = true }; FALLBACK_SP["npc:" .. nk] = c end
				c.Position = npcP
				return c
			end
			local v = FALLBACK_POS[nk]
			if v then
				FALLBACK_SP[n] = FALLBACK_SP[n] or { Position = v, Name = n, fallback = true }
				return FALLBACK_SP[n]
			end
		end
	end
	local function spawnPart(o)
		if o:IsA("BasePart") then return o end
		if o:IsA("Model") then return o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true) end
	end
	findSpawn = function(hrp, names, useSkip)
		local wo = workspace:FindFirstChild("_WorldOrigin")
		local sp = wo and wo:FindFirstChild("EnemySpawns")
		local best, bd
		local function nameHas(nm)
			if not names then return true end
			nm = nm:lower()
			for _, n in ipairs(names) do if nm:find(tostring(n):lower(), 1, true) then return true end end
			return false
		end
		local function consider(list)
			for _, o in ipairs(list) do
				local part = spawnPart(o)
				if part and nameHas(o.Name) then
					local skipped = useSkip and RT.spawnSkip and RT.spawnSkip[part] and RT.spawnSkip[part] > os.clock()
					if not skipped then
						local d = (part.Position - hrp.Position).Magnitude
						if not bd or d < bd then best, bd = part, d end
					end
				end
			end
		end
		if sp then
			consider(sp:GetChildren())
			if not best then consider(sp:GetDescendants()) end
		end
		if not best and useSkip and RT.spawnSkip and next(RT.spawnSkip) then -- đã bỏ qua hết các điểm: xoá danh sách, thử lại từ đầu
			RT.spawnSkip = {}
			return findSpawn(hrp, names, false)
		end
		if best then return best end
		-- (2) quái đang sống ở bất kỳ đâu trong Enemies
		local en = workspace:FindFirstChild("Enemies")
		if en then
			for _, mb in ipairs(en:GetChildren()) do
				local r = mb:FindFirstChild("HumanoidRootPart")
				local h = mb:FindFirstChildOfClass("Humanoid")
				if r and h and h.Health > 0 and nameHas(mb.Name) then
					local d = (r.Position - hrp.Position).Magnitude
					if not bd or d < bd then best, bd = r, d end
				end
			end
			if best then return best end
		end
		-- (3) toạ độ dự phòng của đảo
		local fb = fallbackSpawn(names)
		if fb and not (useSkip and RT.spawnSkip and RT.spawnSkip[fb] and RT.spawnSkip[fb] > os.clock()) then return fb end
	end
	end

	-- ===== Nhiều bãi quái (Bones / Katakuri / Chim): gom các điểm hồi sinh gần nhau thành "bãi", đi lần lượt từng bãi =====
	do
		local campCache = {}
		local function buildCamps(names)
			local wo = workspace:FindFirstChild("_WorldOrigin")
			local sp = wo and wo:FindFirstChild("EnemySpawns")
			local pts = {}
			if sp then
				for _, o in ipairs(sp:GetDescendants()) do
					local part = (o:IsA("BasePart") and o) or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
					if part then
						local nm = o.Name:lower()
						for _, n in ipairs(names or {}) do
							if nm:find(tostring(n):lower(), 1, true) then pts[#pts + 1] = part.Position break end
						end
					end
				end
			end
			local camps = {}
			for _, pt in ipairs(pts) do
				local placed = false
				for _, c in ipairs(camps) do
					if (c.pos - pt).Magnitude < 150 then
						c.n = c.n + 1; c.sum = c.sum + pt; c.pos = c.sum / c.n; placed = true
						break
					end
				end
				if not placed then camps[#camps + 1] = { pos = pt, sum = pt, n = 1 } end
			end
			return camps
		end
		RT.campTarget = function(hrp, mode)
			local key = table.concat(mode.mobs or {}, ",")
			local c = campCache[key]
			if not c or os.clock() - c.at > 30 then
				c = { camps = buildCamps(mode.mobs), at = os.clock(), idx = c and c.idx }
				campCache[key] = c
			end
			if #c.camps < 2 then return nil end -- chỉ có 1 bãi: giữ cách farm cũ
			if not c.idx or c.idx > #c.camps then
				local bi, bd = 1, nil
				for i, cp in ipairs(c.camps) do
					local d = (cp.pos - hrp.Position).Magnitude
					if not bd or d < bd then bi, bd = i, d end
				end
				c.idx = bi
			end
			return c.camps[c.idx].pos
		end
		RT.campNext = function(mode)
			local c = campCache[table.concat(mode.mobs or {}, ",")]
			if c and #c.camps > 0 then c.idx = (c.idx or 0) % #c.camps + 1 end
		end
	end

	local function pressKey(name, hold)
		local ok, kc = pcall(function() return Enum.KeyCode[name] end)
		if not ok or not kc then return end
		pcall(function()
			VIM:SendKeyEvent(true, kc, false, game)
			task.wait(math.max(0.05, tonumber(hold) or 0.05))
			VIM:SendKeyEvent(false, kc, false, game)
		end)
	end
	-- Thời gian giữ phím kỹ năng (giây): chỉ khi bật "Holding Skill" và không bật "Use skill fast dont hold"
	local function skillHold(name)
		local sk, sf = cfg.Skills or {}, cfg["Setting Farm"] or {}
		if sk["Holding Skill"] and not sf["Use skill fast dont hold"] then return tonumber(sk["Hold " .. name]) or 0 end
		return 0
	end
	local SKILL_KEY = { Melee = "Select Skills Melee", ["Blox Fruit"] = "Select Skills Blox Fruit", Sword = "Select Skills Sword", Gun = "Select Skills Gun" }
	local function selectedSkills()
		local sf = cfg["Setting Farm"] or {}
		local set = (cfg.Skills or {})[SKILL_KEY[RT.weaponOverride or RT.rotWeapon or sf["Select Weapon"]] or ""] or {}
		local out = {}
		for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do
			if set[k] then out[#out + 1] = k end
		end
		return out
	end

	-- ===== Nhận nhiệm vụ khi farm =====
	local lastQuest = 0
	local acceptedKey = nil -- nhiệm vụ do script đã nhận (nhớ theo mã, KHÔNG so tên hiển thị vì game có thể đang để tiếng Việt)
	local npcPos = {} -- [tên nhiệm vụ] = vị trí NPC đã nhận được
	local abandonedAt = {}
	local function questTitle()
		local ok, t = pcall(function()
			return playerGui.Main.Quest.Container.QuestTitle.Title.Text
		end)
		return ok and t or nil
	end
	-- Sau Home Teleport (reset nhân vật) HumanoidRootPart cũ bị huỷ: lấy lại cái mới để việc nhận nhiệm vụ không dừng giữa chừng
	local function freshRoot(h)
		if h and h.Parent then return h end
		local ch = aliveCharacter()
		return ch and ch:FindFirstChild("HumanoidRootPart") or h
	end
	local function flyToPos(hrp, pos, timeout)
		local RTq = ENV.HalloweenRT
		if (pos - hrp.Position).Magnitude > 900 and RTq.portalTravel then
			pcall(RTq.portalTravel, pos)
			hrp = freshRoot(hrp)
		end
		if (cfg.Farm or {})["Farm Level Quest Fly"] == false then -- tắt bay: dịch thẳng tới NPC
			if hrp.Parent then hrp.CFrame = CFrame.new(pos); hrp.AssemblyLinearVelocity = Vector3.zero end
			return true
		end
				if not hrp or not hrp.Parent then return false end
		local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
		-- NPC xa (vài nghìn stud): thời gian bay phải đủ theo quãng đường, không cắt cứng 25 giây như trước (nguyên nhân hay hỏng nhận nhiệm vụ)
		timeout = math.clamp(math.max(timeout or 25, (pos - hrp.Position).Magnitude / speed + 12), 25, 240)
		local t0 = os.clock()
		local far = (pos - hrp.Position).Magnitude > 800 -- BẢN 32: chỉ tính là bay qua đảo khi quãng đường > 800 stud
		while hrp.Parent and os.clock() - t0 < timeout and (ENV.HalloweenRT.stopStamp or 0) < t0 do
			if far then ENV.HalloweenRT.islandFlyAt = os.clock() end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 4 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end
	-- NPC nhận nhiệm vụ: ưu tiên NPC trong workspace.NPCs (đã tải thật), tên khớp tên nhiệm vụ, rồi tới NPC gần chỗ quái nhất.
	-- Chỉ trả tối đa 2 NPC, bỏ NPC trùng vị trí và NPC đã thử hỏng gần đây để KHÔNG bay qua lại giữa nhiều NPC.
	local badNpc = {} -- [tên nhiệm vụ .. "|" .. vị trí làm tròn] = thời điểm được thử lại
	local function npcKey(q, pos)
		return q[2] .. q[3] .. "|" .. math.floor(pos.X / 10) .. "," .. math.floor(pos.Z / 10)
	end
	local function findNpcCandidates(hrp, q)
		local out = {}
		local ref = hrp.Position
		local sp = findSpawn(hrp, { q[4] })
		if sp then ref = sp.Position end
		local ISLAND_R = 1500 -- chỉ nhận nhiệm vụ ở NPC CÙNG ĐẢO với quái (trong bán kính này quanh điểm hồi sinh quái), không bay sang đảo khác
		local pref = q[2]:gsub("%d+$", ""):gsub("Quest$", ""):lower()
		local qnum = q[2]:match("(%d+)$") -- BẢN 20: NPC đúng số (CakeQuest2 -> "Cake Quest Giver 2", TikiQuest3 -> "... 3")
		local NOT_QUEST = { "submarine", "boat", "ship", "dealer", "shop", "merchant", "trader", "blacksmith", "enhanc", "barista", "luxury", "fruit", "gun", "sword", "haki", "sailor", "captain", "angler", "craft", "wenlocktoad", "bartender", "banker", "trainer", "teacher", "master" }
		local seen = {}
		for fi, folder in ipairs({ workspace:FindFirstChild("NPCs"), ReplicatedStorage:FindFirstChild("NPCs") }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					local ok, pos = pcall(function() return n:GetPivot().Position end)
					local lowName = n.Name:lower()
						local skipNpc = false
						for _, w in ipairs(NOT_QUEST) do if lowName:find(w, 1, true) then skipNpc = true break end end -- BẢN 18: bỏ NPC không phải NPC nhiệm vụ (tàu ngầm, cửa hàng...)
						if ok and pos and not skipNpc and not (badNpc[npcKey(q, pos)] and os.clock() < badNpc[npcKey(q, pos)]) then
						local k = math.floor(pos.X / 6) .. "," .. math.floor(pos.Y / 6) .. "," .. math.floor(pos.Z / 6)
						if not seen[k] then
							seen[k] = true
							local d = (pos - ref).Magnitude
							if d <= ISLAND_R then -- khác đảo thì bỏ
								if fi == 2 then d = d + 500 end -- NPC trong ReplicatedStorage (chưa tải) xếp sau
								if pref ~= "" and n.Name:lower():find(pref, 1, true) then d = d - 1e6 end
								if lowName:find("quest", 1, true) then d = d - 5e5 end
								if qnum and pref ~= "" and lowName:find(pref, 1, true) and (lowName:gsub("[^%w]", "")):match(qnum .. "$") then d = d - 3e6 end -- BẢN 20: trùng cả tên đảo và số thứ tự -> chọn NPC này trước
								out[#out + 1] = { pos = pos, d = d }
							end
						end
					end
				end
			end
		end
		table.sort(out, function(x, y) return x.d < y.d end)
		while #out > 4 do table.remove(out) end -- tối đa 2 NPC: NPC tốt nhất trước, hỏng mới thử NPC thứ hai
		return out
	end
	-- Tìm ĐÚNG NPC nhiệm vụ của Bones / Katakuri / Tyrant theo tên (Lâu Đài Bóng Tối / Bánh Kem / Tiki + số thứ tự). Không tìm NPC khác.
	local SPECIAL_KW = { HauntedQuest = { "haunted", "bóng tối", "bong toi" }, CakeQuest = { "cake", "bánh kem", "banh kem" }, TikiQuest = { "tiki" } }
	local function findSpecialNpc(q)
		local grp = q[2]
		local pf, num = grp:gsub("%d+$", ""), grp:match("(%d+)$")
		local kws = SPECIAL_KW[pf]
		if not kws or not num then return nil end
		local function hasKw(t)
			t = tostring(t or ""):lower()
			for _, kw in ipairs(kws) do if t:find(kw, 1, true) then return true end end
			return false
		end
		local function trailNum(t) return tostring(t or ""):match("(%d+)%s*$") end
		local function isQuestWord(t)
			t = tostring(t or ""):lower()
			return t:find("quest", 1, true) or t:find("giver", 1, true) or t:find("nhiệm vụ", 1, true) or t:find("nhiem vu", 1, true)
		end
		for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), ReplicatedStorage:FindFirstChild("NPCs") }) do
			if folder then
				-- 1) tên model / tên hiển thị: có tên đảo + chữ quest/giver + đúng số
				for pass = 1, 3 do
					for _, n in ipairs(folder:GetChildren()) do
						local texts = { n.Name }
						local hum = n:FindFirstChildOfClass("Humanoid")
						if hum and hum.DisplayName ~= "" then texts[#texts + 1] = hum.DisplayName end
						if pass == 3 then
							pcall(function()
								for _, d in ipairs(n:GetDescendants()) do
									if d:IsA("TextLabel") and d.Text ~= "" then texts[#texts + 1] = d.Text end
								end
							end)
						end
						for _, t in ipairs(texts) do
							if hasKw(t) and trailNum(t) == num and (pass >= 2 or isQuestWord(t)) then
								local ok, pos = pcall(function() return n:GetPivot().Position end)
								if ok and pos then return { pos = pos, model = n } end
							end
						end
					end
				end
			end
		end
		return nil
	end
	local questFailUntil = {}
	-- Đã đứng sát NPC: bấm nút "Tương tác" (ProximityPrompt) của NPC gần nhất nếu executor hỗ trợ
	local function pokeNpc(pos)
		if type(fireproximityprompt) ~= "function" then return end
		local folder = workspace:FindFirstChild("NPCs")
		if not folder then return end
		for _, d in ipairs(folder:GetDescendants()) do
			if d:IsA("ProximityPrompt") then
				local par = d.Parent
				local pp = par and (par:IsA("BasePart") and par.Position or (par:IsA("Model") and par:GetPivot().Position))
				if pp and (pp - pos).Magnitude <= 15 then pcall(fireproximityprompt, d) return end
			end
		end
	end
	RT.pokeNpcPlus = function(pos, onlyModel)
		-- BẢN 31: tìm nút "Tương tác" (ProximityPrompt) quanh NPC bằng vùng không gian (không chỉ thư mục NPCs); không có fireproximityprompt thì giữ nút bằng InputHoldBegin/End
		local found, seen = {}, {}
		local function add(d)
			if d:IsA("ProximityPrompt") and not seen[d] then
				seen[d] = true
				local par = d.Parent
				local pp = par and (par:IsA("BasePart") and par.Position or (par:IsA("Model") and par:GetPivot().Position) or (par:IsA("Attachment") and par.WorldPosition))
				if pp and (pp - pos).Magnitude <= 25 then found[#found + 1] = { d, (pp - pos).Magnitude } end
			end
		end
		if onlyModel and onlyModel.Parent then
			-- đã biết đúng NPC: chỉ bấm nút "Tương tác" của chính NPC này, không đụng NPC / cửa hàng khác ở gần
			pcall(function() for _, d in ipairs(onlyModel:GetDescendants()) do add(d) end end)
		else
			pcall(function()
				for _, part in ipairs(workspace:GetPartBoundsInRadius(pos, 25)) do
					for _, d in ipairs(part:GetChildren()) do add(d) end
					local m = part:FindFirstAncestorOfClass("Model")
					if m then for _, d in ipairs(m:GetDescendants()) do add(d) end end
				end
			end)
			local folder = workspace:FindFirstChild("NPCs")
			if folder then for _, d in ipairs(folder:GetDescendants()) do add(d) end end
		end
		table.sort(found, function(x, y) return x[2] < y[2] end)
		for i = 1, math.min(#found, 2) do
			local d = found[i][1]
			pcall(function() d.MaxActivationDistance = math.max(d.MaxActivationDistance, 30); d.RequiresLineOfSight = false; d.HoldDuration = 0 end)
			if type(fireproximityprompt) == "function" then
				pcall(fireproximityprompt, d)
			else
				pcall(function() d:InputHoldBegin(); task.wait(0.15); d:InputHoldEnd() end)
			end
		end
		if #found > 0 then task.wait(0.15) end
	end
	local function handleQuest(mode, hrp)
		if mode.questKind ~= "special" and mode.questKind ~= "level" then return end -- chỉ nhận nhiệm vụ khi Farm Level hoặc Farm Bones / Katakuri / Tyrant (chim); boss, mastery, nguyên liệu... không nhận
		if mode.boss then return end -- BẢN 30: đang đánh boss thì KHÔNG nhận / đổi nhiệm vụ
		-- đang làm nhiệm vụ: chỉ farm, không lại gần NPC. Nhiệm vụ xong (hết nhiệm vụ) thì sau tối đa 6 giây dọn quái đã gom là bay lại NPC nhận nhiệm vụ mới
		if questActive() then RT.noQuestSince = nil elseif not RT.noQuestSince then RT.noQuestSince = os.clock() end
		if RT.gatheredAlive and RT.gatheredAlive(hrp) and not (RT.noQuestSince and os.clock() - RT.noQuestSince > 6) then return end -- BẢN 31: còn quái đã gom -> đánh hết rồi mới bay đi nhận nhiệm vụ
		local q = mode.quest
		local bossQuest = false
		if not q and mode.boss then q = ENV.HalloweenBossQuestFor(mode.mobs and mode.mobs[1]) or questFor(playerLevel()); bossQuest = true end -- đang farm boss: nhận nhiệm vụ theo level nếu bật "Auto Accept Boss Quest"
		if not q then return end
		if playerLevel() < (q[1] or 0) then return end -- chưa đủ cấp thì KHÔNG nhận nhiệm vụ (chỉ đánh quái)
		-- BẢN 19: nhận nhiệm vụ nằm trong "Bắt đầu farm": chưa bấm bắt đầu farm (hoặc đã tắt) thì KHÔNG nhận nhiệm vụ, tránh nhận xong đứng yên không đánh
		do
			local fm = cfg.Farm or {}
			if not (fm["Start Farm"] or fm["Start Farm Material"] or fm["Start Farm Mastery"] or fm["Auto Farm Level"] or fm["Auto Farm 600 Mastery Melee"] or fm["Auto Farm 600 Mastery Sword"]) then return end
		end
		if bossQuest then
			if not (cfg.Quest or {})["Auto Accept Boss Quest"] then return end
		elseif mode.questKind == "special" then
			if (cfg.Farm or {})["Auto Quest"] == false then return end
		elseif not (cfg.Farm or {})["Auto Accept Quest Level"] then
			return
		end
		if questActive() then -- đang có nhiệm vụ: chỉ farm quái, không đổi / bỏ / bay lại NPC; xong nhiệm vụ mới nhận cái khác
			RT.questSeen = os.clock()
			return
		end
		if mode.boss and questActive() then return end -- farm boss: đã có nhiệm vụ thì giữ nguyên, không bỏ / đổi giữa trận
		if questActive() then RT.questSeen = os.clock() end
		-- bảng nhiệm vụ chớp tắt thoáng qua (hồi sinh / chuyển cảnh) không được coi là "mất nhiệm vụ" rồi bay lại NPC
		if not questActive() and os.clock() - (RT.questSeen or -1e9) < 2.5 then return end
		if os.clock() - lastQuest < 3 then return end
		if RT.questLock and questActive() then RT.questSeen = os.clock() return end -- BẢN 30: nhiệm vụ cũ chưa xong -> không nhận / không bỏ
		local r = commF()
		if not r then return end
		local key = q[2] .. q[3]
		if not questActive() then acceptedKey = nil end
		-- BẢN 18: đã nhận nhiệm vụ nhóm này rồi thì KHÔNG bay về NPC nữa (trừ khi bật "Xong nhiệm vụ bay về NPC nhận lại"): cứ ở lại đánh quái
		if false and not questActive() then -- BẢN 20: luôn bay về NPC nhận lại nhiệm vụ khi đang farm
			for k in pairs(RT.questOnce or {}) do
				if k:sub(1, #q[2]) == q[2] then return end
			end
		end
		if questActive() then
			local t = questTitle()
			-- Lỗi cũ: so tên nhiệm vụ tiếng Anh với chữ hiển thị tiếng Việt -> luôn "khác" -> bỏ nhiệm vụ rồi bay lại NPC lặp mãi.
			-- Giờ: nhiệm vụ đã nhận bằng script và trùng mã -> giữ nguyên. Chỉ so tên khi chữ hiển thị là tiếng Anh thuần (ASCII).
			local sameQuest
			if acceptedKey then
				sameQuest = (acceptedKey == key)
			elseif not t or t == "" or t:find("[\128-\255]") then
				sameQuest = true -- không đọc được tên (tiếng Việt): coi như đúng, không bỏ nhiệm vụ
			else
				sameQuest = t:lower():find(q[4]:lower(), 1, true) ~= nil
			end
			-- đang làm dở nhiệm vụ đã nhận và quái của nó còn: GIỮ NGUYÊN, đánh tiếp ngay, không bay lại NPC để đổi nhiệm vụ
			local oldMob, oldAlive = RT.acceptedMob, false
			if oldMob then
				local enQ = workspace:FindFirstChild("Enemies")
				if enQ then
					for _, mbQ in ipairs(enQ:GetChildren()) do
						local hQ = mbQ:FindFirstChildOfClass("Humanoid")
						if hQ and hQ.Health > 0 and bossNameIs(mbQ.Name, oldMob) then oldAlive = true break end
					end
				end
			end
			if not sameQuest and oldAlive then
				mode.prefer = oldMob
				if mode.questKind == "level" then mode.mobs = { oldMob } end
				return
			end
			if not sameQuest and os.clock() - (abandonedAt[key] or -999) > 60 then
				abandonedAt[key] = os.clock()
				if not RT.questLock then pcall(function() r:InvokeServer("AbandonQuest") end) end
				task.wait(0.5)
			else
				return
			end
		end
		if os.clock() < (questFailUntil[key] or 0) then return end -- vừa thất bại: farm tiếp, không bay đi bay lại
		lastQuest = os.clock()
		-- Nhận nhiệm vụ: LUÔN bay sát NPC trước (cách <= 5 stud), đứng yên rồi mới bấm nhận. Mỗi NPC chỉ ghé 1 lần / vòng.
		local function accept(pos, qo, npcModel)
			local q = qo or q -- BẢN 32: nhận được cả nhiệm vụ thay thế cùng nhóm
			if playerLevel() < (q[1] or 0) then return false end -- chưa đủ cấp: không nhận
			local key = qo and (qo[2] .. qo[3]) or key
			local special = mode.questKind == "special" -- BẢN 32: chỉ Farm Bones / Katakuri / Tyrant (chim) dùng cách nhận mới
			hrp = freshRoot(hrp)
			if not hrp or not hrp.Parent then return false end
			if not pos then return false end -- không có vị trí NPC thì không nhận (không nhận nhiệm vụ từ xa)
			if pos then
				local stand = pos + Vector3.new(0, 2, 0)
				for _ = 1, 2 do -- bay tới, nếu chưa đủ sát thì bay thêm 1 lần nữa
					if (stand - hrp.Position).Magnitude <= 5 then break end
					if not flyToPos(hrp, stand, 25) then return false end
					hrp = freshRoot(hrp)
					if not hrp or not hrp.Parent then return false end
				end
				if (stand - hrp.Position).Magnitude > 12 then return false end -- vẫn chưa tới nơi: không bấm nhận
				hrp.AssemblyLinearVelocity = Vector3.zero
				task.wait(0.2) -- đứng yên cho server nhận vị trí
			end
			if special and (not npcModel or not npcModel.Parent or not npcModel:IsDescendantOf(workspace)) then
				local n2 = findSpecialNpc(q) -- tới nơi NPC đã tải: lấy lại đúng NPC trong workspace để bấm đúng nút Tương tác
				if n2 then npcModel = n2.model end
			end
			for attempt = 1, 3 do
				hrp = freshRoot(hrp)
				if pos and hrp and hrp.Parent and (pos - hrp.Position).Magnitude > 12 then
					hrp.CFrame = CFrame.new(pos + Vector3.new(0, 2, 0)) -- bị đẩy ra xa thì kéo lại sát NPC
					hrp.AssemblyLinearVelocity = Vector3.zero
					task.wait(0.3)
				end
				if pos then if special then RT.pokeNpcPlus(pos, npcModel) else pokeNpc(pos) end end
				if RT.questLock and (not special or questActive()) then return false end -- BẢN 31: chỉ chặn khi nhiệm vụ cũ còn thật (khoá cũ không làm kẹt NPC khác)
				if attempt > 1 and questActive() then break end
				local okQ, resQ = pcall(function() return r:InvokeServer("StartQuest", q[2], q[3]) end)
				do -- bảng nhiệm vụ hiện trễ: chờ tối đa ~2.5s, có là đánh luôn
					local tW = os.clock()
					repeat task.wait(0.1); qCache.t = -1 until questActive() or os.clock() - tW > 0.6 -- không chờ bảng nhiệm vụ: gọi nhận xong là farm luôn
				end
				if questActive() or okQ then RT.questAcceptedAt = os.clock(); RT.questLock = { key = key, at = os.clock() }; qCache.t = -1; if special then RT.specialAccepted = q end; acceptedKey = key; RT.questOnce = RT.questOnce or {}; RT.questOnce[key] = true; RT.acceptedMob = q[4]; RT.acceptedQuest = q; RT.accNoMobAt = nil; RT.mobNearNpc = RT.mobNearNpc or {}; if pos then RT.mobNearNpc[tostring(q[4]):lower()] = pos end; return true end
			end
			return false
		end
		-- (đã bỏ bước nhận từ xa: chỉ nhận nhiệm vụ khi đã đứng sát NPC)
		if mode.questKind ~= "special" then
			-- 1) NPC đã từng nhận được nhiệm vụ này (nhớ vị trí) -> bay thẳng tới đó
			local known = npcPos[q[2]]
			if known then
				if accept(known) then return end
				questFailUntil[key] = os.clock() + 20 -- BẢN 24: không bay sang NPC khác, farm quái luôn rồi thử lại sau
			else
				for _, c in ipairs(findNpcCandidates(hrp, q)) do
					hrp = freshRoot(hrp)
					if not hrp or not hrp.Parent then return end
					if accept(c.pos) then npcPos[q[2]] = c.pos; return end
					badNpc[npcKey(q, c.pos)] = os.clock() + 30
					break -- BẢN 24: chỉ thử NPC tốt nhất 1 lần
				end
			end
			questFailUntil[key] = os.clock() + 20
			return
		end
		-- Bones / Katakuri / Tyrant: CHỈ đi tới đúng NPC của nhiệm vụ này (Lâu Đài Bóng Tối 2 / Bánh Kem 2 / Tiki 3), không dò NPC nào khác.
		-- Không tìm thấy NPC thì thôi (farm quái tiếp, thử lại sau); không đổi sang NPC nhiệm vụ khác.
		local npc = findSpecialNpc(q)
		local known = npc and npc.pos or npcPos[q[2]]
		if not known then
			questFailUntil[key] = os.clock() + 15
			return
		end
		if accept(known, nil, npc and npc.model) then npcPos[q[2]] = known; return end
		do -- bảng nhiệm vụ có thể hiện trễ: chờ thêm, đã có nhiệm vụ rồi thì GIỮ NGUYÊN, không nhận nhiệm vụ khác
			local tW = os.clock()
			repeat task.wait(0.2); qCache.t = -1 until questActive() or os.clock() - tW > 3
			if questActive() then
				RT.questAcceptedAt = os.clock(); RT.questLock = RT.questLock or { key = key, at = os.clock() }
				acceptedKey = key; RT.acceptedMob = q[4]; RT.specialAccepted = q; RT.acceptedQuest = q; RT.accNoMobAt = nil
				return
			end
		end
		-- thật sự chưa nhận được: thử nhiệm vụ còn lại của chính NPC (nếu đủ cấp)
		for _, e in ipairs(questTable() or {}) do
			if e[2] == q[2] and e[3] ~= q[3] and playerLevel() >= e[1] then
				if accept(known, e, npc and npc.model) then npcPos[q[2]] = known; return end
				break
			end
		end
		questFailUntil[key] = os.clock() + 20
	end

	-- BẢN 19: bật "Bắt đầu farm" = bắt đầu chu trình nhiệm vụ mới: quên nhiệm vụ đã nhận lần trước để nhận lại ngay (nếu chưa có nhiệm vụ đang làm)
	Hooks["Start Farm"] = function()
		if (cfg.Farm or {})["Start Farm"] == true then
			RT.questOnce, RT.questSeen, RT.acceptedMob, RT.questLock = {}, nil, nil, nil
			acceptedKey, lastQuest = nil, 0
			for k in pairs(questFailUntil) do questFailUntil[k] = nil end
		end
	end

	-- ===== Máu: xuống dưới mức % đã đặt thì bay lên cao tránh đòn, hồi đủ máu mới đánh tiếp =====
	local healing, healPos, healSince, healCool = false, nil, 0, 0
	local HEAL_MAX = 15 -- giây: hồi máu quá lâu thì thôi, quay lại farm (tránh đứng im trên cao mãi)
	local function healthPct()
		local ch = aliveCharacter()
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hum or hum.MaxHealth <= 0 then return 100 end
		return hum.Health / hum.MaxHealth * 100
	end
	-- Trả về true nếu đang né / hồi máu (bên gọi phải dừng đánh)
	local function healStep(hrp, lowPct)
		local pct = healthPct()
		if not healing then
			if pct >= lowPct or (os.clock() < healCool and pct > 15) then return false end
			healing, healSince = true, os.clock()
			healPos = hrp.Position + Vector3.new(0, tonumber((cfg.Movement or {})["Protect Height"]) or 200, 0)
		elseif pct >= math.min(math.max(lowPct + 30, 85), 99) then
			healing, healPos = false, nil
			return false
		elseif os.clock() - healSince > HEAL_MAX then
			healing, healPos = false, nil
			healCool = os.clock() + 20 -- 20 giây sau mới hồi máu lại (trừ khi máu còn dưới 15%)
			return false
		end
		hrp.CFrame = CFrame.new(healPos)
		hrp.AssemblyLinearVelocity = Vector3.zero
		return true
	end

	local current -- quái đang đánh
	local attackAllowed = true

	-- Đang giao chiến? (bám quái đang farm, hoặc đang đuổi người chơi ở tab PvP)
	local function engaged()
		if attackAllowed and current and validMob(current) then return true end
		return RT.pvpEngaged == true
	end

	-- Tốc độ đánh: "Attack Speed" chọn nhanh theo mức; Custom thì lấy theo ô "Fast Attack Delay"
	local ATTACK_PRESET = { Slow = 0.15, Normal = 0.08, Fast = 0.03, Max = 0, Turbo = 0 } -- 0 = đánh mỗi khung hình
	local function attackDelay(sf)
		local p = ATTACK_PRESET[sf["Attack Speed"]]
		if p then return p end
		return sf["Fast Attack"] and math.clamp(tonumber(sf["Fast Attack Delay"]) or 0.03, 0, 0.3) or 0.08
	end

	-- Đánh thường (M1): bấm liên tục. Phải đang cầm vũ khí và đang giao chiến. Không dùng kỹ năng.
	-- Fast Attack: nhịp đánh = Fast Attack Delay (mặc định 0.03s). Double Attack: mỗi nhịp đánh 2 lần.
	task.spawn(function()
		-- Quét quái gần (tối đa 10 lần/giây) để M1 liên tục chỉ đánh khi có quái trong tầm, không vung vào không khí
		local nearUntil, lastScan = 0, 0
		local function enemyNear(range)
			local now = os.clock()
			if now - lastScan < 0.1 then return now < nearUntil end
			lastScan = now
			local ch0 = aliveCharacter()
			local root0 = ch0 and ch0:FindFirstChild("HumanoidRootPart")
			local en0 = workspace:FindFirstChild("Enemies")
			if root0 and en0 then
				for _, mb in ipairs(en0:GetChildren()) do
					local h0 = mb:FindFirstChildOfClass("Humanoid")
					local r0 = mb:FindFirstChild("HumanoidRootPart")
					if h0 and r0 and h0.Health > 0 and (r0.Position - root0.Position).Magnitude <= range then
						nearUntil = now + 0.3
						return true
					end
				end
			end
			nearUntil = 0
			return false
		end
		local function swingOnce(tool, sf)
			if sf["M1 Click"] then
				pcall(function()
					local cam = workspace.CurrentCamera
					local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
					VIM:SendMouseButtonEvent(vs.X / 2, vs.Y / 2, 0, true, game, 0)
					VIM:SendMouseButtonEvent(vs.X / 2, vs.Y / 2, 0, false, game, 0)
				end)
			elseif sf["M1 No Click"] ~= false and RT.m1Hit then
				RT.m1Hit(tool, 80)
			else
				pcall(function() tool:Activate() end)
			end
		end
		while gui.Parent do
			local sf = cfg["Setting Farm"] or {}
			local ch = aliveCharacter()
			local tool = ch and ch:FindFirstChildOfClass("Tool")
			local held = tool and (tool.ToolTip == "Melee" or tool.ToolTip == "Sword" or tool.ToolTip == "Gun" or tool.ToolTip == "Blox Fruit")
			if sf["Auto Click"] ~= false and sf["M1 Continuous"] ~= false then
				-- M1 đánh liên tục: mỗi khung hình 1 nhịp (Double Attack / Turbo / Max = 2 nhịp), chỉ khi cầm vũ khí và có quái trong tầm / đang bám quái
				if held and not (tool.ToolTip == "Blox Fruit" and sf["Attack M1 Fruits"] == false) and (engaged() or enemyNear(80)) then
					local m = sf["Attack Speed"]
					local n = (m == "Turbo" or m == "Max" or sf["Double Attack"]) and 2 or 1
					for _ = 1, n do swingOnce(tool, sf) end
					RunService.Heartbeat:Wait()
				else
					task.wait(0.05)
				end
			elseif sf["Auto Click"] ~= false and held and not (tool.ToolTip == "Blox Fruit" and sf["Attack M1 Fruits"] == false) and (engaged() or enemyNear(80)) then -- BẢN 39: chỉ đánh khi đang giao chiến / có quái trong tầm (trước đây vung liên tục cả khi không có quái)
				-- Số lần Activate mỗi nhịp: Turbo 5, Max 3, Double Attack 2, còn lại 1
				local mode_ = sf["Attack Speed"]
				local hits = mode_ == "Turbo" and 5 or (mode_ == "Max" and 3) or (sf["Double Attack"] and 2 or 1)
				for _ = 1, hits do
					if sf["M1 Click"] then
						pcall(function()
							local cam = workspace.CurrentCamera
							local vs = cam and cam.ViewportSize or Vector2.new(800, 600)
							VIM:SendMouseButtonEvent(vs.X / 2, vs.Y / 2, 0, true, game, 0)
							VIM:SendMouseButtonEvent(vs.X / 2, vs.Y / 2, 0, false, game, 0)
						end)
					elseif sf["M1 No Click"] ~= false and RT.m1Hit then
						RT.m1Hit(tool, 80)
					else
						pcall(function() tool:Activate() end)
					end
				end
				local dly = attackDelay(sf)
				if dly <= 0.02 then RunService.Heartbeat:Wait() else task.wait(dly) end
			else
				task.wait(0.15)
			end
		end
	end)

	-- Kỹ năng: CHỈ dùng khi bật "Use Skills + M1" (mặc định tắt = chỉ đánh thường), hoặc "Use Skill when Kill Player" ở PvP
	task.spawn(function()
		local i = 0
		while gui.Parent do
			local sf = cfg["Setting Farm"] or {}
			local farmSkill = sf["Use Skills + M1"] and attackAllowed and current and validMob(current)
			local pvpSkill = RT.pvpEngaged and (cfg.PvP or {})["Use Skill when Kill Player"]
			if farmSkill or pvpSkill then
				local keys = selectedSkills()
				if #keys > 0 then
					i = i % #keys + 1
					pressKey(keys[i], skillHold(keys[i]))
				end
				local sd = tonumber(sf["Skill Delay"]) or 0
				task.wait(sd > 0 and math.clamp(sd, 0.05, 3) or ((sf["Attack Speed"] == "Max" or sf["Attack Speed"] == "Turbo") and 0.08 or (sf["Fast Attack"] and 0.15 or 0.35)))
			else
				task.wait(0.2)
			end
		end
	end)

	-- ===== Né đòn quái / boss =====
	-- Phát hiện: (1) mất máu đột ngột, (2) quái / boss trong tầm đang phát hoạt ảnh ra đòn.
	-- Khi né: lệch khỏi điểm đánh ~0.6 giây rồi tự quay lại. Quái thường và boss đều trong workspace.Enemies nên cùng được xử lý.
	local dodgeUntil, dodgeOff, lastDodge = 0, Vector3.zero, 0
	local function dodgeVec()
		if os.clock() < dodgeUntil then return dodgeOff end
		return Vector3.zero
	end
	local ATTACK_PRIO = { Action = true, Action2 = true, Action3 = true, Action4 = true }
	local function mobAttacking(mb)
		local h = mb:FindFirstChildOfClass("Humanoid")
		local an = (h and h:FindFirstChildOfClass("Animator")) or mb:FindFirstChildWhichIsA("Animator", true)
		if not an then return false end
		for _, t in ipairs(an:GetPlayingAnimationTracks()) do
			if not t.Looped and ATTACK_PRIO[t.Priority.Name] and t.TimePosition < 0.45 then return true end
		end
		return false
	end
	task.spawn(function()
		local lastHp
		while gui.Parent do
			local sf = cfg["Setting Farm"] or {}
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if sf["Auto Dodge Skill Mobs"] and hrp and hum and (RT.farmNeed or RT.pvpNeed) and not healing then
				local cd = sf["Dodge No CD"] and 0.25 or math.clamp(tonumber(sf["Dodge Cooldown"]) or 1.2, 0.25, 10)
				local threat = false
				local hp = hum.Health
				if lastHp and lastHp - hp > hum.MaxHealth * 0.04 then threat = true end
				lastHp = hp
				if not threat then
					local en = workspace:FindFirstChild("Enemies")
					local range = math.clamp(tonumber(sf["Dodge Range"]) or 60, 10, 300)
					if en then
						for _, mb in ipairs(en:GetChildren()) do
							local r = mb:FindFirstChild("HumanoidRootPart")
							local h = mb:FindFirstChildOfClass("Humanoid")
							if r and h and h.Health > 0 and (r.Position - hrp.Position).Magnitude <= range and mobAttacking(mb) then
								threat = true
								break
							end
						end
					end
				end
				if threat and os.clock() - lastDodge >= cd then
					lastDodge = os.clock()
					local ang, d = math.random() * math.pi * 2, math.clamp(tonumber(sf["Dodge Distance"]) or 25, 8, 80)
					dodgeOff = Vector3.new(math.cos(ang) * d, d * 0.6, math.sin(ang) * d)
					dodgeUntil = os.clock() + 0.6
				end
			else
				lastHp = nil
			end
			task.wait(0.1)
		end
	end)

	-- CFrame đứng thẳng: giữ hướng nhìn ngang về phía lookPos, không chúi đầu xuống dù đang bay trên cao
	local function uprightCF(hrp, pos, lookPos)
		local flat = Vector3.new(lookPos.X, pos.Y, lookPos.Z)
		if (flat - pos).Magnitude > 0.5 then return CFrame.lookAt(pos, flat) end
		local lv = hrp.CFrame.LookVector
		return CFrame.new(pos) * CFrame.Angles(0, math.atan2(-lv.X, -lv.Z), 0)
	end

	-- Bay tới (có giới hạn tốc độ) rồi đứng trên đầu điểm point, nhìn về phía look
	local function hoverStep(hrp, point, look, up, speed)
		local dt = RunService.Heartbeat:Wait()
		local sfo = cfg["Setting Farm"] or {}
		local goal = point + Vector3.new(0, up, 0) + dodgeVec() -- cố định: đứng ngay trên đầu quái (không lệch X / Z)
		local delta = goal - hrp.Position
		local dist = delta.Magnitude
		local pos = dist <= 2 and goal or (hrp.Position + delta.Unit * math.min(dist, speed * math.min(dt, 0.1)))
		hrp.CFrame = uprightCF(hrp, pos, look or point)
		hrp.AssemblyLinearVelocity = Vector3.zero
	end
	local farmSpot, farmKey, noMobSince = nil, nil, nil -- điểm đứng đánh cố định
	local lastNoMobNotify = 0

	-- Vòng chính: nhận nhiệm vụ → tìm quái (hoặc bay tới chỗ quái hồi sinh) → gom quái → bay sát và bám quái
	local FS = { posKey = nil, lastHakiMob = nil, mob = nil, hp = nil, since = 0 }
	-- BẢN 19: quái ảo = chỉ có nhãn tên, không có bộ phận nào nhìn thấy được (hoặc thân nằm xa nhãn). Trả true nếu là quái ảo.
	function FS.isGhost(mb)
		local r = mb and mb:FindFirstChild("HumanoidRootPart")
		if not r then return true end
		local pa = RT.pulledAt and RT.pulledAt[mb]
		if pa and os.clock() - pa < 1.5 then return false end -- vừa kéo: chờ thân đuổi kịp
		local seen, n = false, 0
		for _, d in ipairs(mb:GetDescendants()) do
			if d:IsA("BasePart") and d ~= r then
				n = n + 1
				if d.Transparency < 0.9 and (d.Position - r.Position).Magnitude <= 40 then seen = true break end
				if n >= 60 then break end
			end
		end
		return not seen
	end
	local function farmTick()
			local mode = activeMode()
			if os.clock() - (RT.simAt or 0) > 1 then -- BẢN 18: để server nhận vị trí quái mình kéo về (không có thì quái không gom được)
				RT.simAt = os.clock()
				pcall(function()
					if sethiddenproperty then sethiddenproperty(player, "SimulationRadius", math.huge); sethiddenproperty(player, "MaximumSimulationRadius", math.huge) end
					if setsimulationradius then setsimulationradius(math.huge, math.huge) end
				end)
			end
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			-- gỡ các trạng thái làm nhân vật không nhúc nhích được: ngồi, PlatformStand, bị neo (Teleport Y đã tắt)
			if mode and ch and hrp then
				local hum0 = ch:FindFirstChildOfClass("Humanoid")
				if hum0 and hum0.Sit then hum0.Sit = false end
				if hum0 and hum0.PlatformStand then hum0.PlatformStand = false end
				if hrp.Anchored and not (cfg.Movement or {})["Teleport Y"] then hrp.Anchored = false end
			end
			local resting = false
			if mode and hrp then
				local lowPct = math.clamp(tonumber(mode.healthPct) or tonumber((cfg["Setting Farm"] or {})["Health %"]) or 40, 5, 90)
				resting = healStep(hrp, lowPct) -- máu thấp: bay lên cao hồi máu
			end
			if not mode or not hrp then
				current, attackAllowed = nil, true
				RT.farmNeed, RT.weaponOverride = false, nil
				if RT.farmActive then
					-- BẢN 19: vừa tắt farm: trả lại va chạm (đã tắt để xuyên vật cản) => nhân vật rơi xuống và đứng trên mặt đất, không lọt xuyên map; vũ khí vẫn cầm
					RT.farmActive = false
					if not (cfg.Player or {})["Noclip"] then
						for part in pairs(RT.farmNoclipParts or {}) do
							if part.Parent then part.CanCollide = true end
							RT.farmNoclipParts[part] = nil
						end
					end
					if hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
				end
				task.wait(0.3)
			elseif resting then
				RT.farmNeed = false -- đang né đòn: không cần cầm vũ khí
				task.wait(0.2)
			else
				local f, sf = cfg.Farm or {}, cfg["Setting Farm"] or {}
				attackAllowed = not mode.noAttack
				RT.weaponOverride = mode.weapon
				-- xuyên vật cản trong lúc farm / bay giữa các đảo
				if os.clock() - (RT.farmNoclipAt or 0) > 0.4 then
					RT.farmNoclipAt = os.clock()
					RT.farmNoclipParts = RT.farmNoclipParts or {}
					for _, d in ipairs(ch:GetDescendants()) do
						if d:IsA("BasePart") and d.CanCollide then RT.farmNoclipParts[d] = true; d.CanCollide = false end
					end
				end
				RT.farmActive = true
				if f["Bring Mob"] and os.clock() - (RT.simAt or 0) > 2 then
					RT.simAt = os.clock() -- gom quái: mở rộng vùng mô phỏng vật lý để quái kéo về đúng chỗ (không bị server kéo ngược)
					pcall(function()
						if type(sethiddenproperty) == "function" then
							sethiddenproperty(player, "SimulationRadius", math.huge)
							sethiddenproperty(player, "MaximumSimulationRadius", math.huge)
						end
					end)
				end
				-- nhận nhiệm vụ
				pcall(handleQuest, mode, hrp)
								-- ưu tiên quái của nhiệm vụ đang làm (nếu đã có mặt) để tính tiến độ nhiệm vụ
				if mode.prefer and not (validMob(current) and bossNameIs(current.Name, mode.prefer)) then
					local pm = pickMob(hrp, { mode.prefer })
					if pm then current = pm end
				end
				if not validMob(current) or not nameMatches(current.Name, mode.mobs) then
					current = pickMob(hrp, mode.mobs)
				end
				local auraRange = math.clamp(tonumber(sf["Distance Farm Aura"]) or 300, 30, 1000)
				if mode.aura and current and (current.HumanoidRootPart.Position - hrp.Position).Magnitude > auraRange then current = nil end
				if current then
					RT.travelSince = nil; RT.noSpawnAt = nil
					local cr = current:FindFirstChild("HumanoidRootPart")
					local chum = current:FindFirstChildOfClass("Humanoid")
					-- vừa bám quái mới: bật Haki ngay
					if RT.hakiStep and FS.lastHakiMob ~= current then FS.lastHakiMob = current; task.spawn(pcall, RT.hakiStep, true) end
					if cr then RT.lastFarmPos = cr.Position; FS.posKey = table.concat(mode.mobs or {}, ",") end
					-- chống kẹt: đứng sát quái 12 giây mà quái không mất máu => bỏ qua quái này 30 giây, chọn con khác
					if FS.mob ~= current then
						FS.mob, FS.hp, FS.since = current, chum and chum.Health, os.clock()
					elseif chum and FS.hp and chum.Health < FS.hp - 0.5 then
						FS.hp, FS.since = chum.Health, os.clock()
					elseif attackAllowed and cr and os.clock() - FS.since > (mode.boss and 12 or 7) and (cr.Position - hrp.Position).Magnitude < 80 then
						badMob[current] = os.clock() + (mode.boss and 30 or 90) -- BẢN 19: quái thường đánh 7 giây không mất máu = quái ảo, bỏ 90 giây
						FS.mob, current = nil, nil
					end
				end
				-- BẢN 19: quái đang đánh là quái ảo (chỉ có nhãn, không thấy thân) => bỏ qua 90 giây, chọn con khác (kiểm tra 2 lần/giây)
				if current and attackAllowed and not mode.boss and os.clock() - (FS.ghostAt or 0) > 0.5 then
					FS.ghostAt = os.clock()
					if FS.isGhost(current) then badMob[current] = os.clock() + 90; FS.mob, current = nil, nil end
				end
				RT.farmNeed = attackAllowed and current ~= nil -- chỉ cầm vũ khí khi có quái để đánh (Ken / nhặt đồ thì không cầm)
				local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
				local up = math.clamp(tonumber(sf["Distance Y"]) or 15, 5, 30) -- quá cao thì không chạm quái nên không đánh được
				-- Farm 1 chỗ: đứng yên 1 điểm, gom quái về đó đánh (cần Bring Mob). Ken / tắt công tắc thì giữ kiểu đuổi theo quái.
				local oneSpot = mode.aura or (f["Farm At One Spot"] ~= false and f["Bring Mob"] and not mode.noAttack and not (RT.chaseUntil and os.clock() < RT.chaseUntil))
				local key = table.concat(mode.mobs or {}, ",")
				if key ~= farmKey then farmKey, farmSpot = key, nil end
				if RT.resetSpot then RT.resetSpot, farmSpot = false, nil end -- Raid: sang đảo khác thì chọn lại điểm đứng -- đổi nhiệm vụ / loại quái: chọn điểm mới
				if not oneSpot then farmSpot = nil end
				if mode.aura and not farmSpot then farmSpot = hrp.Position - Vector3.new(0, up, 0) end -- Aura: đứng nguyên chỗ đang đứng
				if not current then
					local camp = (mode.questKind == "special" and f["Farm Multi Spots"] ~= false) and RT.campTarget(hrp, mode) or nil
					if camp then
						-- hết quái ở bãi này: đứng chờ tối đa 3 giây rồi bay sang bãi kế tiếp
						farmSpot, noMobSince = nil, nil
						local goal = camp + Vector3.new(0, up + 5, 0)
						local delta = goal - hrp.Position
						if delta.Magnitude <= 60 then
							RT.campArriveAt = RT.campArriveAt or os.clock()
							if os.clock() - RT.campArriveAt > 2 then RT.campNext(mode); RT.campArriveAt = nil end
							hrp.CFrame = CFrame.new(goal)
							hrp.AssemblyLinearVelocity = Vector3.zero
							task.wait(0.1)
						else
							RT.campArriveAt = nil
							local dt = RunService.Heartbeat:Wait()
							RT.travelSince = RT.travelSince or os.clock()
							if delta.Magnitude > 800 then RT.islandFlyAt = os.clock() end
							if delta.Magnitude > 900 and RT.portalTravel and RT.portalTravel(goal) then
								RT.travelSince = nil
							else
								hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
								hrp.AssemblyLinearVelocity = Vector3.zero
							end
						end
					elseif farmSpot and (mode.aura or os.clock() - (noMobSince or os.clock()) < 6) then
						-- hết quái: đứng chờ quái hồi sinh ngay tại điểm
						noMobSince = noMobSince or os.clock()
						hoverStep(hrp, farmSpot, nil, up, speed)
					else
						farmSpot, noMobSince = nil, nil
						-- BẢN 26: hết quái mà đang ở gần chỗ farm / điểm hồi sinh (<= 400 stud) thì ĐỨNG YÊN chờ quái ra rồi mới đánh; chỉ bay tới điểm hồi sinh khi đang ở xa
						local standStill = false
						do
							local sp0 = findSpawn(hrp, mode.mobs, true)
							local ref = RT.lastFarmPos or (sp0 and sp0.Position)
							if ref and (ref - hrp.Position).Magnitude <= 400 then standStill = true end
						end
						local sp = (not standStill) and findSpawn(hrp, mode.mobs, true) or nil
						if sp then
							-- tới điểm hồi sinh mà vẫn không có quái quá 6 giây (bị người khác đánh hết / chưa tải): bỏ điểm này 25 giây, bay sang điểm khác
							if (sp.Position + Vector3.new(0, 20, 0) - hrp.Position).Magnitude <= 40 then
								RT.atSpawnSince = RT.atSpawnSince or os.clock()
								if os.clock() - RT.atSpawnSince > 6 then
									RT.spawnSkip = RT.spawnSkip or {}
									RT.spawnSkip[sp] = os.clock() + 25
									RT.atSpawnSince = nil
									sp = findSpawn(hrp, mode.mobs, true) or sp
								end
							else
								RT.atSpawnSince = nil
							end
							local dt = RunService.Heartbeat:Wait()
							local goal = sp.Position + Vector3.new(0, up + 5, 0)
							local delta = goal - hrp.Position
							RT.travelSince = RT.travelSince or os.clock()
							if delta.Magnitude > 800 then RT.islandFlyAt = os.clock() end
							RT.noSpawnAt = nil
							if delta.Magnitude > 900 and RT.portalTravel and RT.portalTravel(goal) then
								RT.travelSince = nil -- vừa dùng cổng / Home Teleport: tính lại quãng đường từ chỗ mới
							elseif delta.Magnitude > 3 then
								hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
								hrp.AssemblyLinearVelocity = Vector3.zero
							end
						else
							-- không thấy chỗ hồi sinh của quái đã chọn (thường do sai sea): báo 1 lần mỗi 30 giây
							RT.noSpawnAt = RT.noSpawnAt or os.clock()
							local fb = RT.lastFarmPos
							if fb and FS.posKey == table.concat(mode.mobs or {}, ",") then
								hoverStep(hrp, fb, nil, up, speed) -- quay lại / giữ chỗ vừa đánh quái, chờ quái hồi sinh
							else
								task.wait(0.5)
							end
						end
					end
				elseif oneSpot then
					noMobSince = nil
					local cpos = current.HumanoidRootPart.Position
					if not mode.aura and (not farmSpot or (cpos - farmSpot).Magnitude > 350) then
						farmSpot = (f["Pull To Open Spot"] ~= false and RT.openSpot and RT.openSpot(cpos, mode.mobs)) or cpos -- BẢN 34: kéo quái ra chỗ trống
					end -- quái ở xa điểm cũ: dời điểm tới chỗ quái
					-- gom quái nhiệm vụ về đúng điểm đứng
					local en, n, max = workspace:FindFirstChild("Enemies"), 0, tonumber(f["Bring Mob Count"]) or 6
					local st = { seen = 0, valid = 0, pulled = 0, leashed = 0, noOwner = 0 }
					local function pullOne(mb)
						if isnetworkowner then
							local okOwn, own = pcall(isnetworkowner, mb.HumanoidRootPart)
							if okOwn and own == false then st.noOwner = st.noOwner + 1 end -- chỉ đếm để báo; vẫn kéo (có thể đang chờ quyền điều khiển)
						end
						RT.notePull(mb, farmSpot, mode.boss)
						pcall(function()
							mb.HumanoidRootPart.CFrame = CFrame.new(farmSpot)
							mb.HumanoidRootPart.CanCollide = false
							mb.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
							local h = mb:FindFirstChildOfClass("Humanoid")
							if h then h.WalkSpeed = 0; h.JumpPower = 0; h.PlatformStand = false end
						end)
						n = n + 1; st.pulled = st.pulled + 1
					end
					if en then
						local skipped = {}
						for _, mb in ipairs(en:GetChildren()) do
							if nameMatches(mb.Name, mode.mobs) then
								st.seen = st.seen + 1
								if validMob(mb) then
									local dist = (mb.HumanoidRootPart.Position - farmSpot).Magnitude
									if dist < (mode.aura and auraRange or ((sethiddenproperty or setsimulationradius) and 1200 or 250)) and (n < max or dist < 250) then
										st.valid = st.valid + 1
										if RT.canPull(mb) then pullOne(mb) else st.leashed = st.leashed + 1; skipped[#skipped + 1] = mb end
									end
								end
							end
						end
						-- bộ lọc "quái bị kéo ngược" không được loại hết mục tiêu: không kéo được con nào thì kéo thử cả các con bị lọc
						if n == 0 then for _, mb in ipairs(skipped) do if n < max then pullOne(mb) end end end
					end
					RT.pullStats = st
					-- Không có quyền điều khiển quái (executor không hỗ trợ SimulationRadius): kéo chỉ thấy ở máy mình, server vẫn để quái chỗ cũ
					-- => sau 10 giây liên tục như vậy, chuyển sang đuổi theo quái 60 giây rồi thử gom lại
					if isnetworkowner and st.pulled > 0 and st.noOwner >= st.pulled then
						RT.noOwnSince = RT.noOwnSince or os.clock()
						if os.clock() - RT.noOwnSince > 10 then
							RT.chaseUntil, RT.noOwnSince, RT.farmSpotReset = os.clock() + 60, nil, true
						end
					else
						RT.noOwnSince = nil
					end
					if os.clock() - (RT.pullNoteAt or -1e9) > 15 and ENV.HalloweenNotify and not mode.aura and (st.pulled < math.min(st.seen, max) or st.seen == 0) then
						RT.pullNoteAt = os.clock()
						pcall(ENV.HalloweenNotify, "Gom quái", ("Thấy %d | hợp lệ %d | đã kéo %d | bị lọc kéo ngược %d | chưa có quyền điều khiển %d"):format(st.seen, st.valid, st.pulled, st.leashed, st.noOwner), 5)
					end
					hoverStep(hrp, farmSpot, farmSpot, up, speed)
				else
					noMobSince = nil
					-- gom quái cùng loại (cùng tên hoặc thuộc danh sách quái của kiểu farm) về chỗ quái đang đánh; gần nhất trước
					if f["Bring Mob"] then
						local en, max = workspace:FindFirstChild("Enemies"), tonumber(f["Bring Mob Count"]) or 6
						local chrp = current:FindFirstChild("HumanoidRootPart")
						if en and chrp then
							local list = {}
							for _, mb in ipairs(en:GetChildren()) do
								if mb ~= current and validMob(mb) and (mb.Name == current.Name or nameMatches(mb.Name, mode.mobs)) then
									local d = (mb.HumanoidRootPart.Position - chrp.Position).Magnitude
									if d < ((sethiddenproperty or setsimulationradius) and 1200 or 250) then list[#list + 1] = { mb, d } end
								end
							end
							table.sort(list, function(a, b) return a[2] < b[2] end)
							for i = 1, #list do
								if i > max and list[i][2] > 250 then break end -- BẢN 26: đủ số quái đã chọn, kéo thêm quái ở gần (<120 stud)
								local mb = list[i][1]
								if RT.canPull(mb) then
								pcall(function()
									local r = mb.HumanoidRootPart
									if isnetworkowner then
										local okOwn, own = pcall(isnetworkowner, r)
										if okOwn and own == false then return end -- chưa có quyền mạng: kéo chỉ thấy ở máy mình (quái ảo), server vẫn để quái chỗ cũ
									end
									RT.pulledAt = RT.pulledAt or setmetatable({}, { __mode = "k" })
									RT.pulledAt[mb] = os.clock()
									r.CFrame = chrp.CFrame
									r.CanCollide = false
									r.AssemblyLinearVelocity = Vector3.zero
									local h = mb:FindFirstChildOfClass("Humanoid")
									if h then h.WalkSpeed = 0 end -- đứng yên, không chạy lại chỗ cũ
									RT.notePull(mb, chrp.Position, mode.boss)
								end)
								end
							end
						end
					end
					-- bay lại gần và bám trên đầu quái (Ken: đứng sát bên cạnh)
					local mhrp = current:FindFirstChild("HumanoidRootPart")
					if mhrp then
						local dt = RunService.Heartbeat:Wait()
						local off = mode.noAttack and Vector3.new(0, 0, 6) or Vector3.new(0, up, 0)
						local goal = mhrp.Position + off + dodgeVec()
						local delta = goal - hrp.Position
						local dist = delta.Magnitude
						local pos = dist <= 2 and goal or (hrp.Position + delta.Unit * math.min(dist, speed * math.min(dt, 0.1)))
						hrp.CFrame = uprightCF(hrp, pos, mhrp.Position)
						hrp.AssemblyLinearVelocity = Vector3.zero
					end
				end
			end
	end
	-- Lỗi bất kỳ trong 1 vòng chỉ bỏ qua vòng đó (trước đây lỗi làm chết cả luồng farm => nhân vật đứng yên mãi)
	task.spawn(function()
		local lastErr = 0
		while gui.Parent do
			local t0 = os.clock()
			local ok, err = pcall(farmTick)
			if not ok then
				if os.clock() - lastErr > 10 then lastErr = os.clock(); warn("[Halloween] lỗi vòng farm: " .. tostring(err)) end
				task.wait(0.2)
			elseif os.clock() - t0 < 0.005 then
				task.wait() -- vòng không có chỗ nghỉ nào: nhường 1 khung hình, không treo game
			end
		end
	end)

	-- Auto Accept Quest Fishing: khi chưa có nhiệm vụ và không đang đánh, bay tới NPC Angler rồi bấm nói chuyện để nhận nhiệm vụ.
	-- Chưa thử trong game: tên NPC (chứa "angler" / "fishing") và cách nhận theo trí nhớ. Không thấy NPC / không nhận được thì thử lại sau 60 giây.
	task.spawn(function()
		local lastTry, failUntil = 0, 0
		while gui.Parent do
			task.wait(2)
			pcall(function()
				if not (cfg.Fishing or {})["Auto Accept Quest Fishing"] then return end
				if questActive() or os.clock() < failUntil or os.clock() - lastTry < 10 then return end
				if RT.farmNeed or RT.pvpNeed or RT.flyBusy or RT.bossSummoning then return end
				local ch = aliveCharacter()
				local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
				if not hrp then return end
				lastTry = os.clock()
				local npc
				for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), ReplicatedStorage:FindFirstChild("NPCs") }) do
					if folder then
						for _, n in ipairs(folder:GetChildren()) do
							local nm = n.Name:lower()
							if nm:find("angler", 1, true) or nm:find("fishing", 1, true) then npc = n; break end
						end
					end
					if npc then break end
				end
				if not npc then
					failUntil = os.clock() + 60
					if ENV.HalloweenNotify then ENV.HalloweenNotify("Câu cá", "Không thấy NPC Angler ở sea này", 4) end
					return
				end
				local okp, pos = pcall(function() return npc:GetPivot().Position end)
				if not okp or not pos then failUntil = os.clock() + 60 return end
				flyToPos(hrp, pos + Vector3.new(0, 3, 0), 40)
				local cd = npc:FindFirstChildWhichIsA("ClickDetector", true)
				local pp = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
				if cd and type(fireclickdetector) == "function" then pcall(fireclickdetector, cd)
				elseif pp and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, pp) end
				task.wait(1.5)
				if questActive() then
					if ENV.HalloweenNotify then ENV.HalloweenNotify("Câu cá", "Đã nhận nhiệm vụ câu cá", 4) end
				else
					failUntil = os.clock() + 60
					if ENV.HalloweenNotify then ENV.HalloweenNotify("Câu cá", "Chưa nhận được nhiệm vụ câu cá, thử lại sau 60 giây", 4) end
				end
			end)
		end
	end)

	-- Auto Collect Berry: bay tới từng bụi berry và nhặt
	local berrySkip = {}
	task.spawn(function()
		while gui.Parent do
			local on = (cfg.Farm or {})["Auto Collect Berry"]
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if on and hrp then
				local best, bd
				local list = {}
				local ok, tagged = pcall(function() return CollectionService:GetTagged("BerryBush") end)
				if ok then for _, o in ipairs(tagged) do list[#list + 1] = o end end
				local folder = workspace:FindFirstChild("BerryBushes")
				if folder then for _, o in ipairs(folder:GetChildren()) do list[#list + 1] = o end end
				for _, o in ipairs(list) do
					local pt = o:IsA("BasePart") and o or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
					if pt and pt.Parent and not (berrySkip[pt] and berrySkip[pt] > os.clock()) then
						local d = (pt.Position - hrp.Position).Magnitude
						if not bd or d < bd then best, bd = pt, d end
					end
				end
				if best then
					local t0, speed = os.clock(), math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
					while (cfg.Farm or {})["Auto Collect Berry"] and best.Parent and hrp.Parent and os.clock() - t0 < 20 and (ENV.HalloweenRT.stopStamp or 0) < t0 do
						local delta = best.Position + Vector3.new(0, 3, 0) - hrp.Position
						if delta.Magnitude <= 4 then break end
						local dt = RunService.Heartbeat:Wait()
						hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
						hrp.AssemblyLinearVelocity = Vector3.zero
					end
					if best.Parent then
						hrp.CFrame = best.CFrame
						if type(firetouchinterest) == "function" then
							pcall(firetouchinterest, hrp, best, 0); pcall(firetouchinterest, hrp, best, 1)
						end
						if type(fireproximityprompt) == "function" then
							for _, d in ipairs(best.Parent:GetDescendants()) do
								if d:IsA("ProximityPrompt") then pcall(fireproximityprompt, d) end
							end
						end
						task.wait(0.4)
						berrySkip[best] = os.clock() + 30
					end
				else
					task.wait(1)
				end
			else
				task.wait(0.5)
			end
		end
	end)

	-- ===== PvP =====
	;(function()
	-- Allow Attack Players: công tắc tổng, tắt thì không nhắm / không đuổi / không đánh người chơi nào.
	-- Auto Turn On PvP: tự bật PvP khi đang bị tắt.
	-- Auto Kill Player V4: bay tới người chơi gần nhất, bám sát và đánh thường (M1). Đang farm quái thì tạm không chạy.
	-- Use Skill when Kill Player: khi đang bám người chơi thì dùng thêm kỹ năng đã chọn.
	-- % Health Player: máu của MÌNH xuống dưới mức này thì bay lên cao hồi máu, đủ máu mới đánh tiếp.
	-- Auto Aimbot / Auto Aimbot Gun (chỉ khi cầm súng) / Aimbot Skill (chỉ khi đang giữ phím Z X C V F):
	--   xoay camera nhắm người chơi gần nhất trong tầm "Distance Farm Aura". Aim Soru Body: nhắm vào thân thay vì đầu.
	local function pvp() return cfg.PvP or {} end
	local function playerRoot(pl)
		local ch = pl and pl.Character
		local h = ch and ch:FindFirstChildOfClass("Humanoid")
		local r = ch and ch:FindFirstChild("HumanoidRootPart")
		if h and r and h.Health > 0 and not ch:FindFirstChildOfClass("ForceField") then return r, h end
	end
	local function pickPlayer(hrp, maxDist)
		local best, bd
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl ~= player then
				local r = playerRoot(pl)
				if r then
					local d = (r.Position - hrp.Position).Magnitude
					if d <= maxDist and (not bd or d < bd) then best, bd = pl, d end
				end
			end
		end
		return best
	end

	-- Tự bật PvP
	task.spawn(function()
		while gui.Parent do
			if pvp()["Auto Turn On PvP"] then
				local main = playerGui:FindFirstChild("Main")
				local off = main and main:FindFirstChild("PvpDisabled")
				if off and off.Visible then
					local r = commF()
					if r then pcall(function() r:InvokeServer("EnablePvp") end) end
				end
				task.wait(3)
			else
				task.wait(1)
			end
		end
	end)

	-- Bay tới và đánh người chơi
	local pvpTarget
	task.spawn(function()
		while gui.Parent do
			local p = pvp()
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if not (p["Allow Attack Players"] and p["Auto Kill Player V4"] and hrp) or activeMode() then
				pvpTarget, RT.pvpTarget, RT.pvpEngaged, RT.pvpNeed = nil, nil, false, false
				task.wait(0.3)
			elseif healStep(hrp, math.clamp(tonumber(p["% Health Player"]) or 40, 5, 90)) then
				RT.pvpEngaged, RT.pvpNeed = false, false
				task.wait(0.2)
			else
				if not playerRoot(pvpTarget) then pvpTarget = pickPlayer(hrp, 5000) end
				RT.pvpTarget = pvpTarget
				local tr = playerRoot(pvpTarget)
				if not tr then
					RT.pvpEngaged, RT.pvpNeed = false, false
					task.wait(0.5)
				else
					RT.pvpNeed = true
					local dt = RunService.Heartbeat:Wait()
					local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
					local goal = (tr.CFrame * CFrame.new(0, 1, 4)).Position -- đứng sau lưng mục tiêu
					local delta = goal - hrp.Position
					local dist = delta.Magnitude
					local pos = dist <= 2 and goal or (hrp.Position + delta.Unit * math.min(dist, speed * math.min(dt, 0.1)))
					hrp.CFrame = uprightCF(hrp, pos, tr.Position)
					hrp.AssemblyLinearVelocity = Vector3.zero
					RT.pvpEngaged = dist < 12
				end
			end
		end
	end)

	-- Aimbot (xoay camera)
	track(RunService.RenderStepped:Connect(function()
		local p = pvp()
		if not p["Allow Attack Players"] then return end
		if not (p["Auto Aimbot"] or p["Auto Aimbot Gun"] or p["Aimbot Skill"]) then return end
		local ch = aliveCharacter()
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local tool = ch:FindFirstChildOfClass("Tool")
		local active = p["Auto Aimbot"] or (p["Auto Aimbot Gun"] and tool and tool.ToolTip == "Gun")
		if not active and p["Aimbot Skill"] then
			for _, k in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V, Enum.KeyCode.F }) do
				if UIS:IsKeyDown(k) then active = true break end
			end
		end
		if not active then return end
		local range = math.clamp(tonumber((cfg["Setting Farm"] or {})["Distance Farm Aura"]) or 300, 50, 5000)
		local pl = (RT.pvpTarget and playerRoot(RT.pvpTarget) and RT.pvpTarget) or pickPlayer(hrp, range)
		local r = pl and playerRoot(pl)
		if not r then return end
		local part = (not p["Aim Soru Body"] and pl.Character:FindFirstChild("Head")) or r
		local cam = workspace.CurrentCamera
		if cam then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position) end
	end))
	end)()
end

-- ===== Đánh không hoạt ảnh (Setting Farm > Attack without animation) — viết lại =====
-- Khi đang bám quái để đánh (RT.farmNeed) và công tắc bật: dừng MỌI hoạt ảnh của nhân vật ngay lập tức.
--  1) AnimationPlayed: dừng hoạt ảnh ngay khi vừa phát.
--  2) Mỗi khung hình (RenderStepped + Heartbeat): dừng lại các hoạt ảnh còn sót / phát lại, nên hoạt ảnh đánh, cầm vũ khí, chạy, nhảy đều không hiện.
--  3) Tự gắn lại khi nhân vật hồi sinh hoặc Animator bị tạo mới. Tắt công tắc / hết quái thì hoạt ảnh trở lại bình thường.
do
	local conn, hooked
	local function enabled()
		local RT = ENV.HalloweenRT
		return (cfg["Setting Farm"] or {})["Attack without animation"] == true and RT ~= nil and RT.farmNeed == true
	end
	local function animatorOf(ch)
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hum or hum.Health <= 0 then return nil end
		return hum:FindFirstChildOfClass("Animator")
	end
	local function hook(an)
		if hooked == an then return end
		if conn then conn:Disconnect() end
		hooked = an
		conn = an.AnimationPlayed:Connect(function(track)
			if enabled() then pcall(function() track:Stop(0) end) end
		end)
	end
	local function step()
		if not enabled() then return end
		local an = animatorOf(player.Character)
		if not an then return end
		hook(an)
		for _, t in ipairs(an:GetPlayingAnimationTracks()) do
			pcall(function() t:Stop(0) end)
		end
	end
	RunService.RenderStepped:Connect(step)
	RunService.Heartbeat:Connect(step)
end

-- ===== Sea Event: chọn cấp biển 1-6, chọn thuyền, mua thuyền, lái ra biển =====
do
	local function commF() return getRemote("CommF_") or getRemote("CommonF") end
	local BOAT_ID = {
		["Dinghy"] = "Dinghy", ["Sloop"] = "Sloop", ["Beast Hunter"] = "Beast Hunter", ["Guardian"] = "Guardian",
		["Pirate Brigade"] = "PirateBrigade", ["Pirate Grand Brigade"] = "PirateGrandBrigade",
		["Marine Brigade"] = "MarineBrigade", ["Marine Grand Brigade"] = "MarineGrandBrigade",
	}
	local function myBoat()
		local boats = workspace:FindFirstChild("Boats")
		if not boats then return end
		for _, b in ipairs(boats:GetChildren()) do
			local owner = b:FindFirstChild("Owner")
			if owner and (owner.Value == player or owner.Value == player.Name) then return b end
		end
	end
	local function seatOf(boat)
		return boat and (boat:FindFirstChildWhichIsA("VehicleSeat", true) or boat:FindFirstChildWhichIsA("Seat", true))
	end
	local lastBuy, origin = 0, nil
	task.spawn(function()
		while gui.Parent do
			local se, bt = cfg.SeaEvent or {}, cfg.Boat or {}
			local auto = se["Auto Sea Event"]
			local want = auto or se["Auto Buy Selected Boat"] or se["Auto Enter Sea Event"]
			if want and ENV.HalloweenRT.seaFighting then
				task.wait(0.3) -- đang bay lên đánh Sea Beast / tàu: không lái, không kéo nhân vật về ghế
			elseif want then
				local boat = myBoat()
				if not boat and (auto or se["Auto Buy Selected Boat"]) and os.clock() - lastBuy > 6 then
					lastBuy = os.clock()
					local r = commF()
					if r then pcall(function() r:InvokeServer("BuyBoat", BOAT_ID[se["Select Boat"]] or se["Select Boat"]) end) end
				end
				if boat and (auto or se["Auto Enter Sea Event"]) then
					local ch = aliveCharacter()
					local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
					local seat, root = seatOf(boat), boat.PrimaryPart or seatOf(boat)
					if hrp and seat and root then
						local hum = ch:FindFirstChildOfClass("Humanoid")
						if hum and hum.SeatPart ~= seat then hrp.CFrame = seat.CFrame * CFrame.new(0, 2, 0) end
						origin = origin or root.Position
						local level = tonumber(se["Select Sea Level"]) or 1
						local target = level * (tonumber(se["Sea Level Distance"]) or 2000)
						local RTs = ENV.HalloweenRT
						local untilEvent = se["Tween Until Have Sea Event"] and RTs.seaEventPresent and not RTs.seaEventPresent()
						if (root.Position - origin).Magnitude < target or untilEvent then
							local speed = math.clamp(tonumber(bt["Speed Boat Auto Drive"]) or 300, 50, 600)
							local look = root.CFrame.LookVector * Vector3.new(1, 0, 1)
							local dt = RunService.Heartbeat:Wait()
							pcall(function()
								boat:PivotTo(boat:GetPivot() + look.Unit * speed * math.min(dt, 0.1))
							end)
						else
							origin = nil -- tới nơi, chờ sự kiện xuất hiện
							task.wait(1)
						end
					else
						task.wait(0.5)
					end
				else
					task.wait(0.5)
				end
			else
				origin = nil
				task.wait(0.5)
			end
		end
	end)
end

-- ===== Bổ sung tính năng: màn hình (White/Black/Full Bright), Stats, Fruit, Boss, Elite Hunter, Hop khi hết quái, qua sea =====
-- Remote và tên vật phẩm theo trí nhớ về Blox Fruits (chưa chạy thử trong game): sai tên thì server bỏ qua, sửa ngay ở đây.
do
	local Lighting = game:GetService("Lighting")
	local GuiService = game:GetService("GuiService")
	local HttpService = game:GetService("HttpService")
	local TeleportService = game:GetService("TeleportService")
	local RT = ENV.HalloweenRT
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function level()
		local d = player:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		return l and tonumber(l.Value) or 1
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end
	local function sec(name) return cfg[name] or {} end

	-- ---------- Hop server (dùng chung) ----------
	local lastHop = 0
	local function hopServer()
		if os.clock() - lastHop < 25 then return end
		lastHop = os.clock()
		local hp = cfg.Hop or {}
		local jid = (tostring(hp["Job Id"] or ""):gsub("%s", ""))
		if jid ~= "" and jid ~= game.JobId then -- đã nhập Job Id: luôn vào đúng server đó
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, jid, player) end)
			return
		end
		if hp["Random Hop No Web"] then -- không gọi web: để Roblox tự chọn server
			pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
			return
		end
		task.spawn(function()
			local ids = {}
			local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
			local ok, body = pcall(function() return game:HttpGet(url) end)
			if ok and type(body) == "string" then
				local ok2, data = pcall(function() return HttpService:JSONDecode(body) end)
				if ok2 and type(data) == "table" and type(data.data) == "table" then
					for _, sv in ipairs(data.data) do
						if sv.id ~= game.JobId and (sv.playing or 0) < (sv.maxPlayers or 12) - 1 then ids[#ids + 1] = sv.id end
					end
				end
			end
			if #ids > 0 then
				pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, ids[math.random(#ids)], player) end)
			else
				pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
			end
		end)
	end
	RT.hopServer = hopServer

	-- Bay thẳng tới vị trí (xuyên vật cản), dừng khi stopFn() trả true
	local function flyTo(pos, speed, stopFn, timeout)
		local t0 = os.clock()
		while os.clock() - t0 < (timeout or 25) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
			local _, hrp = alive()
			if not hrp or (stopFn and stopFn()) then return false end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 4 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end
	local function flySpeed() return math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 200, 100, 200) end

	-- ---------- Setting: White / Black screen, Full Bright, tự vào lại khi bị ngắt kết nối ----------
	local overlay
	local function setOverlay(color)
		if not color then
			if overlay then overlay:Destroy(); overlay = nil; pcall(function() RunService:Set3dRenderingEnabled(true) end) end
			return
		end
		if not overlay then
			overlay = Instance.new("ScreenGui")
			overlay.Name = "HalloweenScreen"; overlay.IgnoreGuiInset = true; overlay.DisplayOrder = -1000; overlay.ResetOnSpawn = false
			local f = Instance.new("Frame")
			f.Name = "F"; f.Size = UDim2.fromScale(1, 1); f.BorderSizePixel = 0; f.Parent = overlay
			overlay.Parent = gui.Parent
		end
		overlay.F.BackgroundColor3 = color
		pcall(function() RunService:Set3dRenderingEnabled(false) end)
	end
	local lightOrig
	local function setFullBright(on)
		if on then
			if not lightOrig then
				lightOrig = { Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows, Lighting.Ambient }
			end
			Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows = 2, 14, 1e5, false
			Lighting.Ambient = Color3.fromRGB(200, 200, 200)
		elseif lightOrig then
			Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows, Lighting.Ambient = table.unpack(lightOrig)
			lightOrig = nil
		end
	end
	track(GuiService.ErrorMessageChanged:Connect(function()
		if sec("Setting")["Auto rejoin Disconnect"] then
			task.wait(2)
			pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
		end
	end))
	-- Không sương mù: đẩy Fog ra xa + Atmosphere về 0; tắt công tắc thì trả lại giá trị cũ
	local fogOrig
	local function setNoFog(on)
		if on then
			if not fogOrig then
				fogOrig = { Lighting.FogStart, Lighting.FogEnd, {} }
				for _, a in ipairs(Lighting:GetChildren()) do
					if a:IsA("Atmosphere") then fogOrig[3][a] = { a.Density, a.Haze } end
				end
			end
			Lighting.FogStart, Lighting.FogEnd = 1e9, 1e9 -- gán lại mỗi 0.5s vì game tự đổi sương theo vùng / sea
			for _, a in ipairs(Lighting:GetChildren()) do
				if a:IsA("Atmosphere") then
					if not fogOrig[3][a] then fogOrig[3][a] = { a.Density, a.Haze } end
					a.Density, a.Haze = 0, 0
				end
			end
		elseif fogOrig then
			Lighting.FogStart, Lighting.FogEnd = fogOrig[1], fogOrig[2]
			for a, v in pairs(fogOrig[3]) do
				if a.Parent then a.Density, a.Haze = v[1], v[2] end
			end
			fogOrig = nil
		end
	end
	task.spawn(function()
		while gui.Parent do
			local s = sec("Setting")
			if s["White Screen"] then setOverlay(Color3.new(1, 1, 1))
			elseif s["Black Screen"] then setOverlay(Color3.new(0, 0, 0))
			else setOverlay(nil) end
			setFullBright(s["Full Bright"] == true)
			pcall(setNoFog, s["No Fog"] == true)
			task.wait(0.5)
		end
		setOverlay(nil); setFullBright(false); pcall(setNoFog, false)
	end)

	-- ---------- Stats: tự cộng điểm ----------
	local STAT_NAME = { Melee = "Melee", Defense = "Defense", Sword = "Sword", Gun = "Gun", Fruit = "Demon Fruit" }
	task.spawn(function()
		while gui.Parent do
			local st = sec("Stats")
			if st["Auto Stats"] then
				local d = player:FindFirstChild("Data")
				local pts = d and d:FindFirstChild("Points")
				local r = remote()
				local points = pts and tonumber(pts.Value) or 0
				if r and points > 0 then
					local chosen = {}
					for k, game_name in pairs(STAT_NAME) do
						if st["Stat " .. k] then chosen[#chosen + 1] = game_name end
					end
					if #chosen == 0 and type(st["Select Stats"]) == "table" then
						for k, v in pairs(st["Select Stats"]) do
							if v then chosen[#chosen + 1] = STAT_NAME[k] or k end
						end
					end
					if #chosen > 0 then
						local each = math.max(1, math.floor(points / #chosen))
						for _, n in ipairs(chosen) do
							pcall(function() r:InvokeServer("AddPoint", n, each) end)
						end
					end
				end
			end
			task.wait(2)
		end
	end)

	-- ---------- Fruit ----------
	local fruitTries = setmetatable({}, { __mode = "k" }) -- [part] = { n = số lần thử, skipUntil = thời điểm thử lại }
	local function findFruit(hrp, natural)
		local best, bd
		for _, o in ipairs(workspace:GetChildren()) do
			if (o:IsA("Tool") or (o:IsA("Model") and not o:FindFirstChildOfClass("Humanoid"))) and o.Name:find("Fruit") then
				local part = o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart", true)
				local tr = part and fruitTries[part]
				if part and not (tr and tr.skipUntil and os.clock() < tr.skipUntil) then
					local skip = false
					if natural then -- trái rơi tự nhiên: bỏ trái đang nằm sát người chơi khác (trái người chơi thả)
						for _, pl in ipairs(Players:GetPlayers()) do
							local c = pl ~= player and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
							if c and (c.Position - part.Position).Magnitude < 40 then skip = true end
						end
					end
					if not skip then
						local dd = (part.Position - hrp.Position).Magnitude
						local maxd = tonumber(sec("Fruit")["Fruit Max Distance"]) or 0
						if (not bd or dd < bd) and (maxd <= 0 or dd <= maxd) then best, bd = part, dd end
					end
				end
			end
		end
		return best
	end
	local noFruitSince
	task.spawn(function()
		while gui.Parent do
			local fr = sec("Fruit")
			local want = fr["Teleport To Fruit"] or fr["Instant Collect Fruit (RISK)"] or fr["Auto Find Fruit"] or fr["Teleport To Fruit [ Hop Server ]"]
			local _, hrp = alive()
			if want and hrp then
				local part = findFruit(hrp, fr["Teleport To Fruit Natural Only"])
				if part then
					noFruitSince = nil
					local function stop()
						local f = sec("Fruit")
						return not part.Parent or not (f["Teleport To Fruit"] or f["Instant Collect Fruit (RISK)"] or f["Auto Find Fruit"] or f["Teleport To Fruit [ Hop Server ]"])
					end
					-- thử nhặt 1 trái quá 4 lần mà vẫn còn đó (đầy kho / không nhặt được): bỏ qua 60 giây, không kẹt mãi ở 1 trái
					local tr = fruitTries[part] or { n = 0 }
					tr.n = tr.n + 1
					if tr.n > 4 then tr.n, tr.skipUntil = 0, os.clock() + 60 end
					fruitTries[part] = tr
					if fr["Instant Collect Fruit (RISK)"] then
						hrp.CFrame = part.CFrame
					else
						RT.flyBusy = true
						pcall(flyTo, part.Position + Vector3.new(0, 3, 0), flySpeed(), stop, 40)
						RT.flyBusy = false
						if part.Parent then
							local _, h2 = alive()
							if h2 then h2.CFrame = part.CFrame end
						end
					end
					if part.Parent and type(firetouchinterest) == "function" then
						local _, h3 = alive()
						if h3 then pcall(firetouchinterest, h3, part, 0); pcall(firetouchinterest, h3, part, 1) end
					end
					task.wait(0.5)
				else
					noFruitSince = noFruitSince or os.clock()
					if (fr["Auto Find Fruit"] or fr["Teleport To Fruit [ Hop Server ]"]) and os.clock() - noFruitSince > 10 then
						noFruitSince = nil
						hopServer()
					end
				end
			else
				noFruitSince = nil
			end
			task.wait(0.5)
		end
	end)
	-- Cất trái vào kho / mua trái ngẫu nhiên
	local storeTried = {}
	local lastRandom = 0
	task.spawn(function()
		while gui.Parent do
			local fr = sec("Fruit")
			local r = remote()
			if r and fr["Auto Store Fruit"] and not sec("Fruit")["Auto Unstore Fruit"] then -- bật Unstore thì không Store (tránh cất rồi lại lấy ra liên tục)
				local ch = player.Character
				local bp = player:FindFirstChildOfClass("Backpack")
				for _, holder in ipairs({ bp, ch }) do
					if holder then
						for _, t in ipairs(holder:GetChildren()) do
							if t:IsA("Tool") and t.Name:find("Fruit") and os.clock() - (storeTried[t] or -99) > 30 then
								storeTried[t] = os.clock()
								local orig = t:GetAttribute("OriginalName") or t.Name
								local okS = pcall(function() return r:InvokeServer("StoreFruit", orig, t) end)
								if okS and RT.webhook then RT.webhook("Store Fruit", orig) end
							end
						end
					end
				end
			end
			local dataF = player:FindFirstChild("Data")
			local beliV = dataF and dataF:FindFirstChild("Beli")
			local enoughBeli = not (beliV and tonumber(beliV.Value) and tonumber(beliV.Value) < 25000) -- BẢN 20: không đủ Beli thì không quay
			if r and enoughBeli and fr["Random Devil Fruit"] and os.clock() - lastRandom > 20 then
				lastRandom = os.clock()
				local okR, res = pcall(function() return r:InvokeServer("Cousin", "Buy") end)
				if okR and RT.webhook then RT.webhook("Random Fruit", tostring(res)) end
			end
			task.wait(2)
		end
	end)

	-- ---------- Boss: Kill Boss / Kill All Boss / Elite Hunter (dùng chung engine farm: RT.bossMode) ----------
	local BOSSES = {
		"Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral",
		"Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy", "Fajita",
		"Don Swan", "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper",
		"Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma",
		"Dough King", "Cake Prince", "rip_indra", "Soul Reaper", "Deandre", "Diablo", "Urban", "Tyrant of the Skies",
	}
	local ELITE = { "Deandre", "Diablo", "Urban" }
	local function presentBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") then
				for _, n in ipairs(list) do
					if bossNameIs(mb.Name, n) then return mb.Name end
				end
			end
		end
	end
	RT.bossMode = function()
		local b = sec("Boss")
		if b["Auto Elite Hunter"] then
			local n = presentBoss(ELITE)
			if n then return { mobs = { n } } end
		end
		if b["Kill All Boss"] or b["Kill Boss"] then
			local n = presentBoss(BOSSES)
			if n then return { mobs = { n } } end
		end
	end
	-- Elite Hunter (chỉ Sea 3): chưa có nhiệm vụ thì bay tới NPC rồi xin nhiệm vụ; có nhiệm vụ rồi thì bay tới chỗ Elite
	-- (Deandre / Diablo / Urban) cho tới khi nó tải ra workspace.Enemies, sau đó RT.bossMode lo đánh.
	-- LỖI ĐÃ SỬA: Elite mới sinh nằm trong ReplicatedStorage cho tới khi người chơi lại gần; trước đây chỉ tìm trong workspace.Enemies
	-- nên nhân vật đứng chờ mãi, không bay tới và không đánh Elite.
	local lastEliteMsg
	local RepStorage = game:GetService("ReplicatedStorage")
	local function eliteAnywhere() -- Elite đang có trong server (kể cả chưa tải ra gần): tên + model
		for _, n in ipairs(ELITE) do
			local m = RepStorage:FindFirstChild(n)
			if m then return n, m end
		end
	end
	local function eliteQuestShown()
		local main = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("Main")
		local qf = main and main:FindFirstChild("Quest")
		if qf and qf.Visible then
			for _, d in ipairs(qf:GetDescendants()) do
				if d:IsA("TextLabel") then
					for _, n in ipairs(ELITE) do if d.Text:find(n, 1, true) then return true end end
				end
			end
		end
		return false
	end
	-- Bảng nhiệm vụ ẩn tạm (điện thoại): coi như còn nhiệm vụ thêm 90 giây sau lần thấy cuối nếu Elite vẫn còn trong server
	local eliteSeenAt = -1e9
	local function eliteActive()
		if eliteQuestShown() then eliteSeenAt = os.clock() return true end
		return os.clock() - eliteSeenAt < 90 and (presentBoss(ELITE) ~= nil or eliteAnywhere() ~= nil)
	end
	task.spawn(function()
		while gui.Parent do
			pcall(function()
				if not sec("Boss")["Auto Elite Hunter"] or ENV.HalloweenPid() ~= 7449423635 or presentBoss(ELITE) or RT.flyBusy then return end
				local _, hrp = alive()
				if eliteActive() then
					local ename, emodel = eliteAnywhere()
					local root = emodel and (emodel:FindFirstChild("HumanoidRootPart") or emodel.PrimaryPart)
					if root and hrp then
						RT.flyBusy = true
						pcall(flyTo, root.Position + Vector3.new(0, 30, 0), flySpeed(), function()
							return not sec("Boss")["Auto Elite Hunter"] or presentBoss(ELITE) ~= nil
						end, 60)
						RT.flyBusy = false
						if lastEliteMsg ~= "fly:" .. ename then
							lastEliteMsg = "fly:" .. ename
							notify("Elite Hunter", (isVI() and "Đang bay tới " or "Flying to ") .. ename)
						end
					end
					return -- có nhiệm vụ: bay tới Elite, hoặc chờ Elite xuất hiện
				end
				local npcs = workspace:FindFirstChild("NPCs")
				local npc = npcs and npcs:FindFirstChild("Elite Hunter")
				if npc and hrp then
					local okp, pv = pcall(function() return npc:GetPivot().Position end)
					if okp and (pv - hrp.Position).Magnitude > 40 then
						RT.flyBusy = true
						pcall(flyTo, pv + Vector3.new(0, 4, 0), flySpeed(), function() return not sec("Boss")["Auto Elite Hunter"] end, 60)
						RT.flyBusy = false
					end
				end
				local r = remote()
				if r then
					local ok2, res = pcall(function() return r:InvokeServer("EliteHunter") end)
					if ok2 and res ~= nil and tostring(res) ~= lastEliteMsg then
						lastEliteMsg = tostring(res)
						notify("Elite Hunter", lastEliteMsg)
					end
				end
			end)
			task.wait(8)
		end
	end)

	-- ---------- Farm: đổi server khi không có quái ----------
	task.spawn(function()
		while gui.Parent do
			if sec("Farm")["Hop Server When No Mob"] and RT.noSpawnAt and os.clock() - RT.noSpawnAt > 12 then
				RT.noSpawnAt = nil
				notify("Farm", "Hết quái, đang đổi server...")
				hopServer()
			end
			task.wait(2)
		end
	end)
end

-- ===== Bổ sung đợt 2: Melee, Sword (kiếm huyền thoại), Items (Bone), Race, Kitsune / Mirage / Tiền sử, Hop tìm boss, Webhook =====
-- Remote theo trí nhớ về Blox Fruits (chưa chạy thử trong game). Server từ chối (thiếu Beli, chưa đủ điều kiện) thì không có gì xảy ra.
do
	local HttpService = game:GetService("HttpService")
	local VIM = game:GetService("VirtualInputManager")
	local RT = ENV.HalloweenRT
	local startedAt = os.clock()
	local function sec(name) return cfg[name] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function inv(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				pcall(fn)
				task.wait(interval)
			end
		end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp end
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end

	-- ---------- Melee: tự mua võ khi bật (server tự từ chối nếu chưa đủ điều kiện / Beli) ----------
	local MELEE = {
		["Auto Death Step"] = "BuyDeathStep", ["Auto Dragon Talon"] = "BuyDragonTalon", ["Auto Electric Claw"] = "BuyElectricClaw",
		["Auto Godhuman"] = "BuyGodhuman", ["Auto Superhuman"] = "BuySuperhuman", ["Auto Sharkman Karate"] = "BuySharkmanKarate",
	}
	every(10, function()
		for flag, rem in pairs(MELEE) do
			if sec("Melee")[flag] then
				-- dùng chung đường mua của tab Cửa hàng: báo số Beli / ƒ cần có, nhiệm vụ của võ và kết quả (không báo lặp)
				if ENV.HalloweenShopSend then
					local okc, ok, bought, owned = pcall(ENV.HalloweenShopSend, { rem }, nil, true)
					if okc and ok and (bought or owned) and ENV.HalloweenEquipMelee then task.spawn(ENV.HalloweenEquipMelee, rem) end
				else inv(rem) end
			end
		end
	end)

	-- ---------- Sword: mua kiếm huyền thoại ở NPC (3 kiểu xoay vòng theo server) ----------
	every(15, function()
		if sec("Sword")["Auto Buy Legendary Sword"] then
			for i = 1, 3 do inv("LegendarySwordDealer", tostring(i)) end
		end
	end)

	-- ---------- Items: quay Bone ngẫu nhiên ----------
	every(3, function()
		if sec("Items")["Auto Random Bone"] or sec("Items")["Auto Trade Bone"] then
			-- BẢN 20: chỉ quay khi đủ 50 xương (mỗi lần quay tốn 50), không spam server khi thiếu
			local rr = remote()
			local okB, bones = false, nil
			if rr then okB, bones = pcall(function() return rr:InvokeServer("Bones", "Check") end) end
			if okB and tonumber(bones) and tonumber(bones) < 50 then return end
			inv("Bones", "Buy", 1, 1)
		end
	end)

	-- ---------- Race: lấy Cyborg / Ghoul, tự bật V3 (T) / V4 (Y) khi đầy năng lượng ----------
	every(15, function()
		local rc = sec("Race")
		if rc["Auto Get Cyborg"] then inv("CyborgTrainer", "Buy") end
		if rc["Auto Get Ghoul"] then inv("Ectoplasm", "Change", 4) end
	end)
	local function pressKey(name)
		local ok, kc = pcall(function() return Enum.KeyCode[name] end)
		if not ok or not kc then return end
		pcall(function()
			VIM:SendKeyEvent(true, kc, false, game)
			task.wait(0.1)
			VIM:SendKeyEvent(false, kc, false, game)
		end)
	end
	-- BẢN 29: bật V3 (T) / V4 (Y) tách riêng: đủ năng lượng thì thử V4 trước, không được (chưa có V4 / không bật) thì bật V3; thêm gọi remote ActivateAbility cho V3
	do
	local UIS = game:GetService("UserInputService")
	local function typing() return UIS:GetFocusedTextBox() ~= nil end
	local function fireAbility()
		pcall(function()
			local rs = game:GetService("ReplicatedStorage")
			local rem = rs:FindFirstChild("Remotes") and rs.Remotes:FindFirstChild("CommE")
			if rem then rem:FireServer("ActivateAbility") end
		end)
	end
	-- Điện thoại: bấm NÚT có sẵn trên màn hình game (không gửi phím). Tìm nút theo tên / chữ (v3, v4, hoặc chữ T / Y); không thấy nút thì dùng phím như cũ
	-- và ghi danh sách nút đang hiện ra file Halloween_RaceButtonDump.txt (tối đa 2 lần) để chỉnh lại cho đúng tên thật.
	local GuiService = game:GetService("GuiService")
	local function btnVisible(b)
		local o = b
		while o and o:IsA("GuiObject") do
			if not o.Visible then return false end
			o = o.Parent
		end
		local sg = b:FindFirstAncestorOfClass("ScreenGui")
		return sg == nil or sg.Enabled
	end
	local function labelText(b)
		local t = b:IsA("TextButton") and b.Text or ""
		if t == "" then
			for _, d in ipairs(b:GetDescendants()) do
				if d:IsA("TextLabel") and d.Text ~= "" then t = d.Text break end
		end
		end
		return t:lower():gsub("%s+", "")
	end
	local raceBtn, dumps = {}, 0
	local function dumpButtons(force)
		if dumps >= 2 and not force then return end
		dumps = dumps + 1
		pcall(function()
			local lines, n = { "Race buttons dump " .. os.date("%H:%M:%S") }, 0
			for _, d in ipairs(playerGui:GetDescendants()) do
				if n >= 120 then break end
				local nmL = d.Name:lower()
				local named = d:IsA("GuiObject") and not d:IsA("GuiButton") and (nmL:find("race", 1, true) or nmL:find("ability", 1, true) or nmL:find("transform", 1, true) or nmL:find("awaken", 1, true) or nmL:find("v3", 1, true) or nmL:find("v4", 1, true))
				if (d:IsA("GuiButton") or named) and btnVisible(d) then
					n = n + 1
					local img = d:IsA("ImageButton") and (" image=" .. tostring(d.Image)) or ""
					lines[#lines + 1] = d.ClassName .. " " .. d:GetFullName() .. " text=" .. tostring(labelText(d)) .. img .. " pos=" .. tostring(d.AbsolutePosition) .. " size=" .. tostring(d.AbsoluteSize)
				end
			end
			local txt = table.concat(lines, "\n")
			print(txt)
			if type(writefile) == "function" then writefile("Halloween_RaceButtonDump.txt", txt) end
			if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, "Race", "Không thấy nút V3/V4 trong game, đã ghi " .. n .. " nút vào Halloween_RaceButtonDump.txt - gửi file này để chỉnh lại", 6) end
		end)
	end
	local function findRaceButton(which)
		local c = raceBtn[which]
		if c and c.Parent and btnVisible(c) then return c end
		raceBtn[which] = nil
		local key, hint = which:lower(), (which == "V3" and "t" or "y")
		local best, bestScore = nil, 1
		for _, d in ipairs(playerGui:GetDescendants()) do
			if d:IsA("GuiObject") and (d:IsA("GuiButton") or d.Name:lower():find(key, 1, true)) and btnVisible(d) then
				local nm, tx = d.Name:lower(), labelText(d)
				local sc = 0
				if nm:find(key, 1, true) then sc = sc + 3 end
				if tx == key or tx:find(key, 1, true) then sc = sc + 2 end
				if tx == hint and (nm:find("race", 1, true) or nm:find("ability", 1, true) or nm:find("transform", 1, true) or nm:find("skill", 1, true)) then sc = sc + 2 end
				if sc > bestScore then best, bestScore = d, sc end
			end
		end
		if best then raceBtn[which] = best end
		return best
	end
	local function clickButton(b)
		if type(firesignal) == "function" then
			local ok1 = pcall(firesignal, b.MouseButton1Click)
			local ok2 = pcall(firesignal, b.Activated)
			if ok1 or ok2 then return true end
		end
		local ok = pcall(function()
			local p, sz = b.AbsolutePosition, b.AbsoluteSize
			local sg = b:FindFirstAncestorOfClass("ScreenGui")
			local inset = (sg and sg.IgnoreGuiInset) and Vector2.zero or GuiService:GetGuiInset()
			local x, y = p.X + sz.X / 2 + inset.X, p.Y + sz.Y / 2 + inset.Y
			VIM:SendMouseButtonEvent(x, y, 0, true, game, 0)
			task.wait(0.05)
			VIM:SendMouseButtonEvent(x, y, 0, false, game, 0)
		end)
		return ok
	end
	-- ghi danh sách nút trên màn hình 1 lần sau khi vào game (để biết tên thật của nút V3 / V4 trên điện thoại)
	task.spawn(function()
		task.wait(20)
		local rc0 = sec("Race")
		if (rc0["Auto Turn On V3"] or rc0["Auto Turn On V4"]) and not (findRaceButton("V3") and findRaceButton("V4")) then dumpButtons(true) end
	end)
	local function pressRace(which, keyName)
		local b = findRaceButton(which)
		if b and clickButton(b) then return true end
		dumpButtons()
		if not typing() then pressKey(keyName) end
		return false
	end
	local function fireV3()
		if pressRace("V3", "T") then return end -- bấm được nút thì thôi; không có nút mới dùng phím + remote như cũ
		fireAbility()
	end
	-- BẢN 31: sửa không bật được V3 / V4: kiểm tra mỗi 1 giây, V4 gửi cả phím Y lẫn remote ActivateAbility, chống spam 3 giây, không gõ phím khi đang gõ chat
	local lastRaceTry, raceRetry = 0, 1
	local v4Miss, v4NextTry = 0, 0
	-- đang bật V3 / V4? (RaceTransformed có thể luôn tồn tại dạng BoolValue = false khi chưa bật)
	local function raceOn(ch)
		local rt = ch:FindFirstChild("RaceTransformed")
		if not rt then return false end
		if rt:IsA("BoolValue") then return rt.Value == true end
		return true
	end
	every(1, function()
		local rc = sec("Race")
		local wantV3, wantV4, forced = rc["Auto Turn On V3"], rc["Auto Turn On V4"], sec("Mirage")["Turn On Race"]
		if not (wantV3 or wantV4 or forced) then return end
		local ch = alive()
		if not ch then return end
		local e = ch:FindFirstChild("RaceEnergy")
		local ev = e and tonumber(e.Value)
		if not ev or ev < 0.98 then raceRetry = 1 return end -- chưa đủ nộ: chờ
		if os.clock() - lastRaceTry < raceRetry then return end
		lastRaceTry = os.clock()
		if forced then
			fireV3(); task.wait(0.6)
			pressRace("V4", "Y")
			return
		end
		if raceOn(ch) then return end -- đang bật rồi
		-- đã bật được = nộ tụt xuống hoặc nhân vật vào trạng thái biến hình
		local function worked()
			local v = tonumber(e.Value)
			return (not e.Parent) or (v and v < 0.9) or raceOn(ch)
		end
		-- mỗi chu kỳ chỉ thử MỘT thứ (không bấm Y rồi T liền nhau). V4 thử không được 2 lần liên tiếp (chưa có V4 / còn hồi chiêu)
		-- thì chuyển sang V3, và 60 giây sau mới thử V4 lại. V4 chỉ nhấn phím Y; remote ActivateAbility chỉ dùng cho V3.
		local useV4 = wantV4 and (not wantV3 or v4Miss < 2 or os.clock() > v4NextTry)
		if useV4 then
			pressRace("V4", "Y")
			task.wait(1.0)
			if worked() then v4Miss = 0; raceRetry = 1 return end
			v4Miss = v4Miss + 1
			if v4Miss >= 2 then v4NextTry = os.clock() + 60 end
		elseif wantV3 then
			fireV3()
			task.wait(1.0)
			if worked() then raceRetry = 1 return end
		end
		raceRetry = 4 -- đủ nộ mà chưa bật được (còn hồi chiêu): 4 giây thử lại, hết hồi là tự bật
	end)
	end

	-- ---------- Tìm đảo / boss theo từng server ----------
	local function flyTo(pos, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 200, 100, 200)
		while os.clock() - t0 < (timeout or 40) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
			local _, hrp = alive()
			if not hrp then return false end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 6 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end
	-- ---------- Bay đến chỗ an toàn khi có vật phẩm ----------
	-- Khi trong người có Fist of Darkness / God's Chalice / Sweet Chalice: dừng farm, bay lên cao 400 stud rồi đứng yên (BodyVelocity = 0)
	-- cho tới khi vật phẩm không còn (dùng hết / mất). Tắt công tắc thì thả xuống bình thường.
	local SAFE_ITEMS = { "Fist of Darkness", "God's Chalice", "Sweet Chalice" }
	local safeHold, safeVel
	local function carryingSafeItem()
		for _, holder in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if holder then for _, n in ipairs(SAFE_ITEMS) do if holder:FindFirstChild(n) then return true end end end
		end
		return false
	end
	local function releaseSafe()
		if safeVel then safeVel:Destroy(); safeVel = nil end
		if safeHold then safeHold = false; RT.flyBusy = false end
	end
	every(2, function()
		if not sec("Movement")["Tween Safe if have Items"] or not carryingSafeItem() then releaseSafe() return end
		local _, hrp = alive()
		if not hrp then return end
		if not safeHold then
			safeHold = true
			RT.flyBusy = true -- engine farm đứng yên trong lúc bay
			flyTo(hrp.Position + Vector3.new(0, 400, 0), 25)
		end
		if not (safeVel and safeVel.Parent) then
			safeVel = Instance.new("BodyVelocity")
			safeVel.Velocity = Vector3.zero
			safeVel.MaxForce = Vector3.new(1e9, 1e9, 1e9)
			safeVel.Parent = hrp
		end
	end)

	-- ---------- Auto Saber (Sea 1) ----------
	-- Remote theo script công khai (chưa kiểm chứng trong game): CommF_ "ProQuestProgress" + SickMan / GetCup / FillCup / RichSon / PlaceRelic.
	-- Làm các bước: Sick Man (ly nước) -> Rich Man -> đánh Mob Leader -> nhận Relic -> đặt Relic -> đánh Saber Expert.
	-- CHƯA làm: bước nút ở Jungle và đuốc sa mạc (phải xong từ trước), và đứng dưới nhũ băng để đổ đầy ly (FillCup chỉ gọi remote, cần đứng đúng chỗ).
	local function npcPos(name)
		for _, parent in ipairs({ workspace:FindFirstChild("NPCs"), ReplicatedStorage:FindFirstChild("NPCs") }) do
			local m = parent and parent:FindFirstChild(name)
			if m then
				local ok, pv = pcall(function() return m:GetPivot().Position end)
				if ok then return pv end
			end
		end
	end
	local function hasTool(name)
		local ch, bp = player.Character, player:FindFirstChildOfClass("Backpack")
		return (ch and ch:FindFirstChild(name)) or (bp and bp:FindFirstChild(name))
	end
	local function equipByName(name)
		local t = hasTool(name)
		local hum = alive()
		if t and hum then hum:EquipTool(t) end
	end
	local saberBusy = false
	every(3, function()
		RT.saberTarget = nil
		if not sec("Sword")["Auto Saber"] or saberBusy or hasTool("Saber") then return end
		local r = remote()
		if not r then return end
		saberBusy = true
		local function q(...)
			local a = table.pack(...)
			local ok, res = pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
			return ok and res or nil
		end
		pcall(function()
			local en = workspace:FindFirstChild("Enemies")
			if en and en:FindFirstChild("Saber Expert") then RT.saberTarget = "Saber Expert" return end
			local sick = q("ProQuestProgress", "SickMan")
			if sick ~= 0 then
				if not hasTool("Cup") then q("ProQuestProgress", "GetCup") end
				equipByName("Cup")
				local cup = player.Character and player.Character:FindFirstChild("Cup")
				if cup then q("ProQuestProgress", "FillCup", cup) end
				local pos = npcPos("Sick Man")
				if pos then flyTo(pos + Vector3.new(0, 3, 4), 40) end
				q("ProQuestProgress", "SickMan")
				return
			end
			local rich = q("ProQuestProgress", "RichSon")
			if rich == nil then
				local pos = npcPos("Rich Man")
				if pos then flyTo(pos + Vector3.new(0, 3, 4), 40) end
				q("ProQuestProgress", "RichSon") -- nhận nhiệm vụ
			elseif rich == 0 then
				RT.saberTarget = "Mob Leader" -- engine farm tự bay tới và đánh (RT.bossMode ở cuối file)
			elseif rich == 1 then
				q("ProQuestProgress", "RichSon") -- nhận Relic
				equipByName("Relic")
				flyTo(Vector3.new(-1404.9, 30, 3.8), 40) -- chỗ đặt Relic ở Jungle (toạ độ lấy từ script công khai)
				q("ProQuestProgress", "PlaceRelic")
			end
		end)
		saberBusy = false
	end)

	local function findIsland(needles)
		local w = workspace:FindFirstChild("_WorldOrigin")
		local loc = w and w:FindFirstChild("Locations")
		local map = workspace:FindFirstChild("Map")
		for _, parent in ipairs({ loc, map }) do
			if parent then
				for _, c in ipairs(parent:GetChildren()) do
					local n = c.Name:lower()
					for _, nd in ipairs(needles) do
						if n:find(nd, 1, true) then
							if c:IsA("BasePart") then return c.Position end
							local ok, pv = pcall(function() return c:GetPivot().Position end)
							if ok then return pv end
						end
					end
				end
			end
		end
	end
	local function hop() if RT.hopServer then RT.hopServer() end end
	local visited = {}
	local ISLANDS = {
		{ tab = "Kitsune", tp = "Teleport To Kitsune Island", find = { "Hop Server Kitsune Island", "Auto Find Kitsune Island" }, needles = { "kitsune" }, label = "Kitsune" },
		{ tab = "Mirage", tp = "Teleport To Mirage", find = { "Auto Find Mirage" }, needles = { "mirage", "mystic" }, label = "Mirage" },
		{ tab = "Prehistoric", tp = nil, find = { "Auto Find Prehistoric Island" }, needles = { "prehistoric" }, label = "Đảo Tiền Sử" },
	}
	every(3, function()
		for _, isl in ipairs(ISLANDS) do
			local s = sec(isl.tab)
			local wantFind = false
			for _, k in ipairs(isl.find) do if s[k] then wantFind = true end end
			local wantTp = (isl.tp and s[isl.tp]) or wantFind
			if wantTp or wantFind then
				local pos = findIsland(isl.needles)
				if pos then
					if os.clock() - (visited[isl.label] or -999) > 90 then
						visited[isl.label] = os.clock()
						notify("Tìm đảo", isl.label .. " đã xuất hiện, đang bay tới.")
						RT.flyBusy = true -- engine farm đứng yên trong lúc bay tới đảo (tránh 2 luồng giằng nhau)
						pcall(flyTo, pos + Vector3.new(0, isl.tab == "Mirage" and (tonumber(sec("Mirage")["Mirage Fly Height"]) or 80) or 80, 0), 60)
						RT.flyBusy = false
					end
				elseif wantFind and os.clock() - startedAt > 12 then
					notify("Tìm đảo", "Chưa có " .. isl.label .. ", đổi server...")
					hop()
				end
			end
		end
	end)

	-- Hop tìm boss: đổi server tới khi có boss; có mặt thì RT.bossMode lo đánh
	local HOPBOSS = {
		["Hop Find Darkbeard"] = { "Darkbeard" }, ["Hop Find Dough King"] = { "Dough King" },
		["Hop Farm Soul Reaper"] = { "Soul Reaper" }, ["Hop Farm Elite Indra"] = { "rip_indra" },
		["Hop Server Elite Hunter"] = { "Deandre", "Diablo", "Urban" },
		["Hop Server Find Boss"] = { "Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan",
			"Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy",
			"Fajita", "Don Swan", "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper",
			"Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma", "Cake Prince", "Dough King",
			"rip_indra", "Soul Reaper", "Tyrant of the Skies" },
	}
	local function presentBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") then
				for _, n in ipairs(list) do
					if bossNameIs(mb.Name, n) then return mb.Name end
				end
			end
		end
	end
	local prevBoss = RT.bossMode
	RT.bossMode = function()
		local m = prevBoss and prevBoss()
		if m then return m end
		for flag, list in pairs(HOPBOSS) do
			if sec("Hop")[flag] then
				local n = presentBoss(list)
				if n then return { mobs = { n } } end
			end
		end
	end
	every(4, function()
		if os.clock() - startedAt < 15 then return end
		for flag, list in pairs(HOPBOSS) do
			if sec("Hop")[flag] and not presentBoss(list) then
				notify("Hop", "Chưa thấy boss, đổi server...")
				hop()
				return
			end
		end
	end)

	-- ---------- Webhook Discord ----------
	local function post(title, desc)
		local wh = sec("Webhook")
		local url = wh["Fruit Webhook URL"]
		if type(url) ~= "string" or url == "" then return end
		local req = (type(request) == "function" and request) or (type(http_request) == "function" and http_request)
		if not req then return end
		local body = HttpService:JSONEncode({
			content = wh["Ping Discord"] and "@everyone" or nil,
			embeds = { { title = title, description = desc, color = 16750848 } },
		})
		pcall(req, { Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = body })
	end
	RT.webhook = function(kind, detail)
		if sec("Webhook")["Webhook " .. kind] then
			task.spawn(post, kind, tostring(detail) .. "\n" .. player.Name .. "\nJobId: " .. game.JobId)
		end
	end
	local seenFruit, wasUp = {}, {}
	every(2, function()
		if sec("Webhook")["Webhook Find Fruit"] then
			for _, o in ipairs(workspace:GetChildren()) do
				if (o:IsA("Tool") or o:IsA("Model")) and o.Name:find("Fruit") and not seenFruit[o] then
					seenFruit[o] = true
					RT.webhook("Find Fruit", o.Name)
				end
			end
		end
		for _, e in ipairs({ { "Find Mirage", { "mirage", "mystic" } }, { "Find Prehistoric Island", { "prehistoric" } } }) do
			local up = findIsland(e[2]) ~= nil
			if up and not wasUp[e[1]] then RT.webhook(e[1], e[1] .. " đã xuất hiện") end
			wasUp[e[1]] = up
		end
	end)
end

-- ===== Bổ sung đợt 3: Fruit (săn shop, lấy trái từ kho), Haki màu, Boat (mua, tốc độ, bay) =====
-- Remote theo trí nhớ (chưa chạy thử trong game). Mọi lệnh gửi lên server đều có pcall, sai tên thì không có gì xảy ra.
do
	local RT = ENV.HalloweenRT
	local function sec(name) return cfg[name] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function call(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				local ok, err = pcall(fn)
				if not ok and ENV.HalloweenDebug then warn("[Halloween]", err) end
				task.wait(interval)
			end
		end)
	end
	local function beli()
		local d = player:FindFirstChild("Data")
		local b = d and d:FindFirstChild("Beli")
		return b and tonumber(b.Value) or 0
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end

	-- ---------- Fruit: săn trái trong shop (giá tối đa lấy từ ô "Fruit Price", để trống = không giới hạn) ----------
	local lastBuy = {}
	every(20, function()
		local fr = sec("Fruit")
		if not fr["Buy Blox Fruit Sniper Shop"] then return end
		local ok, list = call("GetFruits")
		if not ok or type(list) ~= "table" then return end
		local maxPrice = tonumber((tostring(fr["Fruit Price"] or ""):gsub("[^%d]", ""))) or math.huge
		for _, f in pairs(list) do
			if type(f) == "table" and f.OnSale and f.Name and tonumber(f.Price) then
				local price = tonumber(f.Price)
				if price <= maxPrice and price <= beli() and os.clock() - (lastBuy[f.Name] or -999) > 60 then
					lastBuy[f.Name] = os.clock()
					local ok2 = call("PurchaseRawFruit", f.Name, false)
					if ok2 then notify("Fruit", "Thử mua " .. tostring(f.Name) .. " (" .. tostring(price) .. ")") end
				end
			end
		end
	end)
	-- Lấy trái trong kho ra (lần lượt từng trái)
	every(5, function()
		if not sec("Fruit")["Auto Unstore Fruit"] then return end
		for _, holder in ipairs({ player:FindFirstChildOfClass("Backpack"), player.Character }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.Name:find("Fruit") then return end -- đang cầm / có sẵn 1 trái: chưa lấy thêm
				end
			end
		end
		local ok, inv = call("getInventoryFruits")
		if not ok or type(inv) ~= "table" then return end
		for _, f in pairs(inv) do
			local name = type(f) == "table" and (f.Name or f.name) or (type(f) == "string" and f)
			if name then
				call("LoadFruit", name)
				return
			end
		end
	end)

	-- ---------- Haki: mua màu Haki ngẫu nhiên ----------
	every(20, function()
		if sec("Haki")["Auto Buy Haki Color"] then call("ColorsDealer", "2") end
	end)

	-- ---------- Boat ----------
	local function myBoat()
		local boats = workspace:FindFirstChild("Boats")
		if not boats then return nil end
		for _, b in ipairs(boats:GetChildren()) do
			local o = b:FindFirstChild("Owner")
			if o and (o.Value == player or o.Value == player.Name) then return b end
		end
	end
	every(10, function()
		local bt = sec("Boat")
		if bt["Auto Buy Boat Beast Hunter"] and not myBoat() then
			call("BuyBoat", "BeastHunter")
		end
	end)
	local function seatedBoat()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local seat = hum and hum.SeatPart
		if seat and seat:IsA("VehicleSeat") then
			return seat, seat:FindFirstAncestorOfClass("Model")
		end
	end
	local baseY
	task.spawn(function()
		while gui.Parent do
			local bt = sec("Boat")
			local seat, boat = seatedBoat()
			if seat and boat then
				if bt["Change Speed Boat"] then
					seat.MaxSpeed = math.clamp(tonumber(bt["Value Speed Boat"]) or 200, 10, 1000)
				end
				if bt["Fly Boat"] then
					local dt = RunService.Heartbeat:Wait()
					local pv = boat:GetPivot()
					baseY = baseY or pv.Position.Y
					local speed = math.clamp(tonumber(bt["Value Speed Fly Boat"]) or 250, 10, 1000)
					local height = tonumber(bt["Fly Height"]) or 100
					local fwd = pv.LookVector * Vector3.new(1, 0, 1)
					local pos = pv.Position
					if fwd.Magnitude > 0.01 then pos = pos + fwd.Unit * (seat.ThrottleFloat or 0) * speed * math.min(dt, 0.1) end
					pos = Vector3.new(pos.X, baseY + height, pos.Z)
					local rot = pv - pv.Position
					rot = rot * CFrame.Angles(0, -(seat.SteerFloat or 0) * dt * 1.2, 0)
					pcall(function() boat:PivotTo(CFrame.new(pos) * rot) end)
					seat.AssemblyLinearVelocity = Vector3.zero
				else
					baseY = nil
					task.wait(0.2)
				end
			else
				baseY = nil
				task.wait(0.5)
			end
		end
	end)
end

-- ===== Raid: mua chip → bấm nút khởi động → bay qua từng đảo và đánh quái (dùng chung engine farm, kiểu Aura) =====
-- Tên chip ghi ở ô "Raid Chip": Flame, Ice, Quake, Light, Dark, String, Rumble, Magma, Human: Buddha, Sand, Bird: Phoenix, Dough.
-- Đường dẫn nút khởi động, tên đảo (Island 1-5) và remote theo trí nhớ, chưa chạy thử trong game.
do
	local RT = ENV.HalloweenRT
	local function sec(name) return cfg[name] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hum.Health > 0 and hrp then return ch, hrp end
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end
	local function raidWanted()
		local r = sec("Raid")
		return r["Auto Raid"] or r["Auto Multi Raid"] or r["Auto Castle Raid"]
	end
	local function raidActive()
		local main = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("Main")
		local t = main and main:FindFirstChild("Timer")
		if t and t.Visible then return true end
		local w = workspace:FindFirstChild("_WorldOrigin")
		local loc = w and w:FindFirstChild("Locations")
		return loc ~= nil and loc:FindFirstChild("Island 1") ~= nil
	end
	local function hasChip()
		for _, holder in ipairs({ player:FindFirstChildOfClass("Backpack"), player.Character }) do
			if holder and holder:FindFirstChild("Special Microchip") then return true end
		end
		return false
	end
	local function flyTo(pos, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 200, 100, 200)
		RT.flyBusy = true
		local ok, res = pcall(function()
			while os.clock() - t0 < (timeout or 30) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
				local _, hrp = alive()
				if not hrp then return false end
				local delta = pos - hrp.Position
				if delta.Magnitude <= 6 then return true end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			return false
		end)
		RT.flyBusy = false
		return ok and res or false
	end
	local summonCD
	local function findSummonButton()
		if summonCD and summonCD.Parent then return summonCD end
		local map = workspace:FindFirstChild("Map")
		if not map then return nil end
		for _, d in ipairs(map:GetDescendants()) do
			if d:IsA("ClickDetector") and d:FindFirstAncestor("RaidSummon") or (d:IsA("ClickDetector") and d:FindFirstAncestor("RaidSummon2")) then
				summonCD = d
				return d
			end
		end
	end
	local function island(i)
		local w = workspace:FindFirstChild("_WorldOrigin")
		local loc = w and w:FindFirstChild("Locations")
		local p = loc and loc:FindFirstChild("Island " .. i)
		return p and p:IsA("BasePart") and p.Position or nil
	end
	local function enemiesNear(pos, range)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return false end
		for _, mb in ipairs(en:GetChildren()) do
			local h, r = mb:FindFirstChildOfClass("Humanoid"), mb:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - pos).Magnitude <= range then return true end
		end
		return false
	end

	local idx, lastEnemySeen, inRaid = 1, os.clock(), false
	RT.raidMode = function()
		if raidWanted() and inRaid then return { aura = true } end
	end
	task.spawn(function()
		local lastBuy, lastStart = -999, -999
		while gui.Parent do
			local ok, err = pcall(function()
				if not raidWanted() then inRaid = false; return end
				local _, hrp = alive()
				if not hrp then return end
				local active = raidActive()
				if not active then
					inRaid, idx = false, 1
					-- chưa vào raid: mua chip rồi bấm nút khởi động
					if not hasChip() and os.clock() - lastBuy > 15 then
						lastBuy = os.clock()
						local r, chip = remote(), tostring(sec("Raid")["Raid Chip"] or "Flame")
						if r and chip ~= "Chưa có trái Raid" then pcall(function() r:InvokeServer("RaidsNpc", "Select", chip) end) end
						notify("Raid", "Mua chip " .. chip)
						task.wait(1.5)
					end
					local r = sec("Raid")
					if hasChip() and (r["Auto Start Raid"] or r["Auto Raid"] or r["Auto Multi Raid"] or r["Auto Castle Raid"]) and os.clock() - lastStart > 20 then
						local cd = findSummonButton()
						local part = cd and cd.Parent
						if part and part:IsA("BasePart") then
							lastStart = os.clock()
							flyTo(part.Position + Vector3.new(0, 4, 0), 40)
							if type(fireclickdetector) == "function" then pcall(fireclickdetector, cd) end
							notify("Raid", "Đã bấm nút khởi động Raid")
							task.wait(3)
						else
							lastStart = os.clock() - 10
							notify("Raid", "Không thấy nút khởi động Raid ở sea này (hoặc đứng quá xa để map tải)")
						end
					end
				else
					inRaid = true
					-- trong raid: đứng ở đảo hiện tại đánh hết quái, hết quái thì sang đảo kế
					local pos = island(idx)
					if pos then
						if enemiesNear(hrp.Position, 350) then
							lastEnemySeen = os.clock()
						elseif os.clock() - lastEnemySeen > 4 then
							if (hrp.Position - pos).Magnitude > 200 then
								RT.resetSpot = true
								flyTo(pos + Vector3.new(0, 40, 0), 40)
								lastEnemySeen = os.clock()
							elseif idx < 5 then
								idx = idx + 1
								RT.resetSpot = true
								lastEnemySeen = os.clock()
							end
						end
					end
				end
			end)
			if not ok and ENV.HalloweenDebug then warn("[Halloween Raid]", err) end
			task.wait(1)
		end
	end)
end

-- ===== Du hành nhanh (v13): cổng dịch chuyển Sea 3 + Home Teleport =====
-- Remote "requestEntrance" / "SetSpawnPoint" và toạ độ cổng viết theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game.
-- Cổng nào không dịch chuyển được (nhân vật không dịch > 300 stud) sẽ bị bỏ qua 2 phút rồi tự quay về bay thường.
-- Muốn dùng toạ độ riêng: đặt ENV.HalloweenGates = { { name = "...", pos = Vector3.new(x, y, z) }, ... } trước khi chạy script.
do
	local RT = ENV.HalloweenRT
	local SEA3 = ENV.HalloweenPid() == 7449423635
	local MIN_GAIN = 800 -- chỉ dùng cổng / Home khi tiết kiệm ít nhất chừng này stud so với bay thẳng

	local GATES = ENV.HalloweenGates or {
		{ name = "Port Town",       pos = Vector3.new(-290, 6, 5343) },
		{ name = "Haunted Castle",  pos = Vector3.new(-9515, 142, 5535) },
		{ name = "Castle on Sea",   pos = Vector3.new(-5075, 314, -3150) },
		{ name = "Great Tree",      pos = Vector3.new(2681, 1682, -7190) },
		{ name = "Floating Turtle", pos = Vector3.new(-12463, 375, -7523) },
		{ name = "Hydra Island",    pos = Vector3.new(5661, 1013, -335) },
	}

	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function mv() return cfg.Movement or {} end
	local function note(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 4) end end

	local failedUntil = {}   -- [tên cổng] = os.clock() tới khi thử lại
	local homePos            -- vị trí đã đặt SetSpawnPoint (điểm "nhà")
	local lastSet = -1e9
	local homeFailUntil, homeBad = 0, 0
	local homeBtnBad, homeBtnFails = false, 0
	local busy = false

	-- Đặt điểm hồi sinh tại chỗ đang đứng
	local function setHome()
		local _, hrp = alive()
		local r = remote()
		if not hrp or not r then return false end
		lastSet = os.clock()
		local ok = pcall(function() r:InvokeServer("SetSpawnPoint") end)
		if ok then homePos = hrp.Position end
		return ok
	end

	-- Cổng: gọi requestEntrance, coi là thành công nếu nhân vật bị dịch đi xa
	local function tryGate(g)
		local _, hrp = alive()
		local r = remote()
		if not hrp or not r then return false end
		local before = hrp.Position
		task.spawn(function() pcall(function() r:InvokeServer("requestEntrance", g.pos) end) end)
		local t0 = os.clock()
		while os.clock() - t0 < 2.5 do
			task.wait(0.1)
			local _, h = alive()
			if not h then return false end
			if (h.Position - before).Magnitude > 300 then
				task.wait(0.4) -- chờ map tải quanh điểm đến
				return true
			end
		end
		failedUntil[g.name] = os.clock() + 30
		return false
	end

	-- BẢN 32: Use Home Point = dùng nút về nhà mặc định của game (remote TeleportToSpawn, chưa chạy thử): nhanh hơn reset; hỏng 2 lần thì bỏ trong phiên này
	local function tryHomeButton()
		local _, hrp = alive()
		local r = remote()
		if not hrp or not r then return false end
		local before = hrp.Position
		task.spawn(function() pcall(function() r:InvokeServer("TeleportToSpawn") end) end)
		local t0 = os.clock()
		while os.clock() - t0 < 4 do
			task.wait(0.15)
			local _, h = alive()
			if not h then return false end
			if (h.Position - before).Magnitude > 300 then task.wait(0.5) return true end
		end
		homeBtnFails = homeBtnFails + 1
		if homeBtnFails >= 2 then homeBtnBad = true end
		return false
	end

	-- Reset Character: reset nhân vật để hồi sinh tại điểm nhà (khu vực gần mục tiêu nhất đã đặt)
	local function tryHome()
		local _, hrp, hum = alive()
		if not hum then return false end
		local before, target = hrp.Position, homePos
		hum.Health = 0
		local newHrp
		local t0 = os.clock()
		repeat
			task.wait(0.25)
			local _, h = alive()
			if h and h ~= hrp then newHrp = h end
		until newHrp or os.clock() - t0 > 15
		if not newHrp then homeFailUntil = os.clock() + 120; return false end
		task.wait(0.6)
		local landed = newHrp.Position
		if (landed - before).Magnitude < 300 or (target and (landed - target).Magnitude > 800) then
			-- hồi sinh không đúng điểm nhà: bỏ điểm này, quá 2 lần thì tắt Home Teleport cho phiên này
			homePos = nil
			homeBad = homeBad + 1
			homeFailUntil = os.clock() + (homeBad >= 2 and 1e9 or 120)
			return false
		end
		return true
	end

	-- Trả true nếu đã dịch chuyển (bên gọi tính lại quãng đường từ vị trí mới)
	function RT.portalTravel(goal)
		local m = mv()
		if busy or m["Allow Fast Teleport"] == false then return false end
		if (cfg["Setting Farm"] or {})["Auto Farm Portal Sea 3"] == false then return false end
		local _, hrp = alive()
		if not hrp then return false end
		local direct = (goal - hrp.Position).Magnitude
		if direct < MIN_GAIN then return false end
		local now = os.clock()
		local kind, gate, left = nil, nil, direct - MIN_GAIN
		if SEA3 and m["Use Portal"] then
			for _, g in ipairs(GATES) do
				local d = (goal - g.pos).Magnitude
				if d < left and (failedUntil[g.name] or 0) < now then kind, gate, left = "portal", g, d end
			end
		end
		if (m["Use Home Point"] or m["Reset Character"] ~= false) and homePos and now > homeFailUntil then
			local d = (goal - homePos).Magnitude
			if d < left then kind, gate, left = "home", nil, d end
		end
		if not kind then return false end
		busy = true
		local ok = false
		local good, err = pcall(function()
			if kind == "portal" then ok = tryGate(gate)
			else
				if m["Use Home Point"] and not homeBtnBad then ok = tryHomeButton() end
				if not ok and m["Reset Character"] ~= false then ok = tryHome() end
				if not ok then homeFailUntil = math.max(homeFailUntil, os.clock() + 60) end
			end
		end)
		busy = false
		if not good and ENV.HalloweenDebug then warn("[Halloween Travel]", err) end
		if ok then
			RT.portalDoneAt = os.clock()
			RT.resetSpot = true -- vừa dịch chuyển: chọn lại điểm đứng / đường bay từ vị trí mới
			note("Di chuyển", kind == "portal" and ("Dùng cổng: " .. gate.name) or "Dùng Home Point / Reset")
		end
		return ok
	end

	-- Đụng cổng ngoài ý muốn khi đang farm (bị hất đi xa > 600 stud trong 0.3 giây mà không phải do script dùng cổng / Home):
	-- huỷ chuyến bay cũ, chọn lại điểm đứng; chỗ farm xa thì vòng farm tự dùng cổng (portalTravel) để quay lại, vd boss Tyrant ở đảo Hydra.
	task.spawn(function()
		local last
		while gui.Parent do
			task.wait(0.3)
			pcall(function()
				local _, hrp = alive()
				if not hrp then last = nil return end
				if last and not busy and RT.farmNeed and not mv()["Teleport Y"] and (hrp.Position - last).Magnitude > 600
					and os.clock() - (RT.portalDoneAt or -1e9) > 3 then
					RT.stopStamp = os.clock()
					RT.flyBusy, RT.resetSpot = false, true
					note("Cổng", "Bị dịch chuyển ngoài ý muốn, tính lại đường tới chỗ farm")
				end
				last = hrp.Position
			end)
		end
	end)

	-- Tự đặt điểm nhà khi đã đánh quái liên tục ở một chỗ (để Home Teleport có đích gần nơi farm)
	task.spawn(function()
		local since
		while gui.Parent do
			task.wait(2)
			pcall(function()
				local m = mv()
				if not ((m["Use Home Point"] or m["Reset Character"] ~= false) and m["Home Teleport Auto Set Spawn"] ~= false and m["Allow Fast Teleport"] ~= false) then since = nil return end
				local _, hrp = alive()
				if not hrp or not RT.farmNeed then since = nil return end
				since = since or os.clock()
				if os.clock() - since > 15 and os.clock() - lastSet > 120 and (not homePos or (hrp.Position - homePos).Magnitude > 400) then
					setHome()
				end
			end)
		end
	end)

	-- Teleport Y: nâng nhân vật lên cao "Distance Teleport Y" stud (neo lại để không rơi), tắt thì trả về chỗ cũ
	local liftBack
	local function applyLift()
		local _, hrp = alive()
		if not hrp then return end
		local m = mv()
		if m["Teleport Y"] then
			liftBack = liftBack or hrp.CFrame
			hrp.Anchored = true
			hrp.CFrame = liftBack + Vector3.new(0, math.clamp(tonumber(m["Distance Teleport Y"]) or 800, 10, 5000), 0)
		elseif liftBack then
			hrp.CFrame = liftBack
			hrp.Anchored = false
			hrp.AssemblyLinearVelocity = Vector3.zero
			liftBack = nil
		end
	end
	Hooks["Teleport Y"] = applyLift
	Hooks["Distance Teleport Y"] = function() if liftBack then applyLift() end end
end

-- ===== Triệu hồi boss trong Farm + tự qua Sea theo level (v13) =====
-- Remote, toạ độ bàn thờ và tên vật phẩm theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game: sai thì server bỏ qua / không có boss xuất hiện.
-- Vòng triệu hồi chỉ chạy khi bật "Summon ..." ở tab Boss; boss xuất hiện thì RT.bossMode tự đánh.
do
	local RT = ENV.HalloweenRT
	local function sec(n) return cfg[n] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function inv(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function notify(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 5) end end
	local function findTool(name)
		for _, holder in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.Name == name then return t end
				end
			end
		end
	end
	local function bossPresent(enemy)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and bossNameIs(mb.Name, enemy) then return mb.Name end
		end
	end

	local SEA = { [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 }
	local curSea = SEA[ENV.HalloweenPid()]
	local BOSS = {
		["Dough King"]  = { enemy = "Dough King",  item = "Sweet Chalice",   sea = 3, call = { "CakePrinceSpawner" }, spot = Vector3.new(-2077, 252, -12373), sumKey = "Summon Dough King",     atkKey = "Attack Dough King" },
		["Cake Prince"] = { enemy = "Cake Prince", sea = 3, noItem = true, calls = { { "CakePrinceSpawner", true } }, sumKey = "Summon Cake Prince", atkKey = "Attack Cake Prince" }, -- Katakuri: gọi khi đã đủ quái (server tự từ chối nếu chưa đủ)
		["Darkbeard"]   = { enemy = "Darkbeard",   item = "Fist of Darkness", sea = 2, spot = Vector3.new(3780, 22, -3500),   sumKey = "Summon Darkbeard",      atkKey = "Attack Darkbeard" },
		["Soul Reaper"] = { enemy = "Soul Reaper", item = "Hallow Essence",   sea = 3, spot = Vector3.new(-9515, 142, 5535),  sumKey = "Summon Soul Reaper",    atkKey = "Attack Soul Reaper" },
		["Rip Indra"]   = { enemy = "rip_indra",   item = "God's Chalice",    sea = 3, spot = Vector3.new(-5556, 313, -2970), sumKey = "Auto Summon Rip Indra", atkKey = "Attack Rip Indra" },
		-- Order (Law, Sea 2): không cần vật phẩm hay bàn thờ, mua Microchip (1) rồi khởi động (2) bằng remote BlackbeardReward
		["Order"]       = { enemy = "Order",       sea = 2, noItem = true, calls = { { "BlackbeardReward", "Microchip", "1" }, { "BlackbeardReward", "Microchip", "2" } }, sumKey = "Summon Law", atkKey = "Attack Law" },
	}

	local function lawOn(b) return b["Auto Farm Law Boss"] or (cfg.Raid or {})["Auto Buy Chip and Attack Law"] end
	local function isSelected(b, name, d) local sel = b["Select Boss"]; return sel == name or sel == d.enemy end
	local function methodIs(name) -- đang chọn kiểu farm riêng cho boss này (Farm Dough King) và đã bấm Start Farm
		local f = cfg.Farm or {}
		return f["Start Farm"] and f["Select Method Farm"] == "Farm " .. name
	end
	local function farmingBoss(name) -- BẢN 20: chỉ tự triệu hồi khi đang bấm Bắt đầu farm đúng kiểu
		local f = cfg.Farm or {}
		if not f["Start Farm"] then return false end
		if name == "Cake Prince" then return f["Select Method Farm"] == "Farm Katakuri" and not f["Ignore Summon and Attack Katakuri"] end
		return false
	end
	local function wantSummon(name, d, b)
		if farmingBoss(name) then return true end
		if methodIs(name) then return true end
		-- Đang farm boss (Kill Boss / Kill All Boss): tự triệu hồi khi đủ điều kiện = đúng Sea + có sẵn vật phẩm triệu hồi trong túi.
		-- Order (Law) tốn ƒ để mua Microchip nên không tự gọi kiểu này (bật "Summon Law" nếu muốn).
		if (b["Kill All Boss"] or b["Kill Boss"]) and not d.noItem and d.sea == curSea and findTool(d.item) then return true end
		if b[d.sumKey] then return true end
		if b["Select Boss"] ~= "Off" and isSelected(b, name, d) then return true end
		return name == "Order" and lawOn(b) == true
	end
	local function wantAttack(name, d, b)
		if farmingBoss(name) then return true end
		if methodIs(name) then return true end
		if b[d.atkKey] then return true end
		if b["Select Boss"] ~= "Off" and isSelected(b, name, d) then return true end
		if name == "Order" and lawOn(b) then return true end
		return name == "Rip Indra" and b["Farm Elite Indra"] == true
	end

	local function flyTo(pos, stop, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
		if RT.portalTravel then pcall(RT.portalTravel, pos) end
		while os.clock() - t0 < (timeout or 40) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
			local _, hrp = alive()
			if not hrp or (stop and stop()) then return false end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 6 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end

	-- Tìm bàn thờ / bệ gần điểm đến rồi kích hoạt (ProximityPrompt, ClickDetector hoặc chạm)
	local ALTAR_WORDS = { "altar", "pedestal", "summon", "chalice", "throne", "spawner" }
	local function activateNear(pos, tool)
		local _, hrp = alive()
		if not hrp then return end
		local root = workspace:FindFirstChild("Map") or workspace
		local hits = 0
		for _, d in ipairs(root:GetDescendants()) do
			if hits >= 8 then break end
			local part = d:IsA("BasePart") and d or ((d:IsA("ProximityPrompt") or d:IsA("ClickDetector")) and d.Parent)
			if part and part:IsA("BasePart") and (part.Position - pos).Magnitude < 150 then
				local nm = (part.Name .. " " .. (part.Parent and part.Parent.Name or "")):lower()
				for _, w in ipairs(ALTAR_WORDS) do
					if nm:find(w, 1, true) then
						hits = hits + 1
						if d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d)
						elseif d:IsA("ClickDetector") and type(fireclickdetector) == "function" then pcall(fireclickdetector, d)
						elseif d:IsA("BasePart") and type(firetouchinterest) == "function" then pcall(firetouchinterest, hrp, d, 0); pcall(firetouchinterest, hrp, d, 1) end
						break
					end
				end
			end
		end
		if tool then pcall(function() tool:Activate() end) end
		return hits
	end

	local lastTry, fails, summonInfo, summonLock = {}, {}, {}, false
	local function summonInner(name, d)
		if d.sea ~= curSea then return end
		if bossPresent(d.enemy) or os.clock() - (lastTry[name] or -1e9) < 30 then return end
		if d.noItem then -- boss gọi thẳng bằng remote (Order / Law)
			lastTry[name] = os.clock()
			for _, c in ipairs(d.calls or {}) do inv(table.unpack(c)); task.wait(1) end
			local t0 = os.clock()
			while os.clock() - t0 < 6 and not bossPresent(d.enemy) do task.wait(0.5) end
			if bossPresent(d.enemy) then notify("Triệu hồi", "Đã gọi " .. name) end
			return
		end
		local tool = findTool(d.item)
		if not tool then
			if os.clock() - (lastTry[name .. "!"] or -1e9) > 60 then lastTry[name .. "!"] = os.clock(); notify("Triệu hồi", "Thiếu vật phẩm: " .. d.item) end
			return
		end
		lastTry[name] = os.clock()
		RT.bossSummoning = true
		pcall(function()
			if d.call then inv(table.unpack(d.call)) task.wait(3) end -- thử gọi thẳng remote trước
			if bossPresent(d.enemy) then return end
			local _, _, hum = alive()
			if not hum then return end
			hum:EquipTool(tool)
			if flyTo(d.spot, function() return bossPresent(d.enemy) ~= nil end, 45) then
				task.wait(0.5)
				local hits = activateNear(d.spot, findTool(d.item) or tool)
				local t0 = os.clock()
				while os.clock() - t0 < 8 and not bossPresent(d.enemy) do task.wait(0.5) end
				if not bossPresent(d.enemy) then summonInfo[name] = "đã tới điểm triệu hồi, tìm thấy " .. tostring(hits) .. " vật thể bàn thờ nhưng boss chưa ra" end
			else
				summonInfo[name] = "chưa bay tới được điểm triệu hồi (bị huỷ / hết giờ)"
			end
		end)
		RT.bossSummoning = false
		local _, _, hum = alive()
		if hum then pcall(function() hum:UnequipTools() end) end
		if bossPresent(d.enemy) then notify("Triệu hồi", "Đã gọi " .. name) end
	end
	-- Vỏ bọc: mỗi lần chỉ 1 boss được gọi (vòng tự động và nút bấm không chạy chồng); thất bại thì giãn cách 30 / 60 / 120 / 240 giây
	-- (boss gọi bằng remote như Cake Prince / Order giữ 30 giây); báo rõ lý do; luôn trả lại cờ bossSummoning dù lỗi.
	local function summon(name, d)
		if summonLock or d.sea ~= curSea then return end
		if bossPresent(d.enemy) then fails[name] = 0 return end
		local cool = d.noItem and 30 or 30 * 2 ^ math.min(fails[name] or 0, 3)
		if os.clock() - (lastTry[name] or -1e9) < cool then return end
		local before = lastTry[name]
		summonInfo[name] = nil
		summonLock = true
		local okS, errS = pcall(summonInner, name, d)
		summonLock = false
		RT.bossSummoning = false
		if lastTry[name] == before then return end -- chưa thật sự thử (thiếu vật phẩm...): không tính là thất bại
		if bossPresent(d.enemy) then
			fails[name] = 0
		else
			fails[name] = (fails[name] or 0) + 1
			local why = okS and (summonInfo[name] or "boss chưa ra (chưa đủ điều kiện hoặc server từ chối)") or ("lỗi: " .. tostring(errS))
			notify("Triệu hồi", name .. ": " .. why .. " - thử lại sau " .. math.floor(d.noItem and 30 or 30 * 2 ^ math.min(fails[name], 3)) .. " giây")
		end
	end

	task.spawn(function()
		while gui.Parent do
			pcall(function()
				local b = sec("Boss")
				for name, d in pairs(BOSS) do
					if wantSummon(name, d, b) then summon(name, d) end
				end
			end)
			task.wait(2)
		end
	end)

	-- Đánh boss đã triệu hồi (dùng engine farm: thêm vào chuỗi RT.bossMode)
	local prev = RT.bossMode
	RT.bossMode = function()
		local r = prev and prev()
		if r then return r end
		local b = sec("Boss")
		for name, d in pairs(BOSS) do
			local want = wantAttack(name, d, b) or ((RT.manualBoss or {})[name] or 0) > os.clock()
			if want then
				local n = bossPresent(d.enemy)
				if n then return { mobs = { n } } end
			end
		end
	end

	-- NÚT "Triệu hồi boss": bấm 1 lần, thử gọi mọi boss gọi được ở sea hiện tại (có vật phẩm / gọi thẳng bằng remote), boss ra thì RT.bossMode tự đánh
	RT.manualBoss = RT.manualBoss or {}
	ENV.HalloweenSummonNow = function()
		if RT.summonNowBusy then return end
		RT.summonNowBusy = true
		pcall(function()
			local tried = 0
			for name, d in pairs(BOSS) do
				if d.sea == curSea and name ~= "Order" and (d.noItem or findTool(d.item)) then -- Order (Law) tốn ƒ nên không gọi bằng nút
					tried = tried + 1
					RT.manualBoss[name] = os.clock() + 900
					if bossPresent(d.enemy) then
						notify("Triệu hồi", name .. " đã có sẵn, đang đánh")
					else
						lastTry[name] = nil
						summon(name, d)
						if not bossPresent(d.enemy) then
							RT.manualBoss[name] = nil
							notify("Triệu hồi", "Chưa gọi được " .. name .. " (chưa đủ điều kiện hoặc sai sea)")
						end
					end
				end
			end
			if tried == 0 then notify("Triệu hồi", "Không có boss nào gọi được ở sea này (thiếu vật phẩm triệu hồi)") end
		end)
		RT.summonNowBusy = false
	end

	-- Tự qua Sea theo level bằng cổng Sea (TravelDressrosa / TravelZou)
	local lastTravel = -1e9
	task.spawn(function()
		while gui.Parent do
			pcall(function()
				if true or not curSea or os.clock() - lastTravel < 60 then return end
				local d = player:FindFirstChild("Data")
				local lv = d and d:FindFirstChild("Level") and tonumber(d.Level.Value) or 1
				local want = (lv >= 1500 and 3) or (lv >= 700 and 2) or 1
				if want > curSea then
					lastTravel = os.clock()
					notify("Sea", "Đủ level, thử qua Sea " .. want)
					inv(want == 3 and "TravelZou" or "TravelDressrosa")
				end
			end)
			task.wait(5)
		end
	end)
end

-- ===== BẢN 22: Tyrant of the Skies - đủ 4 mắt tượng đại bàng đỏ thì tự bay tới đập bình để gọi boss ra =====
-- Cách gọi trong game: giết quái ở Tiki Outpost cho 4 mắt tượng đại bàng sáng đỏ, rồi đập các bình đất quanh khu tượng (khoảng 3 lượt) thì Tyrant xuất hiện.
-- Tên tượng / mắt / bình viết theo suy đoán (tìm theo tên chứa eye / vase / pot / urn / jar), CHƯA thử trong game; script báo số tìm được mỗi 30 giây để chỉnh lại.
do
	local RT = ENV.HalloweenRT
	local lastNote, lastScan, cache = -1e9, -1e9, { eyes = 0, red = 0, vases = {} }
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function notify(m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, "Tyrant", m, 5) end end
	local function tyrantOut()
		local en = workspace:FindFirstChild("Enemies")
		if not en then return false end
		for _, m in ipairs(en:GetChildren()) do
			local nm = m.Name:lower()
			local h = m:FindFirstChildOfClass("Humanoid")
			if nm:find("tyrant of the skies", 1, true) and not nm:find("eye", 1, true) and h and h.Health > 0 then return true end
		end
		return false
	end
	local function isVase(nm)
		nm = nm:lower()
		if nm:find("spot", 1, true) or nm:find("potion", 1, true) then return false end
		return nm:find("vase", 1, true) or nm:find("%f[%a]pot%f[%A]") or nm:find("%f[%a]urn%f[%A]") or nm:find("%f[%a]jar%f[%A]") or nm:find("pottery", 1, true)
	end
	local function scan()
		if os.clock() - lastScan < 6 then return cache end
		lastScan = os.clock()
		local map = workspace:FindFirstChild("Map")
		local root = map
		if map then for _, c in ipairs(map:GetChildren()) do if c.Name:lower():find("tiki", 1, true) then root = c break end end end
		local eyes, red, vases, seen = 0, 0, {}, {}
		local eyePos
		if root then
			for _, d in ipairs(root:GetDescendants()) do
				if d:IsA("BasePart") then
					local nm = d.Name:lower()
					local pn = d.Parent and d.Parent.Name:lower() or ""
					if nm:find("eye", 1, true) and (pn:find("eagle", 1, true) or pn:find("falcon", 1, true) or pn:find("bird", 1, true) or pn:find("statue", 1, true) or pn:find("tyrant", 1, true) or nm:find("eagle", 1, true)) then
						eyes = eyes + 1
						eyePos = eyePos or d.Position
						local c = d.Color
						if c.R > 0.6 and c.G < 0.35 and c.B < 0.35 then red = red + 1 end
					elseif isVase(d.Name) or (d.Parent and d.Parent:IsA("Model") and isVase(d.Parent.Name)) then
						local k = math.floor(d.Position.X / 4) .. "," .. math.floor(d.Position.Y / 4) .. "," .. math.floor(d.Position.Z / 4)
						if not seen[k] and d.Transparency < 1 then seen[k] = true; vases[#vases + 1] = d end
					end
				end
			end
		end
		-- chỉ lấy bình gần tượng (khu boss), không đập bình trang trí chỗ khác
		if eyePos then
			local near = {}
			for _, v in ipairs(vases) do if (v.Position - eyePos).Magnitude <= 350 then near[#near + 1] = v end end
			vases = near
		end
		cache = { eyes = eyes, red = red, vases = vases }
		return cache
	end
	local function flyTo(pos)
		local t0 = os.clock()
		local _, hrp = alive()
		if not hrp then return false end
		local speed = math.min(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 200)
		local rot = hrp.CFrame - hrp.CFrame.Position
		local cruise = math.max(hrp.Position.Y, pos.Y) + 60
		local legs = { Vector3.new(hrp.Position.X, cruise, hrp.Position.Z), Vector3.new(pos.X, cruise, pos.Z), pos }
		for _, target in ipairs(legs) do
			while os.clock() - t0 < 60 and (RT.stopStamp or 0) < t0 do -- nút Dừng bay / tắt Farm huỷ được chuyến bay này
				local _, h = alive()
				if not h then return false end
				hrp = h
				local delta = target - hrp.Position
				if delta.Magnitude <= 3 then break end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.05))) * rot
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			local _, hEnd = alive()
			if not hEnd or (target - hEnd.Position).Magnitude > 8 then return false end -- chưa tới nơi (hết giờ / bị huỷ): không đập bình
		end
		return true
	end
	local okNet, Net = pcall(function() return game:GetService("ReplicatedStorage"):WaitForChild("Modules", 3):WaitForChild("Net", 3) end)
	local regAttack = okNet and Net and Net:FindFirstChild("RE/RegisterAttack")
	local regHit = okNet and Net and Net:FindFirstChild("RE/RegisterHit")
	local function swingAt(part)
		local ch, hrp, hum = alive()
		if not hrp then return end
		local tool = ch:FindFirstChildOfClass("Tool")
		if not tool then
			for _, t in ipairs(player.Backpack:GetChildren()) do
				if t:IsA("Tool") and (t.ToolTip == "Melee" or t.ToolTip == "Sword") then tool = t break end
			end
			if tool then pcall(function() hum:EquipTool(tool) end) end
		end
		hrp.CFrame = CFrame.lookAt(hrp.Position, Vector3.new(part.Position.X, hrp.Position.Y, part.Position.Z))
		hrp.AssemblyLinearVelocity = Vector3.zero
		local t0 = os.clock()
		while os.clock() - t0 < 1.4 and part.Parent and part.Transparency < 1 and not tyrantOut() do
			if tool then pcall(function() tool:Activate() end) end
			if regAttack then pcall(function() regAttack:FireServer(0) end) end
			if regHit then pcall(function() regHit:FireServer(part, { { part.Parent, part } }) end) end
			task.wait(0.12)
		end
	end
	-- BẢN 38: chẩn đoán. Tên tượng / mắt / bình trong code là đoán; nếu quét không thấy mắt hoặc bình thì ghi danh sách tên vật thể gần giống
	-- (mắt, bình, tượng, đại bàng, pháo...) ra file Halloween_TyrantDump.txt (và in ra console) để chỉnh lại cho đúng tên thật. Tối đa 3 lần / phiên, cách nhau 120 giây.
	local dumps, lastDump = 0, -1e9
	local function dumpNames()
		if dumps >= 3 or os.clock() - lastDump < 120 then return end
		dumps, lastDump = dumps + 1, os.clock()
		pcall(function()
			local map = workspace:FindFirstChild("Map")
			local root = map
			if map then for _, c in ipairs(map:GetChildren()) do if c.Name:lower():find("tiki", 1, true) then root = c break end end end
			local lines, n = { "Tyrant dump " .. os.date("%H:%M:%S") .. " | root=" .. (root and root:GetFullName() or "nil") }, 0
			local _, hrp = alive()
			if hrp then lines[#lines + 1] = "player pos = " .. tostring(hrp.Position) end
			if root then
				for _, d in ipairs(root:GetDescendants()) do
					if n >= 150 then break end
					if d:IsA("BasePart") or d:IsA("Model") then
						local nm = d.Name:lower()
						if nm:find("eye", 1, true) or nm:find("vase", 1, true) or nm:find("pot", 1, true) or nm:find("urn", 1, true) or nm:find("jar", 1, true)
							or nm:find("statue", 1, true) or nm:find("eagle", 1, true) or nm:find("tyrant", 1, true) or nm:find("cannon", 1, true) then
							n = n + 1
							local extra = ""
							if d:IsA("BasePart") then extra = " pos=" .. tostring(d.Position) .. " color=" .. tostring(d.Color) .. " transp=" .. tostring(d.Transparency) end
							lines[#lines + 1] = d.ClassName .. " " .. d:GetFullName() .. extra
						end
					end
				end
			end
			lines[#lines + 1] = "found " .. n .. " candidates"
			local txt = table.concat(lines, "\n")
			print(txt)
			if type(writefile) == "function" then writefile("Halloween_TyrantDump.txt", txt) end
			notify("Không thấy mắt/bình theo tên đoán. Đã ghi " .. n .. " tên vật thể vào Halloween_TyrantDump.txt (workspace executor) - gửi file này để chỉnh lại")
		end)
	end
	local busy, busySince = false, 0
	-- Chống kẹt: đập bình quá 150 giây (lỗi / bay mãi) thì trả lại quyền điều khiển cho engine Farm
	task.spawn(function()
		while gui.Parent do
			task.wait(5)
			if busy and os.clock() - busySince > 150 then busy = false; RT.flyBusy = false; RT.resetSpot = true end
		end
	end)
	task.spawn(function()
		while gui.Parent do
			local okT = pcall(function()
				local f = cfg.Farm or {}
				if os.clock() < (RT.tyrantCoolUntil or 0) then return end -- vừa đập bình xong mà Tyrant chưa ra: nghỉ, không gọi lặp
				if not (f["Start Farm"] and f["Select Method Farm"] == "Farm Tyrant of the Skies") or f["Ignore Summon and Attack Tyrant of the sky"] then return end
				if (ENV.HalloweenPid and ENV.HalloweenPid() ~= 7449423635) or tyrantOut() or busy or RT.flyBusy then return end
				local info = scan()
				if info.eyes == 0 or #info.vases == 0 then dumpNames() end
				if os.clock() - lastNote > 30 and (info.eyes > 0 or #info.vases > 0) then
					lastNote = os.clock()
					notify(("Tượng: %d/%d mắt đỏ | Bình tìm thấy: %d"):format(info.red, info.eyes, #info.vases))
				end
				local ready = (info.eyes >= 4 and info.red >= 4) or f["Tyrant Force Break Vases"] == true
				if not ready or #info.vases == 0 then return end
				busy, RT.flyBusy, busySince = true, true, os.clock()
				local t0 = os.clock()
				local startVases = #info.vases
				notify("Đủ 4 mắt: bay lên đập bình gọi Tyrant (" .. startVases .. " bình)")
				for round = 1, 3 do -- bình phải đập khoảng 3 lượt
					if tyrantOut() or not (cfg.Farm or {})["Start Farm"] or os.clock() - t0 > 120 or (RT.stopStamp or 0) >= t0 then break end
					local list = scan().vases
					table.sort(list, function(a, b)
						local _, h = alive()
						if not h then return false end
						return (a.Position - h.Position).Magnitude < (b.Position - h.Position).Magnitude
					end)
					for _, v in ipairs(list) do
						if tyrantOut() or not (cfg.Farm or {})["Start Farm"] then break end
						if v.Parent and v.Transparency < 1 then
							if flyTo(v.Position + Vector3.new(0, 5, 0)) then swingAt(v) end
						end
					end
					lastScan = -1e9
					task.wait(1)
					notify(("Lượt %d xong: còn %d bình (lúc đầu %d)"):format(round, #scan().vases, startVases)) -- xác nhận bình có bị phá không
				end
				RT.flyBusy, busy = false, false
				RT.resetSpot = true
				if tyrantOut() then
					notify("Tyrant of the Skies đã xuất hiện: chuyển sang đánh boss")
				else
					RT.tyrantCoolUntil = os.clock() + 60 -- chưa thấy boss: nghỉ 60 giây (farm quái tiếp) rồi mới thử lại
					notify("Đã đập bình nhưng Tyrant chưa ra, thử lại sau 60 giây")
				end
			end)
			if not okT and busy then RT.flyBusy, busy = false, false end -- lỗi giữa chừng: trả lại quyền cho engine farm
			task.wait(3)
		end
	end)
end

-- ===== v19: cấu hình Boss / Fruit / Leviathan / Mirage + Auto Pirate Raid =====
-- Boss: Auto Awakened Bosses (Farm Repeatedly / Farm Once, hop), Kill Selected Boss.
-- Fruit: Auto Awake Fruit. Leviathan: Auto Find / Auto Attack / Gate / Frozen Dimension. Mirage: Blue Gear.
-- Raid: Auto Pirate Raid. Triệu hồi boss (Order / Law, chọn boss) nằm ở khối "Triệu hồi boss" phía trên.
-- Remote, tên object, toạ độ viết theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game (giống các khối trên).
-- Sai tên thì không có gì xảy ra. Bật ENV.HalloweenDebug = true để xem lỗi trong console.
do
	local VIM = game:GetService("VirtualInputManager")
	local VU = game:GetService("VirtualUser")
	local RT = ENV.HalloweenRT
	local startedAt = os.clock()
	local SEA = { [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 }
	local curSea = SEA[ENV.HalloweenPid()]

	local function sec(n) return cfg[n] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function inv(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function notify(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 5) end end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				local ok, err = pcall(fn)
				if not ok and ENV.HalloweenDebug then warn("[Halloween v19]", err) end
				task.wait(interval)
			end
		end)
	end
	local function hop() if RT.hopServer then RT.hopServer() end end

	-- Bay thẳng tới vị trí (xuyên vật cản). Trong lúc bay engine farm đứng yên (RT.flyBusy)
	local function fly(pos, stop, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 200, 100, 200)
		if RT.portalTravel then pcall(RT.portalTravel, pos) end
		RT.flyBusy = true
		local ok, res = pcall(function()
			while os.clock() - t0 < (timeout or 40) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
				local _, hrp = alive()
				if not hrp or (stop and stop()) then return false end
				local delta = pos - hrp.Position
				if delta.Magnitude <= 6 then return true end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			return false
		end)
		RT.flyBusy = false
		return ok and res or false
	end

	local function presentBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") then
				for _, n in ipairs(list) do
					if bossNameIs(mb.Name, n) then return mb.Name end
				end
			end
		end
	end

	-- ---------- Boss: Auto Awakened Bosses + Kill Selected Boss ----------
	-- Danh sách boss "thức tỉnh" theo trí nhớ, sửa bằng ENV.HalloweenAwakenedBosses = { "Tên 1", "Tên 2" } trước khi chạy script.
	local AWAKENED = ENV.HalloweenAwakenedBosses or { "Awakened Ice Admiral", "Tide Keeper", "Order", "Darkbeard" }
	local ALIAS = { ["Rip Indra"] = "rip_indra" } -- tên hiển thị trong ô chọn -> tên thật trong workspace.Enemies
	local awDone, awSeen, awNone = false, false, nil
	local function awReset() awDone, awSeen, awNone = false, false, nil end
	Hooks["Auto Awakened Bosses"] = awReset
	Hooks["Awakened Boss Mode"] = awReset

	local prevBoss = RT.bossMode
	RT.bossMode = function()
		local m = prevBoss and prevBoss()
		if m then return m end
		local b = sec("Boss")
		if b["Auto Awakened Bosses"] and not awDone then
			local n = presentBoss(AWAKENED)
			if n then return { mobs = { n } } end
		end
		local fm = cfg.Farm or {}
		if b["Select Boss"] ~= "Off" then -- đã chọn boss: boss xuất hiện là chuyển sang đánh
			local sel = tostring(b["Select Boss"] or "")
			local n = presentBoss({ ALIAS[sel] or sel })
			if n then return { mobs = { n } } end
		end
	end

	every(2, function()
		local b = sec("Boss")
		if not b["Auto Awakened Bosses"] then awSeen, awNone = false, nil return end
		if presentBoss(AWAKENED) then awSeen, awNone = true, nil return end
		if awSeen then -- vừa đánh xong boss
			awSeen = false
			if b["Awakened Boss Mode"] == "Farm Once" then
				awDone = true
				notify("Boss", "Đã đánh xong boss thức tỉnh (Farm Once). Tắt rồi bật lại công tắc để chạy tiếp.")
			end
		end
		if not awDone then
			awNone = awNone or os.clock()
			if b["Awakened Boss Hop"] and os.clock() - startedAt > 15 and os.clock() - awNone > 12 then
				notify("Boss", "Chưa thấy boss thức tỉnh, đổi server...")
				hop()
			end
		end
	end)

	-- ---------- Fruit: Auto Awake Fruit (NPC thức tỉnh trái, server tự từ chối nếu chưa đủ điều kiện) ----------
	every(30, function()
		if sec("Fruit")["Auto Awake Fruit"] then
			inv("Awakener", "Check")
			inv("Awakener", "Awaken")
		end
	end)

	-- ---------- Tìm đối tượng trong map theo tên (tìm sâu, có nhớ kết quả) ----------
	local function norm(s) return (tostring(s):lower():gsub("[%s_%-%.]", "")) end
	local cacheObj = {}
	local function findDeep(label, needles)
		local c = cacheObj[label]
		if c and c.Parent then return c end
		local roots = { workspace:FindFirstChild("Map"), workspace:FindFirstChild("_WorldOrigin"), workspace:FindFirstChild("SeaEvents") }
		for _, root in ipairs(roots) do
			if root then
				for _, d in ipairs(root:GetDescendants()) do
					if d:IsA("BasePart") or d:IsA("Model") then
						local n = norm(d.Name)
						for _, nd in ipairs(needles) do
							if n:find(nd, 1, true) then cacheObj[label] = d return d end
						end
					end
				end
			end
		end
	end
	local function posOf(o)
		if o:IsA("BasePart") then return o.Position end
		local ok, pv = pcall(function() return o:GetPivot().Position end)
		if ok then return pv end
	end

	-- Mirage (Blue Gear) + Leviathan (Frozen Dimension, Gate): công tắc bật thì bay tới đối tượng
	local GOTO = {
		{ sec = "Mirage", key = "Teleport To Blue Gear", needles = { "bluegear" }, fallback = { "gear" }, label = "Blue Gear" },
		{ sec = "Mirage", key = "Teleport Acient Clock", needles = { "ancientclock", "acientclock", "clock" }, label = "Ancient Clock" },
		{ sec = "Leviathan", key = "Teleport Frozen Dimension", needles = { "frozendimension", "frozen" }, label = "Frozen Dimension" },
		{ sec = "Leviathan", key = "Auto Find Leviathan Gate", needles = { "leviathangate", "levigate" }, label = "Leviathan Gate", hop = true },
		{ sec = "Leviathan", key = "Auto Open Leviathan Gate", needles = { "leviathangate", "levigate" }, label = "Leviathan Gate (mở)", activate = true },
	}
	local function activateAround(pos) -- bấm ProximityPrompt / ClickDetector trong 60 stud quanh cổng
		local map = workspace:FindFirstChild("Map")
		if not map then return end
		local n = 0
		for _, d in ipairs(map:GetDescendants()) do
			if n >= 6 then break end
			if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then
				local part = d.Parent
				if part and part:IsA("BasePart") and (part.Position - pos).Magnitude < 60 then
					n = n + 1
					if d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d)
					elseif d:IsA("ClickDetector") and type(fireclickdetector) == "function" then pcall(fireclickdetector, d) end
				end
			end
		end
	end
	local lastGo, lastMiss = {}, {}
	every(5, function()
		for _, g in ipairs(GOTO) do
			if sec(g.sec)[g.key] then
				local o = findDeep(g.label, g.needles) or (g.fallback and findDeep(g.label .. "2", g.fallback))
				local pos = o and posOf(o)
				if pos then
					if os.clock() - (lastGo[g.label] or -1e9) > 60 then
						lastGo[g.label] = os.clock()
						notify("Dịch chuyển", "Đang bay tới " .. g.label)
						local arrived = fly(pos + Vector3.new(0, 30, 0), function() return not sec(g.sec)[g.key] end, 60)
						if arrived and g.activate then
							task.wait(0.5)
							activateAround(pos)
						end
					end
				else
					if os.clock() - (lastMiss[g.label] or -1e9) > 40 then
						lastMiss[g.label] = os.clock()
						notify("Dịch chuyển", "Chưa thấy " .. g.label .. " ở server này")
					end
					if g.hop and os.clock() - startedAt > 15 then hop() end
				end
			end
		end
	end)

	-- Nhìn trăng: camera xoay về hướng mặt trăng khi bật "Look At Moon" (tab Sự kiện biển > Đảo > Mirage)
	track(RunService.RenderStepped:Connect(function()
		if not gui.Parent or not sec("Mirage")["Look At Moon"] then return end
		local cam = workspace.CurrentCamera
		if not cam then return end
		local ok, dir = pcall(function() return game:GetService("Lighting"):GetMoonDirection() end)
		if ok and typeof(dir) == "Vector3" and dir.Magnitude > 0 then
			local pos = cam.CFrame.Position
			cam.CFrame = CFrame.lookAt(pos, pos + dir)
		end
	end))

	-- ---------- Leviathan: tìm, đánh ----------
	-- Leviathan nằm trong workspace.SeaBeasts (không nằm trong Enemies) nên không dùng engine farm,
	-- mà tự bay lên trên đầu nó, cầm vũ khí đang chọn ở "Select Weapon" rồi đánh thường (kỹ năng chỉ dùng khi bật "Use Skills + M1").
	local function leviathan()
		local sb = workspace:FindFirstChild("SeaBeasts")
		if not sb then return nil end
		for _, m in ipairs(sb:GetChildren()) do
			if m.Name:lower():find("leviathan", 1, true) then
				local h = m:FindFirstChildWhichIsA("Humanoid", true)
				if not h or h.Health > 0 then
					local part = m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
					if part then return m, part end
				end
			end
		end
	end

	local noLevAt, levSeen, lastLevFly = nil, false, -1e9
	every(3, function()
		local lv = sec("Leviathan")
		local m, part = leviathan()
		if m and not levSeen and RT.webhook then RT.webhook("Find Leviathan", "Leviathan đã xuất hiện") end
		local justGone = levSeen and not m
		levSeen = m ~= nil
		if not lv["Auto Find Leviathan"] then noLevAt = nil return end
		if justGone and lv["Multi Find Leviathan"] then -- Multi: đánh xong thì sang server khác ngay, không chờ
			notify("Leviathan", "Xong 1 con, đổi server tìm tiếp...")
			hop()
			return
		end
		if m then
			noLevAt = nil
			if not lv["Auto Attack Leviathan"] and os.clock() - lastLevFly > 90 then
				lastLevFly = os.clock()
				notify("Leviathan", "Đã thấy Leviathan, đang bay tới")
				fly(part.Position + Vector3.new(0, math.clamp(tonumber(lv["Leviathan Fly Height"]) or 60, 20, 200), 0), function() return not sec("Leviathan")["Auto Find Leviathan"] end, 60)
			end
			return
		end
		noLevAt = noLevAt or os.clock()
		if os.clock() - startedAt > 15 and os.clock() - noLevAt > 12 then
			notify("Leviathan", "Chưa có Leviathan, đổi server...")
			hop()
		end
	end)

	local function pressKey(name)
		local ok, kc = pcall(function() return Enum.KeyCode[name] end)
		if not ok or not kc then return end
		pcall(function()
			VIM:SendKeyEvent(true, kc, false, game)
			task.wait(0.06)
			VIM:SendKeyEvent(false, kc, false, game)
		end)
	end
	local SKILL_KEY = { Melee = "Select Skills Melee", ["Blox Fruit"] = "Select Skills Blox Fruit", Sword = "Select Skills Sword", Gun = "Select Skills Gun" }
	local function matchTool(t, want) -- want = "name:chữ" (tìm theo tên tool) hoặc loại vũ khí (ToolTip)
		if want:sub(1, 5) == "name:" then return t.Name:lower():find(want:sub(6), 1, true) ~= nil end
		return t.ToolTip == want
	end
	task.spawn(function()
		local active, equipped = false, nil
		local lastClick, lastSkill, si = 0, 0, 0
		while gui.Parent do
			local lv = sec("Leviathan")
			local m, part
			if lv["Auto Attack Leviathan"] then m, part = leviathan() end
			local ch, hrp, hum = alive()
			if m and part and hrp and hum then
				local sf = sec("Setting Farm")
				local want = (lv["Use DragonStorm Leviathan"] and "name:dragonstorm") or (lv["Use Click M1 Skull Guitar Leviathan"] and "name:skull guitar")
					or (lv["Use Click M1 Fruit Leviathan"] and "Blox Fruit") or (sf["Select Weapon"] or "Melee")
				local target = part.Position + Vector3.new(0, math.clamp(tonumber(lv["Leviathan Fly Height"]) or 60, 20, 200), 0)
				if (hrp.Position - target).Magnitude > 250 then
					fly(target, function() return not sec("Leviathan")["Auto Attack Leviathan"] end, 60)
				else
					active = true
					RT.flyBusy = true -- engine farm đứng yên, không kéo nhân vật đi chỗ khác
					pcall(function()
						hrp.CFrame = CFrame.lookAt(target, part.Position)
						hrp.AssemblyLinearVelocity = Vector3.zero
					end)
					local held = ch:FindFirstChildOfClass("Tool")
					if not (held and matchTool(held, want)) then
						local bp = player:FindFirstChildOfClass("Backpack")
						if bp then
							for _, t in ipairs(bp:GetChildren()) do
								if t:IsA("Tool") and matchTool(t, want) then
									pcall(function() hum:EquipTool(t) end)
									equipped = t
									break
								end
							end
						end
						held = ch:FindFirstChildOfClass("Tool")
					end
					if held and matchTool(held, want) then
						local now = os.clock()
						if now - lastClick > 0.03 then
							lastClick = now
							if (sf["M1 No Click"] ~= false) and RT.m1Hit then
								RT.m1Hit(held, 80) -- M1 không click chuột ảo
							else
								pcall(function() held:Activate() end)
							end
						end
						if sf["Use Skills + M1"] and now - lastSkill > 0.4 then
							local set = sec("Skills")[SKILL_KEY[want] or ""] or {}
							local keys = {}
							for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do if set[k] then keys[#keys + 1] = k end end
							if #keys > 0 then
								lastSkill = now
								si = si % #keys + 1
								task.spawn(pressKey, keys[si])
							end
						end
					end
				end
				RunService.Heartbeat:Wait()
			else
				if active then -- Leviathan hết / tắt công tắc: trả quyền cho engine farm, cất vũ khí do mình cầm
					active = false
					RT.flyBusy = false
					if equipped then
						local _, _, h2 = alive()
						if h2 then pcall(function() h2:UnequipTools() end) end
						equipped = nil
					end
				end
				task.wait(0.3)
			end
		end
	end)

	-- ---------- Auto Pirate Raid ----------
	-- Nhận biết raid: (1) thông báo trên màn hình có chữ "pirate" + raid/attack/invade, (2) quái trong workspace.Enemies có tên khớp
	-- ENV.HalloweenPirateRaidMobs (mặc định rất ngắn, hãy sửa theo tên quái thật khi chạy thử). Khi raid đang diễn ra:
	-- bay tới Port Town (Sea 3; đổi điểm bằng ENV.HalloweenPirateRaidSpot = Vector3.new(x, y, z)) rồi đánh kiểu Aura (engine farm).
	local PORT_TOWN = ENV.HalloweenPirateRaidSpot or Vector3.new(-290, 6, 5343)
	local PIRATE_MOBS = ENV.HalloweenPirateRaidMobs or { "pirate raid", "raid pirate" }
	local pirateUntil, lastPirateSeen, scouted = 0, os.clock(), false
	local function pirateActive() return os.clock() < pirateUntil end
	local function pirateGui()
		local pg = player:FindFirstChild("PlayerGui")
		local nf = pg and pg:FindFirstChild("Notifications")
		if not nf then return false end
		for _, d in ipairs(nf:GetDescendants()) do
			if d:IsA("TextLabel") and d.Visible and d.Text ~= "" then
				local t = d.Text:lower()
				if t:find("pirate", 1, true) and (t:find("raid", 1, true) or t:find("attack", 1, true) or t:find("invad", 1, true)) then
					return true
				end
			end
		end
		return false
	end
	local function enemiesNear(pos, range, tokens) -- tokens = nil: bất kỳ quái nào còn sống
		local en = workspace:FindFirstChild("Enemies")
		if not en then return false end
		for _, mb in ipairs(en:GetChildren()) do
			local h, r = mb:FindFirstChildOfClass("Humanoid"), mb:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - pos).Magnitude <= range then
				if not tokens then return true end
				local n = mb.Name:lower()
				for _, t in ipairs(tokens) do
					if n:find(t, 1, true) then return true end
				end
			end
		end
		return false
	end

	local prevRaid = RT.raidMode
	RT.raidMode = function()
		local r = prevRaid and prevRaid()
		if r then return r end
		if sec("Raid")["Auto Pirate Raid"] and pirateActive() then return { aura = true } end
	end

	every(2, function()
		local rd = sec("Raid")
		if not rd["Auto Pirate Raid"] then pirateUntil = 0 return end
		local _, hrp = alive()
		if not hrp then return end
		if pirateGui() or enemiesNear(hrp.Position, 600, PIRATE_MOBS) then
			if not pirateActive() then notify("Pirate Raid", "Phát hiện Pirate Raid, đang tới đánh") end
			pirateUntil = os.clock() + 180
			lastPirateSeen = os.clock()
		end
		if pirateActive() then
			local atSpot = (hrp.Position - PORT_TOWN).Magnitude
			if (curSea == 3 or ENV.HalloweenPirateRaidSpot) and atSpot > 400 then
				fly(PORT_TOWN + Vector3.new(0, 40, 0), function() return not sec("Raid")["Auto Pirate Raid"] end, 60)
			elseif not enemiesNear(hrp.Position, 600) and os.clock() - lastPirateSeen > 30 then
				pirateUntil = 0 -- hết quái 30 giây: coi như raid đã xong
				notify("Pirate Raid", "Pirate Raid đã kết thúc")
			end
		elseif rd["Hop Find Pirate Raid"] and os.clock() - startedAt > 20 then
			if curSea == 3 and not scouted then
				scouted = true -- vào server mới: ghé Port Town xem 1 lần rồi mới quyết định đổi server
				fly(PORT_TOWN + Vector3.new(0, 40, 0), function() return not sec("Raid")["Hop Find Pirate Raid"] end, 60)
				task.wait(8)
			else
				notify("Pirate Raid", "Chưa có Pirate Raid, đổi server...")
				hop()
			end
		end
	end)
end

-- ===== v20: Nhiệm vụ (Bartilo / Citizen / ăn trái) + Sea Event tự đánh + bổ sung Leviathan =====
-- Quest: dùng engine nhận nhiệm vụ của farm (cần bật "Auto Accept Quest Level"), tiến độ hỏi server bằng remote *QuestProgress.
-- Sea Event: tự mua thuyền + chạy ra biển (khối Sea Event phía trên) + khối này bay lên đánh Sea Beast / tàu hải tặc.
-- Remote, tên object, thứ tự bước theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game. Bật ENV.HalloweenDebug = true để xem lỗi.
do
	local VIM = game:GetService("VirtualInputManager")
	local VU = game:GetService("VirtualUser")
	local RT = ENV.HalloweenRT
	local startedAt = os.clock()
	local SEA = { [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 }
	local curSea = SEA[ENV.HalloweenPid()]

	local function sec(n) return cfg[n] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function inv(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function notify(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 5) end end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				local ok, err = pcall(fn)
				if not ok and ENV.HalloweenDebug then warn("[Halloween v20]", err) end
				task.wait(interval)
			end
		end)
	end
	local function presentBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") then
				for _, n in ipairs(list) do
					if bossNameIs(mb.Name, n) then return mb.Name end
				end
			end
		end
	end
	local function fly(pos, stop, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 200, 100, 200)
		if RT.portalTravel then pcall(RT.portalTravel, pos) end
		RT.flyBusy = true
		local ok, res = pcall(function()
			while os.clock() - t0 < (timeout or 40) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
				local _, hrp = alive()
				if not hrp or (stop and stop()) then return false end
				local delta = pos - hrp.Position
				if delta.Magnitude <= 6 then return true end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			return false
		end)
		RT.flyBusy = false
		return ok and res or false
	end

	-- ---------- Nhiệm vụ nhiều bước ----------
	-- Bartilo (Sea 2): 0 = chưa làm -> nhận nhiệm vụ đánh Swan Pirate; 1 = đánh boss Jeremy; 2 = chạm các bệ (plate) ở Dressrosa.
	-- Citizen (Sea 2): 0 = nhiệm vụ Forest Pirate; 1 = đánh Captain Elephant.
	-- Số bước lấy từ remote BartiloQuestProgress / CitizenQuestProgress (giá trị trả về theo trí nhớ, sai thì chỉ không làm gì).
	local qs = { bart = nil, cit = nil }
	local lastWarn = -1e9
	every(5, function()
		local q = sec("Quest")
		qs.bart, qs.cit = nil, nil
		if curSea ~= 2 then return end
		local need = q["Auto Bartilo Quest"] or q["Auto Citizen Quest"]
		if need and not (cfg.Farm or {})["Auto Accept Quest Level"] and os.clock() - lastWarn > 60 then
			lastWarn = os.clock()
			notify("Nhiệm vụ", "Hãy bật \"Auto Accept Quest Level\" ở tab Farm để script nhận nhiệm vụ.")
		end
		if q["Auto Bartilo Quest"] then
			local ok, res = inv("BartiloQuestProgress", "Bartilo")
			if ok then qs.bart = tonumber(res) end
		end
		if q["Auto Citizen Quest"] then
			local ok, res = inv("CitizenQuestProgress", "Citizen")
			if ok then qs.cit = tonumber(res) end
		end
	end)

	-- Bartilo bước 2: chạm các bệ trên map
	every(3, function()
		if not (sec("Quest")["Auto Bartilo Quest"] and curSea == 2 and qs.bart == 2) then return end
		local map = workspace:FindFirstChild("Map")
		local _, hrp = alive()
		if not map or not hrp or type(firetouchinterest) ~= "function" then return end
		local n = 0
		for _, d in ipairs(map:GetDescendants()) do
			if d:IsA("BasePart") and d.Name:lower():find("plate", 1, true) and n < 12 then
				n = n + 1
				pcall(firetouchinterest, hrp, d, 0)
				pcall(firetouchinterest, hrp, d, 1)
			end
		end
	end)

	local prevRaid = RT.raidMode
	RT.raidMode = function()
		local r = prevRaid and prevRaid()
		if r then return r end
		local q = sec("Quest")
		if curSea ~= 2 then return nil end
		if q["Auto Bartilo Quest"] and qs.bart then
			if qs.bart == 0 then
				return { quest = { 850, "BartiloQuest", 1, "Swan Pirate" }, mobs = { "Swan Pirate" } }
			elseif qs.bart == 1 then
				local n = presentBoss({ "Jeremy" })
				if n then return { mobs = { n } } end
			end
		end
		if q["Auto Citizen Quest"] and qs.cit then
			if qs.cit == 0 then
				return { quest = { 1800, "CitizenQuest", 1, "Forest Pirate" }, mobs = { "Forest Pirate" } }
			elseif qs.cit == 1 then
				local n = presentBoss({ "Captain Elephant" })
				if n then return { mobs = { n } } end
			end
		end
	end

	-- Ăn trái ("Auto Eat Fruit To Do Quest"): chỉ ăn trái có tên chứa "Eat Fruit Name" (để trống = không ăn, tránh ăn nhầm trái xịn)
	every(6, function()
		local q = sec("Quest")
		if not q["Auto Eat Fruit To Do Quest"] then return end
		local want = tostring(q["Eat Fruit Name"] or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
		if want == "" then return end
		local _, _, hum = alive()
		if not hum then return end
		for _, holder in ipairs({ player:FindFirstChildOfClass("Backpack"), player.Character }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.Name:find("Fruit") and t.Name:lower():find(want, 1, true) then
						local er = t:FindFirstChild("EatRemote")
						if er then
							pcall(function() hum:EquipTool(t) end)
							task.wait(0.4)
							pcall(function()
								if er:IsA("RemoteFunction") then er:InvokeServer() else er:FireServer() end
							end)
							notify("Nhiệm vụ", "Đã ăn " .. t.Name)
							return
						end
					end
				end
			end
		end
	end)

	-- ---------- Sea Event: bay lên đánh Sea Beast / tàu hải tặc ----------
	local function matchTool(t, want)
		if want:sub(1, 5) == "name:" then return t.Name:lower():find(want:sub(6), 1, true) ~= nil end
		return t.ToolTip == want
	end
	local function partOf(m)
		return m:FindFirstChild("HumanoidRootPart") or m.PrimaryPart or m:FindFirstChildWhichIsA("BasePart", true)
	end
	local function nearestSeaTarget(hrp)
		local se = sec("SeaEvent")
		local best, bd
		local function consider(m, kind)
			local part = partOf(m)
			if not part then return end
			local d = hrp and (part.Position - hrp.Position).Magnitude or 0
			if not bd or d < bd then best, bd = { model = m, part = part, kind = kind }, d end
		end
		if not se["Only Farm Ship Brigade"] then
			local sb = workspace:FindFirstChild("SeaBeasts")
			if sb then
				for _, m in ipairs(sb:GetChildren()) do
					local h = m:FindFirstChildWhichIsA("Humanoid", true)
					if not h or h.Health > 0 then consider(m, "beast") end
				end
			end
		end
		local boats = workspace:FindFirstChild("Boats")
		if boats then
			for _, b in ipairs(boats:GetChildren()) do
				local o = b:FindFirstChild("Owner")
				local mine = o and (o.Value == player or o.Value == player.Name)
				if not mine and b.Name:lower():find("brigade", 1, true) then consider(b, "boat") end
			end
		end
		local en = workspace:FindFirstChild("Enemies")
		if en then
			for _, mb in ipairs(en:GetChildren()) do
				local h = mb:FindFirstChildOfClass("Humanoid")
				if h and h.Health > 0 and mb.Name:lower():find("brigade", 1, true) then consider(mb, "boat") end
			end
		end
		return best
	end
	RT.seaEventPresent = function() return nearestSeaTarget(nil) ~= nil end

	local function seaWeapon(kind)
		local se = sec("SeaEvent")
		if kind == "boat" and se["Auto Change Dragonstorm When Kill Boat"] then return "name:dragonstorm" end
		if se["Auto Change Dragonstorm With Skull Guitar"] then
			return (os.clock() % 10 < 5) and "name:dragonstorm" or "name:skull guitar"
		end
		if se["Use Dragonstorm For Sea Event"] then return "name:dragonstorm" end
		if se["Use Click M1 Skull Guitar For Sea Event"] then return "name:skull guitar" end
		if se["Use Click M1 Fruit For Sea Event"] then return "Blox Fruit" end
		return sec("Setting Farm")["Select Weapon"] or "Melee"
	end
	local SKILL_KEY = { Melee = "Select Skills Melee", ["Blox Fruit"] = "Select Skills Blox Fruit", Sword = "Select Skills Sword", Gun = "Select Skills Gun" }
	local function pressKey(name)
		local ok, kc = pcall(function() return Enum.KeyCode[name] end)
		if not ok or not kc then return end
		pcall(function()
			VIM:SendKeyEvent(true, kc, false, game)
			task.wait(0.06)
			VIM:SendKeyEvent(false, kc, false, game)
		end)
	end
	task.spawn(function()
		local active, equipped = false, nil
		local lastClick, lastSkill, si = 0, 0, 0
		while gui.Parent do
			local se = sec("SeaEvent")
			local ch, hrp, hum = alive()
			local tg = (se["Auto Sea Event"] and hrp) and nearestSeaTarget(hrp) or nil
			if tg and hrp and hum then
				local sf = sec("Setting Farm")
				local want = seaWeapon(tg.kind)
				local target = tg.part.Position + Vector3.new(0, math.clamp(tonumber(se["Sea Event Fly Height"]) or 60, 20, 200), 0)
				if (hrp.Position - target).Magnitude > 250 then
					RT.seaFighting = true
					fly(target, function() return not sec("SeaEvent")["Auto Sea Event"] end, 60)
				else
					active = true
					RT.seaFighting, RT.flyBusy = true, true -- dừng engine farm và phần lái thuyền tự động
					if hum.SeatPart then hum.Sit = false; hum.Jump = true end
					pcall(function()
						hrp.CFrame = CFrame.lookAt(target, tg.part.Position)
						hrp.AssemblyLinearVelocity = Vector3.zero
					end)
					local held = ch:FindFirstChildOfClass("Tool")
					if not (held and matchTool(held, want)) then
						local bp = player:FindFirstChildOfClass("Backpack")
						if bp then
							for _, t in ipairs(bp:GetChildren()) do
								if t:IsA("Tool") and matchTool(t, want) then
									pcall(function() hum:EquipTool(t) end)
									equipped = t
									break
								end
							end
						end
						held = ch:FindFirstChildOfClass("Tool")
					end
					if held and matchTool(held, want) then
						local now = os.clock()
						if now - lastClick > 0.03 then
							lastClick = now
							if (sf["M1 No Click"] ~= false) and RT.m1Hit then
								RT.m1Hit(held, 80) -- M1 không click chuột ảo
							else
								pcall(function() held:Activate() end)
							end
						end
						if sf["Use Skills + M1"] and now - lastSkill > 0.4 then
							local set = sec("Skills")[SKILL_KEY[want] or ""] or {}
							local keys = {}
							for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do if set[k] then keys[#keys + 1] = k end end
							if #keys > 0 then
								lastSkill = now
								si = si % #keys + 1
								task.spawn(pressKey, keys[si])
							end
						end
					end
				end
				RunService.Heartbeat:Wait()
			else
				if active or RT.seaFighting then
					active = false
					RT.seaFighting, RT.flyBusy = false, false
					if equipped then
						local _, _, h2 = alive()
						if h2 then pcall(function() h2:UnequipTools() end) end
						equipped = nil
					end
				end
				task.wait(0.4)
			end
		end
	end)
end

-- ===== v23: Fruit Shop / Fruit Dealer, Dungeon (vào + đánh), Elite Hunter / Raid vá lỗi =====
-- Remote và tên object theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game. Bật ENV.HalloweenDebug = true để xem lỗi.
do
	local RT = ENV.HalloweenRT
	local function sec(n) return cfg[n] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function call(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function notify(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 5) end end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				local ok, err = pcall(fn)
				if not ok and ENV.HalloweenDebug then warn("[Halloween v23]", err) end
				task.wait(interval)
			end
		end)
	end
	local function beli()
		local d = player:FindFirstChild("Data")
		local b = d and d:FindFirstChild("Beli")
		return b and tonumber(b.Value) or 0
	end

	-- ---------- Fruit Shop (người bán thường) / Fruit Dealer (Mirage) ----------
	local lastTry = {}
	local function buyFromStock(dealer)
		local fr = sec("Fruit")
		local ok, list
		if dealer then ok, list = call("GetFruits", true) else ok, list = call("GetFruits") end
		if not ok or type(list) ~= "table" then return end
		local want = tostring(fr["Select Fruit Buy"] or "Any"):lower()
		local maxPrice = tonumber((tostring(fr["Fruit Price"] or ""):gsub("[^%d]", ""))) or math.huge
		for _, f in pairs(list) do
			if type(f) == "table" and f.OnSale and f.Name and tonumber(f.Price) then
				local price = tonumber(f.Price)
				local match = want == "any" or tostring(f.Name):lower():find(want, 1, true) ~= nil
				local keyName = (dealer and "D:" or "S:") .. f.Name
				if match and price <= maxPrice and price <= beli() and os.clock() - (lastTry[keyName] or -999) > 60 then
					lastTry[keyName] = os.clock()
					local ok2 = call("PurchaseRawFruit", f.Name, dealer and true or false)
					if ok2 then notify("Fruit", (dealer and "Dealer: thử mua " or "Shop: thử mua ") .. tostring(f.Name) .. " (" .. tostring(price) .. ")") end
				end
			end
		end
	end
	every(20, function() if sec("Fruit")["Fruit Shop"] then buyFromStock(false) end end)
	every(20, function() if sec("Fruit")["Fruit Dealer"] then buyFromStock(true) end end)

	-- ---------- Dungeon: Auto Join (+ Spam Join) và Auto Attack ----------
	-- Tìm ProximityPrompt / ClickDetector có tên (hoặc tổ tiên) chứa "dungeon" rồi bay tới và kích hoạt.
	-- Auto Attack: đánh quái trong 300 stud bằng engine Aura. Chưa có tên cổng thật của game nên cần thử và chỉnh.
	local joinTarget, lastScan = nil, -1e9
	local function scanJoin()
		if joinTarget and joinTarget.Parent then return joinTarget end
		if os.clock() - lastScan < 30 then return nil end
		lastScan = os.clock()
		local n = 0
		for _, d in ipairs(workspace:GetDescendants()) do
			n = n + 1
			if n % 3000 == 0 then task.wait() end
			if d:IsA("ProximityPrompt") or d:IsA("ClickDetector") then
				local a = d.Parent
				local hit = false
				for _ = 1, 4 do
					if not a or a == workspace then break end
					if a.Name:lower():find("dungeon", 1, true) then hit = true break end
					a = a.Parent
				end
				if hit then joinTarget = d return d end
			end
		end
	end
	local function flyNear(pos, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 200, 100, 200)
		RT.flyBusy = true
		pcall(function()
			while os.clock() - t0 < (timeout or 30) and (ENV.HalloweenRT.stopStamp or 0) < t0 do
				local _, hrp = alive()
				if not hrp then break end
				local delta = pos - hrp.Position
				if delta.Magnitude <= 8 then break end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
		end)
		RT.flyBusy = false
	end
	local function tryJoinDungeon()
		local d = scanJoin()
		if not d then return end
		local part = d.Parent
		local pos = part and ((part:IsA("BasePart") and part.Position) or (part:IsA("Model") and part:GetPivot().Position))
		if pos then
			local _, hrp = alive()
			if hrp and (hrp.Position - pos).Magnitude > 12 then flyNear(pos + Vector3.new(0, 3, 0), 40) end
		end
		if d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d)
		elseif d:IsA("ClickDetector") and type(fireclickdetector) == "function" then pcall(fireclickdetector, d) end
	end
	task.spawn(function()
		while gui.Parent do
			local dg = sec("Dungeon")
			if dg["Auto Join Dungeon"] or dg["Spam Join"] then
				pcall(tryJoinDungeon)
				task.wait(dg["Spam Join"] and 1.5 or 8)
			else
				task.wait(1)
			end
		end
	end)
	local prevRaid = RT.raidMode
	RT.raidMode = function()
		local m = prevRaid and prevRaid()
		if m then return m end
		if sec("Dungeon")["Auto Attack Dungeon"] then
			local _, hrp = alive()
			local en = workspace:FindFirstChild("Enemies")
			if hrp and en then
				for _, mb in ipairs(en:GetChildren()) do
					local h, r = mb:FindFirstChildOfClass("Humanoid"), mb:FindFirstChild("HumanoidRootPart")
					if h and r and h.Health > 0 and (r.Position - hrp.Position).Magnitude <= 300 then return { aura = true } end
				end
			end
		end
	end
end

-- ===== Attack Enemies + Kill Aura (Setting Farm) =====
-- Dùng engine Aura của script: đứng nguyên, đánh quái trong "Distance Farm Aura".
--   Attack Enemies                       : tự đánh mọi quái trong tầm bằng vũ khí đang chọn.
--   Kill Aura With DragonStorm           : như trên nhưng cầm Dragonstorm (cần có tool tên Dragonstorm trong túi).
--   Kill Aura Only Raid And Volcano      : Kill Aura chỉ chạy khi đang Raid (engine Raid có sẵn) hoặc có đảo Tiền Sử / núi lửa.
--   Time Delay Kill                      : giây nghỉ sau khi hết quái trong tầm, rồi mới đánh đợt tiếp.
--   Fast Kill Aura Dragon Storm (RISK)   : Kill Aura Dragonstorm tầm xa gấp 1.5 lần, không nghỉ giữa các đợt.
do
	local RT = ENV.HalloweenRT
	local prev = RT.raidMode
	local idleSince
	local function volcanoPresent()
		local mp = workspace:FindFirstChild("Map")
		if not mp then return false end
		for _, c in ipairs(mp:GetChildren()) do
			if c.Name:lower():find("prehistoric", 1, true) then return true end
		end
		return false
	end
	RT.raidMode = function()
		local m = prev and prev()
		if m then return m end
		local sf = cfg["Setting Farm"] or {}
		local fast = sf["Fast Kill Aura Dragon Storm (RISK)"] == true
		local ka = fast or sf["Kill Aura With DragonStorm"] == true
		local ae = sf["Attack Enemies"] == true
		if not (ka or ae) then return end
		if ka and not ae and sf["Kill Aura Only Raid And Volcano"] and not volcanoPresent() then return end
		local ch = player.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local en = workspace:FindFirstChild("Enemies")
		if not (hrp and hum and hum.Health > 0 and en) then return end
		local range = math.clamp(tonumber(sf["Distance Farm Aura"]) or 300, 30, 1000) * ((fast and not ae) and 1.5 or 1)
		local found = false
		for _, mb in ipairs(en:GetChildren()) do
			local h, r = mb:FindFirstChildOfClass("Humanoid"), mb:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - hrp.Position).Magnitude <= range then found = true break end
		end
		if not found then
			idleSince = idleSince or os.clock()
			return
		end
		local delay = (ka and not fast) and (tonumber(sf["Time Delay Kill"]) or 0) or 0
		if idleSince and os.clock() - idleSince < delay then return end
		idleSince = nil
		return { aura = true, weapon = ka and "name:dragonstorm" or nil }
	end
end

-- ===== Auto Saber: cho engine farm đánh Mob Leader / Saber Expert khi RT.saberTarget được đặt =====
do
	local RT = ENV.HalloweenRT
	local prevBoss = RT.bossMode
	RT.bossMode = function()
		local t = RT.saberTarget
		if t and (cfg.Sword or {})["Auto Saber"] then
			local en = workspace:FindFirstChild("Enemies")
			if en and en:FindFirstChild(t) then return { mobs = { t } } end
		end
		return prevBoss and prevBoss() or nil
	end
end

-- ===== Lấy vật phẩm đặc biệt: CDK / Yama / Soul Guitar + dò NPC & remote cho các mục còn lại =====
-- ĐÃ XÁC MINH (lệnh remote thấy trong nhiều script cộng đồng, tham số đúng dạng):
--   CommF_:InvokeServer("CDKQuest","Progress") -> bảng { Finished, Good, Evil }; ("CDKQuest","Progress","Good"/"Evil"); ("CDKQuest","StartTrial","Good"/"Evil"); ("CDKQuest","OpenDoor",true)
--   CommF_:InvokeServer("EliteHunter","Progress") -> số Elite Hunter đã hạ (Yama cần đủ 30), rồi bấm workspace.Map.Waterfall.SealedKatana.Handle.ClickDetector
--   CommF_:InvokeServer("GuitarPuzzleProgress","Check") -> bảng tiến độ Soul Guitar
--   Rainbow Haki: Horned Man (-11892, 930.6, -8760), CommF_("HornedMan","Bet"); TTK: CommF_("MysteriousMan","1"/"2"); Tushita: cổng (5152,142,912), workspace.Map.Turtle.QuestTorches
--   Shark Anchor: NPC "Shark Hunter" (Tiki Outpost, Sea 3) - KHÔNG tìm được remote chế tạo nên chỉ dẫn tới NPC
-- CHƯA XÁC MINH: Nhiệm vụ bí ẩn: chưa có lệnh remote / vị trí NPC.
--   Với các mục này script chỉ báo trạng thái và ghi danh sách mọi NPC + remote trong game vào file Halo_special_dump.txt để điền đúng.
do
	local RT = ENV.HalloweenRT
	local RS = game:GetService("ReplicatedStorage")
	local function notice(text, secs) if ENV.HalloweenNotify then ENV.HalloweenNotify("Vật phẩm đặc biệt", text, secs or 7) end end
	local lastMsg = {}
	local function say(key, text, gap)
		local m = lastMsg[key]
		if m and m.t == text and os.clock() - m.at < (gap or 90) then return end
		lastMsg[key] = { t = text, at = os.clock() }
		notice(text)
	end
	local function invoke(...)
		local r = getRemote("CommF_") or getRemote("CommonF")
		if not r then return nil end
		local a = table.pack(...)
		local ok, res = pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
		if ok then return res end
	end
	local function hrpNow()
		local ch = aliveCharacter()
		return ch and ch:FindFirstChild("HumanoidRootPart")
	end
	-- bay tới vị trí (xuyên vật cản), RT.flyBusy bật để engine farm đứng yên trong lúc bay
	local function flyTo(pos, stop)
		stop = stop or 6
		RT.flyBusy = true
		pcall(function()
			local hrp = hrpNow()
			if not hrp then return end
			if (pos - hrp.Position).Magnitude > 900 and RT.portalTravel then pcall(RT.portalTravel, pos); hrp = hrpNow(); if not hrp then return end end
			local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
			local t0, nc = os.clock(), 0
			while hrp.Parent and os.clock() - t0 < 40 and (ENV.HalloweenRT.stopStamp or 0) < t0 do
				local d = pos - hrp.Position
				if d.Magnitude <= stop then break end
				local dt = RunService.Heartbeat:Wait()
				if os.clock() - nc > 0.4 then
					nc = os.clock()
					for _, p in ipairs(hrp.Parent:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end
				end
				hrp.CFrame = CFrame.new(hrp.Position + d.Unit * math.min(d.Magnitude, speed * math.min(dt, 0.1)))
				hrp.AssemblyLinearVelocity = Vector3.zero
				hrp = hrpNow() or hrp
			end
		end)
		RT.flyBusy = false
		local hrp = hrpNow()
		return hrp ~= nil and (pos - hrp.Position).Magnitude <= stop + 8
	end

	-- Ghi mọi remote và NPC đang có trong game ra file (để điền đúng lệnh / vị trí cho các mục chưa xác minh)
	local dumped = false
	ENV.HalloweenSpecialDump = function()
		local lines = { "-- Halo special dump (gửi file này để điền đúng remote / NPC)", "PlaceId " .. tostring(game.PlaceId) }
		for _, o in ipairs(RS:GetDescendants()) do
			if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") then lines[#lines + 1] = "REMOTE " .. o:GetFullName() end
		end
		for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					local ok, p = pcall(function() return n:GetPivot().Position end)
					lines[#lines + 1] = string.format("NPC %s | %s | %s", folder:GetFullName(), n.Name, ok and string.format("%.0f, %.0f, %.0f", p.X, p.Y, p.Z) or "?")
				end
			end
		end
		local text = table.concat(lines, "\n")
		local wrote = false
		if writefile then wrote = pcall(writefile, "Halo_special_dump.txt", text) end
		print(text)
		notice(wrote and ("Đã ghi " .. #lines .. " dòng NPC/remote vào Halo_special_dump.txt") or "Đã in danh sách NPC/remote ra console (executor không có writefile)", 9)
	end

	local function doCDK()
		local p = invoke("CDKQuest", "Progress")
		if type(p) ~= "table" then
			say("cdk", "CDK: server không trả tiến độ (cần Sea 3, đủ cấp, đã có Yama + Tushita)")
			return
		end
		say("cdk", string.format("CDK: hoàn tất=%s | Good=%s | Evil=%s", tostring(p.Finished), tostring(p.Good), tostring(p.Evil)), 120)
		if p.Finished == nil then
			invoke("CDKQuest", "StartTrial", "Good")
			say("cdk2", "CDK: đã gửi lệnh bắt đầu thử thách (Good)")
		elseif p.Finished == false then
			invoke("CDKQuest", "Progress", "Good")
			invoke("CDKQuest", "Progress", "Evil")
			invoke("CDKQuest", "OpenDoor", true)
		else
			say("cdk", "CDK: đã hoàn tất", 600)
		end
	end

	local function doYama()
		local n = tonumber(invoke("EliteHunter", "Progress"))
		if not n then say("yama", "Yama: chưa đọc được tiến độ Elite Hunter (cần Sea 3)"); return end
		if n < 30 then
			say("yama", string.format("Yama: đã hạ %d/30 Elite Hunter (bật farm Elite Hunter để đủ 30)", n), 120)
			return
		end
		local wf = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Waterfall")
		local katana = wf and wf:FindFirstChild("SealedKatana")
		local handle = katana and katana:FindFirstChild("Handle")
		if not handle then say("yama", "Yama: đủ 30 Elite Hunter nhưng chưa thấy SealedKatana ở server này"); return end
		say("yama", "Yama: đủ 30 Elite Hunter, đang bay tới thanh kiếm phong ấn")
		flyTo(handle.Position + Vector3.new(0, 4, 0), 8)
		local cd = handle:FindFirstChildOfClass("ClickDetector") or katana:FindFirstChildWhichIsA("ClickDetector", true)
		if cd and fireclickdetector then
			pcall(fireclickdetector, cd)
			say("yama2", "Yama: đã bấm vào thanh kiếm phong ấn (nếu có Ghost hãy hạ nó trước)")
		else
			say("yama2", "Yama: tới nơi nhưng không bấm được (thiếu ClickDetector hoặc executor không có fireclickdetector)")
		end
	end

	local function doSoulGuitar()
		local p = invoke("GuitarPuzzleProgress", "Check")
		if type(p) == "table" then
			local parts = {}
			for k, v in pairs(p) do parts[#parts + 1] = tostring(k) .. "=" .. tostring(v) end
			table.sort(parts)
			say("guitar", "Soul Guitar: " .. table.concat(parts, ", "), 180)
		else
			say("guitar", "Soul Guitar: chưa đọc được tiến độ (cần Sea 3, đã làm chuỗi nhiệm vụ Haunted Castle)")
		end
	end

	-- ---- dữ liệu tìm được trên web (xem ghi chú đầu khối) ----
	local function findNpcPos(aliases)
		local hrp = hrpNow()
		local best, bd
		for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), RS:FindFirstChild("NPCs") }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					local nm = n.Name:lower()
					for _, a in ipairs(aliases) do
						if nm:find(a:lower(), 1, true) then
							local ok, p = pcall(function() return n:GetPivot().Position end)
							if ok and p then
								local d = hrp and (p - hrp.Position).Magnitude or 0
								if not bd or d < bd then best, bd = p, d end
							end
							break
						end
					end
				end
			end
		end
		return best
	end
	local function questTitleText()
		local m = playerGui:FindFirstChild("Main")
		local q = m and m:FindFirstChild("Quest")
		if not q or not q.Visible then return nil end
		local ok, t = pcall(function() return q.Container.QuestTitle.Title.Text end)
		return ok and tostring(t) or ""
	end
	local function ownsItem(name) return ENV.HalloweenOwnsTool and ENV.HalloweenOwnsTool(name) end
	local function hasEnemy(name)
		local en = workspace:FindFirstChild("Enemies")
		return en and en:FindFirstChild(name) ~= nil
	end
	local visited = {} -- chỉ bay tới NPC 1 lần cho mỗi lần bật công tắc (tránh kéo nhân vật qua lại với farm)

	-- Rainbow Haki: Horned Man (Sea 3, nhà trên cây) ở (-11892, 930.6, -8760); lệnh CommF_("HornedMan","Bet") nhận / trả từng nhiệm vụ.
	-- Lần lượt hạ: Stone -> Hydra Leader -> Kilo Admiral -> Captain Elephant -> Beautiful Pirate (tên boss nằm trong tiêu đề nhiệm vụ).
	local RAINBOW_BOSS = { "Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate" }
	local HORNED_MAN = Vector3.new(-11892.07, 930.58, -8760.16)
	local function doRainbow()
		local title = questTitleText()
		if not title then
			RT.rainbowTarget = nil
			local hrp = hrpNow()
			if not hrp then return end
			if (hrp.Position - HORNED_MAN).Magnitude > 25 then
				say("rb0", "Rainbow Haki: bay tới Horned Man để nhận / trả nhiệm vụ")
				flyTo(HORNED_MAN, 6)
			end
			local res = invoke("HornedMan", "Bet")
			say("rb1", "Rainbow Haki: đã gửi lệnh nhận nhiệm vụ Horned Man (server trả: " .. tostring(res) .. ")", 45)
			return
		end
		for _, b in ipairs(RAINBOW_BOSS) do
			if title:find(b, 1, true) then
				RT.rainbowTarget = b
				if hasEnemy(b) then
					say("rb2" .. b, "Rainbow Haki: đang đánh " .. b)
				else
					local m = RS:FindFirstChild(b)
					local ok, p = pcall(function() return m and m:GetPivot().Position end)
					if ok and p then
						say("rb3" .. b, "Rainbow Haki: bay tới chỗ " .. b)
						flyTo(p + Vector3.new(0, 30, 0), 10)
					else
						say("rb4" .. b, "Rainbow Haki: chưa thấy " .. b .. " ở server này (chờ hồi sinh hoặc đổi server)")
					end
				end
				return
			end
		end
		RT.rainbowTarget = nil
		say("rb5", "Rainbow Haki: đang có nhiệm vụ khác, hoàn thành / bỏ nhiệm vụ đó rồi script sẽ tiếp tục")
	end

	-- TTK: NPC Mysterious Man (đỉnh cây đậu Green Zone, Sea 2). Lệnh CommF_("MysteriousMan","1") rồi ("MysteriousMan","2").
	-- Điều kiện: Saishi / Shizu / Oroshi (Saddi / Shisui / Wando) đủ 300 thông thạo và 2.000.000 Beli.
	local function doTTK()
		if ownsItem("True Triple Katana") then say("ttk", "TTK: đã có True Triple Katana", 600) return end
		local pos, hrp = findNpcPos({ "Mysterious Man" }), hrpNow()
		if pos and hrp and (hrp.Position - pos).Magnitude > 40 and not visited.ttk then
			visited.ttk = true
			say("ttk0", "TTK: bay tới Mysterious Man (Green Zone, Sea 2)")
			flyTo(pos + Vector3.new(0, 3, 0), 8)
		end
		local r1, r2 = invoke("MysteriousMan", "1"), invoke("MysteriousMan", "2")
		say("ttk", "TTK: server trả " .. tostring(r1) .. " / " .. tostring(r2) .. " (cần 3 kiếm huyền thoại đủ 300 thông thạo + 2.000.000 Beli)", 60)
	end

	-- Tushita (Sea 3, Floating Turtle): triệu hồi rip_indra (God's Chalice) -> vào cổng (5152,142,912) nhận Holy Torch
	-- -> thắp 5 ngọn đuốc workspace.Map.Turtle.QuestTorches theo thứ tự trong 5 phút -> hạ Longma.
	local function doTushita()
		if ownsItem("Tushita") then say("tush", "Tushita: đã có Tushita", 600) return end
		RT.specialBoss = hasEnemy("Longma") and "Longma" or nil
		local torch = ownsItem("Holy Torch")
		if torch then
			local map = workspace:FindFirstChild("Map")
			local qt = map and map:FindFirstChild("Turtle") and map.Turtle:FindFirstChild("QuestTorches")
			if not qt then say("tush1", "Tushita: có Holy Torch nhưng chưa thấy QuestTorches (hãy đứng ở Floating Turtle)") return end
			local list = qt:GetChildren()
			table.sort(list, function(a, b) return a.Name < b.Name end)
			say("tush2", "Tushita: đang thắp " .. #list .. " ngọn đuốc theo thứ tự (5 phút)")
			for _, t in ipairs(list) do
				local ch = aliveCharacter()
				local hum = ch and ch:FindFirstChildOfClass("Humanoid")
				local tool = (ch and ch:FindFirstChild("Holy Torch")) or player:FindFirstChildOfClass("Backpack") and player.Backpack:FindFirstChild("Holy Torch")
				if hum and tool and tool.Parent ~= ch then pcall(function() hum:EquipTool(tool) end) end
				local ok, p = pcall(function() return t:GetPivot().Position end)
				if ok and p then
					flyTo(p + Vector3.new(0, 3, 0), 4)
					local part = t:IsA("BasePart") and t or t:FindFirstChildWhichIsA("BasePart", true)
					local hrp = hrpNow()
					if part and hrp and firetouchinterest then pcall(function() firetouchinterest(hrp, part, 0); firetouchinterest(hrp, part, 1) end) end
					task.wait(0.8)
				end
			end
			return
		end
		if hasEnemy("Longma") then say("tush3", "Tushita: Longma đã ra, đang đánh để lấy Tushita") return end
		if hasEnemy("rip_indra True Form") or RS:FindFirstChild("rip_indra True Form") then
			say("tush4", "Tushita: rip_indra đã có, bay tới cổng Floating Turtle để nhận Holy Torch")
			flyTo(Vector3.new(5152, 142, 912), 8)
			return
		end
		say("tush5", "Tushita: chưa có rip_indra. Bật \"Summon\" rip_indra ở tab Boss (cần God's Chalice) rồi script sẽ làm tiếp", 120)
	end

	-- Shark Anchor: rơi từ Anchored Terrorshark (cần Monster Magnet chế ở NPC Shark Hunter, Tiki Outpost, Sea 3).
	-- Chưa tìm được lệnh remote chế tạo đã xác minh, nên script chỉ đưa tới NPC và báo vật liệu cần chuẩn bị.
	local function doAnchor()
		if ownsItem("Shark Anchor") then say("anch", "Shark Anchor: đã có Shark Anchor", 600) return end
		local pos, hrp = findNpcPos({ "Shark Hunter" }), hrpNow()
		if pos and hrp and (hrp.Position - pos).Magnitude > 40 and not visited.anchor then
			visited.anchor = true
			flyTo(pos + Vector3.new(0, 3, 0), 8)
		end
		say("anch", "Shark Anchor: chế Shark Tooth Necklace + Terror Jaw -> Monster Magnet ở Shark Hunter (Tiki Outpost), rồi ra biển Sea Danger 2-6 gọi Anchored Terrorshark. Bước chế tạo hãy làm tay (chưa có lệnh remote xác minh).", 180)
	end

	-- boss cần đánh cho Rainbow Haki / Tushita: dùng engine farm sẵn có
	local prevBoss = RT.bossMode
	RT.bossMode = function()
		local en = workspace:FindFirstChild("Enemies")
		local rt = RT.rainbowTarget
		if rt and (cfg.Haki or {})["Auto Get Rainbow Haki"] and en and en:FindFirstChild(rt) then return { mobs = { rt } } end
		local sb = RT.specialBoss
		if sb and (cfg.Sword or {})["Auto Tushita"] and en and en:FindFirstChild(sb) then return { mobs = { sb } } end
		return prevBoss and prevBoss() or nil
	end

	local PENDING = {
		{ "Quest", "Auto Secret Quest", "Nhiệm vụ bí ẩn" }, { "Quest", "Auto Secret Quest Boss", "Nhiệm vụ bí ẩn (boss)" },
		{ "Quest", "Auto Secret Quest Side", "Nhiệm vụ bí ẩn (lẻ)" },
	}
	task.spawn(function()
		while gui.Parent do
			task.wait(4)
			pcall(function()
				if RT.flyBusy or RT.bossSummoning then return end
				local sw = cfg.Sword or {}
				if sw["Auto CDK"] then doCDK() end
				if sw["Auto Yama"] then doYama() end
				if sw["Auto Soul Guitar"] then doSoulGuitar() end
				if (cfg.Haki or {})["Auto Get Rainbow Haki"] then doRainbow() else RT.rainbowTarget = nil end
				if sw["Auto TTK"] then doTTK() else visited.ttk = nil end
				if sw["Auto Tushita"] then doTushita() else RT.specialBoss = nil end
				if (cfg.Items or {})["Auto Craft Item Shark Anchor"] then doAnchor() else visited.anchor = nil end
				for _, e in ipairs(PENDING) do
					if (cfg[e[1]] or {})[e[2]] then
						say("pend" .. e[2], e[3] .. ": chưa có lệnh remote / vị trí NPC xác minh. Đã ghi danh sách NPC + remote vào Halo_special_dump.txt, gửi file đó để điền đúng.", 300)
						if not dumped then dumped = true; ENV.HalloweenSpecialDump() end
					end
				end
			end)
		end
	end)
end

-- ===== Săn boss từ xa + thông báo hạ boss (bản 7b) =====
-- Bật "Kill Boss" / "Kill All Boss" / "Kill Selected Boss": nếu boss chưa tải ra gần (không có trong workspace.Enemies) thì tự tìm vị trí boss
-- ở BẤT KỲ ĐÂU trong server / sea hiện tại (model chờ trong ReplicatedStorage, hoặc điểm hồi sinh trong _WorldOrigin.EnemySpawns) rồi bay tới.
-- Tới gần boss được tải ra thì engine farm (RT.bossMode) tự bám đánh. Dừng bay (tab Nhân vật) huỷ chuyến bay ngay.
-- Thông báo "đã hạ boss" CHỈ hiện khi công tắc đánh boss đang bật.
do
	local RT = ENV.HalloweenRT
	local RepStorage = game:GetService("ReplicatedStorage")
	local function sec(n) return cfg[n] or {} end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function say(vi, en)
		if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, "Boss", isVI() and vi or en, 6) end
	end
	local ALL = {
		"Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral",
		"Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy", "Fajita",
		"Don Swan", "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper",
		"Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma",
		"Dough King", "Cake Prince", "rip_indra", "Soul Reaper", "Deandre", "Diablo", "Urban", "Tyrant of the Skies",
	}
	local ALIAS = { ["Rip Indra"] = "rip_indra" }

	-- Danh sách boss cần đánh theo công tắc đang bật (nil = không công tắc nào bật)
	local function wanted()
		local b = sec("Boss")
		local list = {}
		local fm = sec("Farm")
		if b["Select Boss"] ~= "Off" then -- đã chọn boss: tự bay tới boss
			local sel = tostring(b["Select Boss"] or "")
			if sel ~= "" then list[#list + 1] = ALIAS[sel] or sel end
		end
				if b["Kill Boss"] or b["Kill All Boss"] then
			for _, n in ipairs(ALL) do list[#list + 1] = n end
		end
		local ATK = { ["Attack Dough King"] = "Dough King", ["Attack Darkbeard"] = "Darkbeard", ["Attack Soul Reaper"] = "Soul Reaper",
			["Attack Rip Indra"] = "rip_indra", ["Farm Elite Indra"] = "rip_indra" }
		for k, n in pairs(ATK) do if b[k] then list[#list + 1] = n end end
		if b["Auto Elite Hunter"] then for _, n in ipairs({ "Deandre", "Diablo", "Urban" }) do list[#list + 1] = n end end
		return #list > 0 and list or nil
	end
	local function matches(name, list)
		for _, n in ipairs(list) do if bossNameIs(name, n) then return true end end
		return false
	end
	-- boss đang sống và đã tải ra workspace.Enemies
	local function loadedBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and matches(mb.Name, list) then return mb end
		end
	end
	-- Vị trí boss ở bất kỳ đâu: (1) model đang chờ trong ReplicatedStorage, (2) điểm hồi sinh trong EnemySpawns. Trả { name, pos }
	local function locate(list, from, skip)
		local best, bd
		local function offer(name, pos)
			if skip[name] and skip[name] > os.clock() then return end
			if pos.Magnitude < 50 then return end -- model mẫu nằm ở gốc toạ độ: không phải vị trí thật
			local d = (pos - from).Magnitude
			if not bd or d < bd then best, bd = { name = name, pos = pos }, d end
		end
		for _, m in ipairs(RepStorage:GetChildren()) do
			if m:IsA("Model") and matches(m.Name, list) then
				local h = m:FindFirstChildOfClass("Humanoid")
				if not h or h.Health > 0 then
					local ok, pv = pcall(function() return m:GetPivot().Position end)
					if ok and pv then offer(m.Name, pv) end
				end
			end
		end
		local wo = workspace:FindFirstChild("_WorldOrigin")
		local sp = wo and wo:FindFirstChild("EnemySpawns")
		if sp then
			for _, o in ipairs(sp:GetChildren()) do
				if matches(o.Name, list) then
					local part = o:IsA("BasePart") and o or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
					if part then offer(o.Name, part.Position) end
				end
			end
		end
		return best
	end

	local skip = {}
	local announced
	local function huntFly(target, list)
		local t0 = os.clock()
		local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 200, 100, 200)
		local _, hrp = alive()
		if not hrp then return end
		local goal = target.pos + Vector3.new(0, 40, 0)
		RT.flyBusy = true
		pcall(function()
			if RT.portalTravel and (goal - hrp.Position).Magnitude > 900 then pcall(RT.portalTravel, goal) end
			local _, h0 = alive()
			if not h0 then return end
			local timeout = math.clamp((goal - h0.Position).Magnitude / speed + 15, 20, 300)
			local nc = 0
			local arrivedAt
			while os.clock() - t0 < timeout and (RT.stopStamp or 0) < t0 do
				local ch, h = alive()
				if not h then break end
				if not wanted() or loadedBoss(list) then break end -- đã tắt công tắc, hoặc boss đã tải ra: engine farm tiếp quản
				local delta = goal - h.Position
				if delta.Magnitude <= 8 then
					arrivedAt = arrivedAt or os.clock()
					if os.clock() - arrivedAt > 10 then break end -- tới nơi chờ 10 giây mà boss chưa ra
					h.AssemblyLinearVelocity = Vector3.zero
					task.wait(0.2)
				else
					local dt = RunService.Heartbeat:Wait()
					if os.clock() - nc > 0.4 then
						nc = os.clock()
						for _, p in ipairs(ch:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end
					end
					h.CFrame = CFrame.new(h.Position + delta.Unit * math.min(delta.Magnitude, speed * math.min(dt, 0.1)))
					h.AssemblyLinearVelocity = Vector3.zero
				end
			end
			if not loadedBoss(list) and (RT.stopStamp or 0) < t0 and wanted() then
				skip[target.name] = os.clock() + 60 -- không thấy boss ở đây: thử boss / điểm khác
			end
		end)
		RT.flyBusy = false
	end

	task.spawn(function()
		while gui.Parent do
			task.wait(1)
			pcall(function()
				local list = wanted()
				if not list then announced = nil return end
				if RT.flyBusy or RT.bossSummoning then return end
				local _, hrp = alive()
				if not hrp then return end
				if loadedBoss(list) then announced = nil return end -- đã có boss gần: engine farm tự bay tới và đánh
				local target = locate(list, hrp.Position, skip)
				if not target then return end
				if announced ~= target.name then
					announced = target.name
					say("Đang bay tới boss " .. target.name .. " (" .. math.floor((target.pos - hrp.Position).Magnitude) .. " stud)",
						"Flying to boss " .. target.name .. " (" .. math.floor((target.pos - hrp.Position).Magnitude) .. " studs)")
				end
				huntFly(target, list)
			end)
		end
	end)

	-- Thông báo hạ boss: bất kỳ khi nào engine đang đánh một boss (bật đánh boss, hop tìm boss, Elite, Dough King...).
	-- Gắn vào chuỗi RT.bossMode (file chạy tới đây là cuối nên đây là lớp ngoài cùng); boss chết (Humanoid.Died) thì báo 1 lần.
	local watched = setmetatable({}, { __mode = "k" })
	local prevBoss = RT.bossMode
	RT.bossMode = function()
		local m = prevBoss and prevBoss() or nil
		local nm = m and m.mobs and m.mobs[1]
		if nm then
			local en = workspace:FindFirstChild("Enemies")
			local mb = en and en:FindFirstChild(nm)
			if mb and not watched[mb] then
				watched[mb] = true
				local h = mb:FindFirstChildOfClass("Humanoid")
				if h then
					h.Died:Connect(function()
						say("Đã hạ boss: " .. nm, "Boss defeated: " .. nm)
					end)
				end
			end
		end
		return m
	end

	-- BẢN 31: nút HỦY BAY nổi trên màn hình: hiện khi đang bay tới NPC / đảo / quái / boss; bấm = dừng bay + tắt các chế độ tự bay / farm
	do
		local sg = Instance.new("ScreenGui")
		sg.Name = "HalloweenCancelFly"; sg.ResetOnSpawn = false; sg.IgnoreGuiInset = true; sg.DisplayOrder = 50
		local b = Instance.new("TextButton")
		b.Name = "B"; b.Size = UDim2.fromOffset(130, 42); b.AnchorPoint = Vector2.new(0.5, 0)
		b.Position = UDim2.new(0.5, 0, 0, 70); b.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
		b.TextColor3 = Color3.new(1, 1, 1); b.TextSize = 18; b.Font = Enum.Font.GothamBold; b.AutoButtonColor = true
		b.Visible = false; b.Parent = sg
		local cr = Instance.new("UICorner"); cr.CornerRadius = UDim.new(0, 10); cr.Parent = b
		pcall(function() sg.Parent = gui.Parent end)
		local function cancelFly()
			local RTc = ENV.HalloweenRT or {}
			pcall(haltFarmMotion)
			RTc.stopStamp = os.clock()
			RTc.islandFlyAt, RTc.travelSince = nil, nil
			for secName, sec in pairs(cfg) do
				if type(sec) == "table" and secName ~= "Setting" and secName ~= "Customize" and secName ~= "Setting Farm" then
					for k, v in pairs(sec) do
						if v == true and type(k) == "string" and not k:find("^Ignore") and (k:find("^Start Farm") or k:find("^Auto Farm") or k:find("^Summon")
							or k:find("^Auto Elite") or k:find("^Auto Collect") or k:find("^Auto Chest") or k:find("^Auto Kill") or k:find("^Hop") or k == "Fly") then
							sec[k] = false
							local list = ENV.HalloweenPaint and ENV.HalloweenPaint[secName .. "|" .. k]
							if list then for _, f in ipairs(list) do pcall(f, false) end end
							fireHook(k)
						end
					end
				end
			end
			if ENV.HalloweenStopFly then pcall(ENV.HalloweenStopFly) end
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if hrp then
				for _, o in ipairs(hrp:GetChildren()) do
					if o:IsA("BodyVelocity") or o:IsA("BodyPosition") or o:IsA("BodyGyro") or o:IsA("BodyForce") or o:IsA("LinearVelocity") or o:IsA("AlignPosition") then o:Destroy() end
				end
				pcall(function() hrp.Anchored = false end)
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			b.Visible = false
			say("Đã hủy bay và tắt các chế độ tự bay / farm", "Flight cancelled; auto-fly / farm modes turned off")
		end
		b.Activated:Connect(cancelFly)
		task.spawn(function()
			while gui.Parent do
				local RTc = ENV.HalloweenRT or {}
				local now = os.clock()
				local flying = false -- đã xoá nút Hủy bay trên màn hình
				b.Text = isVI() and "✖ HỦY BAY" or "✖ CANCEL FLY"
				b.Visible = flying and true or false
				task.wait(0.3)
			end
			pcall(function() sg:Destroy() end)
		end)
	end

end
