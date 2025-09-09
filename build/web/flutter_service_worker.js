'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "91791f6b67eab171fc8d7862b0e5265d",
"assets/AssetManifest.bin.json": "e20097e683357897fe93a6e4f5a03ca1",
"assets/AssetManifest.json": "89a72a2a7c592d120afcf672f3e8aaf6",
"assets/assets/icon/google.svg": "48c9d112d4cb9a52561a25722e16b27c",
"assets/assets/icon/icon_arrow.svg": "bce92eab54b177534f07d615e9491e66",
"assets/assets/icon/icon_arrow_down.svg": "c29be8ad8bc8ec7b951703bb8df49c62",
"assets/assets/icon/icon_arrow_left.svg": "aec9d8188bd5fb9176e8755acd88f2bc",
"assets/assets/icon/icon_arrow_right.svg": "7c5da27e7aad089d6ab9b95a9bd000c2",
"assets/assets/icon/icon_close.svg": "6ab922cff127450302ec053745acac3c",
"assets/assets/icon/icon_code.svg": "64cef2bfe273f3edef49404deaf9b26c",
"assets/assets/icon/icon_community.svg": "5572395ff5360f318c245792b7d26584",
"assets/assets/icon/icon_cross.svg": "58af71c749e76ad39520ddd4e0e5edf8",
"assets/assets/icon/icon_dashboard.svg": "aebaeb535e74b79d89c6fd731c439d20",
"assets/assets/icon/icon_description.svg": "1e62a7b61e85622e9461059a6a75ba46",
"assets/assets/icon/icon_draggable.svg": "1119a52ecd936a6597d3c5344a357c50",
"assets/assets/icon/icon_eye.svg": "194b686a4869ae3d94352c55f9174384",
"assets/assets/icon/icon_home.svg": "3c57e37fb8d788da5807fa31970a68ea",
"assets/assets/icon/icon_information_circle.svg": "fb4ded3255766eb74707302273583409",
"assets/assets/icon/icon_link.svg": "87451a51e3eb2814a106b299d5eda933",
"assets/assets/icon/icon_logout.svg": "96adf869344fec3d8ce2faf7b9dbfee7",
"assets/assets/icon/icon_more.svg": "6e24eddaeda0e8e34b42018d85fb44ff",
"assets/assets/icon/icon_notification.svg": "3cad005d96f626f23172a8ae18a0ab60",
"assets/assets/icon/icon_return.svg": "534c439a1ceca37b69fbb8763e3ecaf9",
"assets/assets/icon/icon_search.svg": "52d17f09853c8fbdde8295c0cfdb6161",
"assets/assets/icon/icon_search_plus.svg": "d792df4f6a794865f38c4b62c3c8e0c3",
"assets/assets/icon/icon_setting.svg": "7d49cfb6182a6e536d0acaa8af619609",
"assets/assets/icon/icon_user.svg": "b387d8e35189cba7c0c20de46767d8ab",
"assets/assets/icon/more_vertical.svg": "5b46c8ff2f214393c14f5b3ef5ab24f6",
"assets/assets/icon/sunny_round.svg": "f6d0393d93b8706e92374a6a07a65045",
"assets/assets/icons/bg_card2.png": "9466169776c332835510446961029e54",
"assets/assets/icons/color_image.png": "aea8b8628bf1727664bc73010c87653d",
"assets/assets/icons/db_background.png": "673dc31b181bdbb8af9aab60afa6df3c",
"assets/assets/icons/db_background_common.png": "673dc31b181bdbb8af9aab60afa6df3c",
"assets/assets/icons/edit.png": "4db4702c1144f04aab9fe1202b30dd87",
"assets/assets/image/avatar.png": "6cfc555bb48840ced47e7b6ef47e272c",
"assets/assets/image/bg_card2.png": "9466169776c332835510446961029e54",
"assets/assets/image/login_bg.png": "2f4d1951e5544c109245ff8a7bb5e527",
"assets/assets/image/qr_code_image.png": "487fcaaf0324846fafc4354e60f5e5b2",
"assets/assets/login_pic.png": "cb99e324c3a8c03eaf765de1bd9bce8b",
"assets/assets/luancher.png": "0e5b43db0828f021a2bd90d69ebdf524",
"assets/assets/no_results.png": "e61d04ab7ba349ff5740c87973489255",
"assets/assets/svg/9_dot_menu.svg": "b776198bfbe197b7fe363f1f84ff07da",
"assets/assets/svg/add.svg": "54c919c62ce5cbbd24c03dc7442ebe79",
"assets/assets/svg/alert.svg": "d799f06cd08508bef5b74b38c3ef06f3",
"assets/assets/svg/analytics.svg": "cfeee4037177ba31ef2aad67b108cb46",
"assets/assets/svg/android_new.svg": "28939bef44e45323da05fcefcf4b52c1",
"assets/assets/svg/apple_logo.svg": "136f3cf2609e7821866238b6602a6e2b",
"assets/assets/svg/arrow_down.svg": "894a714b25035e873d976e5b65168950",
"assets/assets/svg/arrow_left_icon.svg": "c3d33a353727b6ff1244eae764c49b60",
"assets/assets/svg/auto.svg": "dcaf478498ffe3e22f69b38c1d4aa606",
"assets/assets/svg/back_refresh.svg": "2ac98e65af60d816e737538de55a88a1",
"assets/assets/svg/battery.svg": "edb03b495f42a5fd129f3990c906fa07",
"assets/assets/svg/browser.svg": "3670cee711bc65a36cbc6d1025ff1cdf",
"assets/assets/svg/browser_display.svg": "6853d35b941c25c5686a8d66aa6384b4",
"assets/assets/svg/calendar.svg": "7c53e3fd4928757e1f4d720ca70a4e36",
"assets/assets/svg/calender.svg": "95e4ea16b9b6c9a5866366d424c3946f",
"assets/assets/svg/Checked_circle_blue.svg": "bedb9e42119766e8962c8e0e1839860a",
"assets/assets/svg/checkmark.svg": "66bbd25ac61140d94b42c026a4101658",
"assets/assets/svg/checkmark_2.svg": "2b2c65845a52628377eba0eec3b81422",
"assets/assets/svg/check_outline.svg": "f85cc26c23ebc75583972a69d9f1e31a",
"assets/assets/svg/clear.svg": "bb22e7f367462e26debf470a117bdd77",
"assets/assets/svg/collapse_icon.svg": "db41c84bdf425c8c7728c9eafb25a637",
"assets/assets/svg/color_image.svg": "6bf94ae1868ba8e3cb848a815504bad5",
"assets/assets/svg/column_icon.svg": "e2826d8f54edcd481fa635c669d3f6a7",
"assets/assets/svg/column_id_icon.svg": "d87205424f847b2f157bf3310f9f26c1",
"assets/assets/svg/column_name_icon.svg": "51fe6f226452fc476c356af97312537c",
"assets/assets/svg/comment_image.svg": "a4d1dda1c8d0eff87953c832ae6f2ad9",
"assets/assets/svg/connector1.svg": "6f8e4ef99940bb46d8586c278de95d1e",
"assets/assets/svg/connector2.svg": "5623b96b802ab466f410404f285e4ad8",
"assets/assets/svg/contact_plus.svg": "b3e08fc850c1559d6b3530f0442ee448",
"assets/assets/svg/copy.svg": "f0e960f2405cea12a08c1d1279845687",
"assets/assets/svg/copy_icon.svg": "33645eddcfcb98fee495e54a9adb2ead",
"assets/assets/svg/copy_tick.svg": "3cb48c141e79931559dcd102783f4341",
"assets/assets/svg/cross.svg": "fb0656035eddb056d8fa7b4f34781956",
"assets/assets/svg/dashboard.svg": "bfe10a8917139502f9b85da1307a3d17",
"assets/assets/svg/database_icon.svg": "a175d8a5b17bc37355849e8ae686c638",
"assets/assets/svg/db_background.svg": "46ff426226b32e0cfb61a5fc779ee6f2",
"assets/assets/svg/delete.svg": "ae7983857814249de3dba00e7b6e91ba",
"assets/assets/svg/deletes.svg": "2836171ea527fbbbc6b3524c2c3469e3",
"assets/assets/svg/delete_icon.svg": "8b7aae0dfc59d664aadd496058c44aa1",
"assets/assets/svg/direction_up.svg": "62e34f3280677058ad690fe5cece242c",
"assets/assets/svg/domain.svg": "807e3a5c5edfee159883a0b5db0b4c45",
"assets/assets/svg/dot.svg": "29b52e84226617bd0955f609beed27b5",
"assets/assets/svg/down_arrow.svg": "c3080e173abaa87e89bf1d69ad72c66b",
"assets/assets/svg/dragging_icon.svg": "effa84310461dec404c9948f12a3b287",
"assets/assets/svg/drag_icon.svg": "03845e44855eacd89dd46c18f392a0d6",
"assets/assets/svg/edit.svg": "a69cb510be7ae6c454a8769b92cde855",
"assets/assets/svg/edit_icon.svg": "035775c32b5f0ff30e35d4ffe7776355",
"assets/assets/svg/edit_underline.svg": "258d83b01e02fb7f1bbfede65216e2ed",
"assets/assets/svg/email_general.svg": "a35ad4fabe6dc23cd9674b570e2c1a35",
"assets/assets/svg/email_notification.svg": "3891e9bc148e87f8ac32e9481faf6030",
"assets/assets/svg/even_contact.svg": "a544c0e790fdc2eebf2b1dbfd3499887",
"assets/assets/svg/expand_icon.svg": "ff28ef4201afddb960c4ec8c67f75b90",
"assets/assets/svg/export.svg": "bdbf67d4693a547f2ba777323cb94ef9",
"assets/assets/svg/eye_icon.svg": "4b758cd5ca9d1c3260e476de2432680e",
"assets/assets/svg/facebook_logo.svg": "a826417e4442bb161b01f3f3515c802a",
"assets/assets/svg/favicon1.svg": "acdba5b955eba04015400e8c97980831",
"assets/assets/svg/file_plus.svg": "c4075a0fe19ae1db0bb20f8c8728bd3b",
"assets/assets/svg/folder.svg": "a668633b4b6ec7312bf18f0caba6a47b",
"assets/assets/svg/folder2.svg": "24df6cdc4f9cfc3b1a148a5774bd0a72",
"assets/assets/svg/folder_minus.svg": "894c03a41ed5f0117e6235b970f7eee5",
"assets/assets/svg/folder_plus.svg": "3658cd00e33b3af070ff968bf8a55573",
"assets/assets/svg/general_setup.svg": "1a36197b23d08a6f384bd8bb1f8f6068",
"assets/assets/svg/google_icon.svg": "b1f30233ba6d12908f4bb70fc2def004",
"assets/assets/svg/grid1.svg": "822bdbcd173b54d9e40b1a656d04526c",
"assets/assets/svg/grid2.svg": "37da0f0fb0b742d7d998b41f8b196c3b",
"assets/assets/svg/grid3.svg": "f025be6707414cec9bf794daf0ba837e",
"assets/assets/svg/grid4.svg": "e4e480ea4413e05f5379aef41dd3380b",
"assets/assets/svg/grid5.svg": "22af1e807c7a862eb39163b96fb955a8",
"assets/assets/svg/grid6.svg": "da5eeae34e23992ac17ddd83863223fa",
"assets/assets/svg/horizontal_menu.svg": "2d22dc251c75ca47a22a4d93c6f912a5",
"assets/assets/svg/i-phone_new.svg": "afa1722d23b41d55f402dfccb570d595",
"assets/assets/svg/icon_arrow_down.svg": "c29be8ad8bc8ec7b951703bb8df49c62",
"assets/assets/svg/icon_home.svg": "3c57e37fb8d788da5807fa31970a68ea",
"assets/assets/svg/icon_maximize.svg": "f5582c29c3f05b52420f54ef3be9e6c7",
"assets/assets/svg/icon_more.svg": "6e24eddaeda0e8e34b42018d85fb44ff",
"assets/assets/svg/icon_notification.svg": "3cad005d96f626f23172a8ae18a0ab60",
"assets/assets/svg/icon_reload.svg": "60e220c8f750cb76c67fb6882427538b",
"assets/assets/svg/icon_search.svg": "52d17f09853c8fbdde8295c0cfdb6161",
"assets/assets/svg/image_load_faild.svg": "098cc65bce2d3fb2b2146c2b6e6b0575",
"assets/assets/svg/import.svg": "d65383a1e7e34ac80e461074111150e8",
"assets/assets/svg/info.svg": "9ac60542cd391689cf1717802f3d244e",
"assets/assets/svg/information.svg": "7ad134f06b13d1d9595ce2656e565356",
"assets/assets/svg/insert.svg": "f419e9c2ece9fd0c2bc23985748332a4",
"assets/assets/svg/kuick_logo.svg": "e258134eb2a2aa0f34c4a6d81ff354e1",
"assets/assets/svg/kuick_logo_light.svg": "eab213169d507478e7ab45e705ac8eca",
"assets/assets/svg/left_angle_triangle.svg": "a1e99d8c4278a9bed698d4117635f8fa",
"assets/assets/svg/light_delete_icon.svg": "9d6ec8926bf98ca099388aedaf61d776",
"assets/assets/svg/lock.svg": "bf7158ae8338615c03c2ff42d14cd523",
"assets/assets/svg/maximize.svg": "59ec94ef62f7144717595fbca0c39243",
"assets/assets/svg/max_icon.svg": "03331a820ed6932016862f8bf9bedd45",
"assets/assets/svg/max_icons.svg": "a52ed6b119d3f6b8f21134453312dbe5",
"assets/assets/svg/members.svg": "aabd5564c4e3e08d8b8e0a6d5404e9a8",
"assets/assets/svg/menu.svg": "5549f2529c0ebd452e09825fad55938e",
"assets/assets/svg/minus.svg": "792b1fd68064a053b249f11d9730fe40",
"assets/assets/svg/min_icon.svg": "5600afe25f1653f86ce27995ed1187a4",
"assets/assets/svg/mobile_top.svg": "aa5ccfcf2d4e81152b06f3099b791e06",
"assets/assets/svg/moon_dark.svg": "70950e4a0abfce01cdd1a98008019bc4",
"assets/assets/svg/moon_light.svg": "9c952b4981cb79f7f4087f7790747a54",
"assets/assets/svg/more_new.svg": "ca90925ccdd7870f41db556e2337f456",
"assets/assets/svg/mouse_pointer.svg": "be402c29a8c3d4a0784ac0546926823f",
"assets/assets/svg/move_column.svg": "e58d20df5d88fb8a4a0f664de15ddd3b",
"assets/assets/svg/my_diagram.svg": "a229f6f6bb0db2fcdd5a9b65bedf5403",
"assets/assets/svg/note_edit.svg": "d302027aa71a9303c44e76992eedc3ad",
"assets/assets/svg/notification.svg": "6451a3afd06f992fe3c9c950f40ce6ad",
"assets/assets/svg/notification_alerts.svg": "a38a097c966d69092dd16e648fb6a70f",
"assets/assets/svg/no_data_found.svg": "632541e1e95f3369de20def289e771c7",
"assets/assets/svg/no_data_found1.svg": "ef9b3d16ef79b599c13443ea2993ba53",
"assets/assets/svg/n_image.svg": "32c1bf4f858f278647ce4d47e5f69906",
"assets/assets/svg/plus.svg": "ff25837704f9f988412f917856323d07",
"assets/assets/svg/plus_icon.svg": "958ce8efb5a41bd8c04d6b1852effcb0",
"assets/assets/svg/power.svg": "e9c36558848626846b504a8c41aa34dd",
"assets/assets/svg/print.svg": "814b1afe43f0a9d77d4f21f8e5bb8948",
"assets/assets/svg/print_frame.svg": "db3e2bfcd0a443c568d12e5bd9fb7fbc",
"assets/assets/svg/query.svg": "d8de93a6c65a2b3295a1162c12864f3f",
"assets/assets/svg/redo.svg": "b19696563c3c661ca2598cff34cb311d",
"assets/assets/svg/remove.svg": "cf1b7995acdd355881d61f5802ff20bb",
"assets/assets/svg/restore.svg": "10f0fef26e81b726e6bcdb3a5534db8a",
"assets/assets/svg/rounded_cross.svg": "c272ddb969700d3b7ae1836439460ce7",
"assets/assets/svg/rounded_tick.svg": "cbb9dc91a3ee2c416e3b16d7d369b06e",
"assets/assets/svg/schema_icon.svg": "30fa335171a2c43954fa709450c2d32f",
"assets/assets/svg/search2.svg": "19446eebd559e773f70cf888153132fa",
"assets/assets/svg/security.svg": "30373aa328d69b5b448305cfe21e4be9",
"assets/assets/svg/seo.svg": "a99e0008fc1fc07e07b44797e5152713",
"assets/assets/svg/setting.svg": "639749acdf0fbd575e75ffd98cb34427",
"assets/assets/svg/settings.svg": "333d7b96d20ca480715b2e4529e13dee",
"assets/assets/svg/setting_icon.svg": "d442c18473c77fe1b130a295593ed516",
"assets/assets/svg/share.svg": "bf145dd5341dbe7978d6e7db234d4d78",
"assets/assets/svg/sign_out.svg": "ab1736c0e63fcae7008ce963b12ea6b6",
"assets/assets/svg/sql.svg": "bf3f36a3f6c1732b589b56270cd8d87c",
"assets/assets/svg/star.svg": "0c89e7edadd596d345afdc4d0e6f7dbd",
"assets/assets/svg/star1.svg": "051f907a38c72421d7616dc7854c727b",
"assets/assets/svg/structure.svg": "b72c69f3c28c194af6f0d9b56daac119",
"assets/assets/svg/table.svg": "24bef0401c97bf11b68ad732ded69ab5",
"assets/assets/svg/tablename_icon.svg": "5dd590defa8db1c5a0bd248b9bb98b15",
"assets/assets/svg/tabler_icon_search.svg": "f6012d97ae0a2d05b10021e0dbf94e37",
"assets/assets/svg/tables_icon.svg": "45e40b111c4a06c8483c05477cda5ebd",
"assets/assets/svg/table_icon.svg": "af83a351f1d98abfa94eff7697953cec",
"assets/assets/svg/team.svg": "5bf91a539679864f00a579ecc94c0284",
"assets/assets/svg/tick.svg": "3613e3e5c9c1345a7dd1d79bff0ead79",
"assets/assets/svg/t_icon.svg": "427236b39f93c6979bf694a10212eca4",
"assets/assets/svg/upload.svg": "5859802aac7c43044abaa871ec7a7429",
"assets/assets/svg/upload_logo.svg": "c38339d95d3c164be0744a2dd1ed550a",
"assets/assets/svg/upload_photo.svg": "c334a4ce1b8f5416f2e6062d62d2ff33",
"assets/assets/svg/upload_photo_light.svg": "880658496db156a707494ef4da3d3def",
"assets/assets/svg/up_down_arrow.svg": "533de5809b5ae91643f87a961be5f219",
"assets/assets/svg/vertical_dot.svg": "635cb04188edba6cb480fcfd4fd8bfeb",
"assets/assets/svg/visibility.svg": "d70f17e9994189c009363105f777a907",
"assets/assets/svg/visibility_off.svg": "89e17652d4ce83518c59a7f8c3c2cd60",
"assets/assets/svg/windows_new.svg": "d08dbafaf273ed04aff52d43954c48a1",
"assets/assets/svg/workspaces.svg": "26ec80cad3934bf1f35caa7eb877bb4e",
"assets/assets/welcome_sql.png": "9c85892dd0e2af676e677a4bbac151f0",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "560041f4e0a109ed9949574929a497c5",
"assets/NOTICES": "42b1ef0ea8ee57d9953ddc381348a23c",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/flutter_dropzone_web/assets/flutter_dropzone.js": "dddc5c70148f56609c3fb6b29929388e",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"bf156437": "70f4b1d24226f33e170461f70732a740",
"canvaskit/canvaskit.js": "86e461cf471c1640fd2b461ece4589df",
"canvaskit/canvaskit.js.symbols": "68eb703b9a609baef8ee0e413b442f33",
"canvaskit/canvaskit.wasm": "efeeba7dcc952dae57870d4df3111fad",
"canvaskit/chromium/canvaskit.js": "34beda9f39eb7d992d46125ca868dc61",
"canvaskit/chromium/canvaskit.js.symbols": "5a23598a2a8efd18ec3b60de5d28af8f",
"canvaskit/chromium/canvaskit.wasm": "64a386c87532ae52ae041d18a32a3635",
"canvaskit/skwasm.js": "f2ad9363618c5f62e813740099a80e63",
"canvaskit/skwasm.js.symbols": "80806576fa1056b43dd6d0b445b4b6f7",
"canvaskit/skwasm.wasm": "f0dfd99007f989368db17c9abeed5a49",
"canvaskit/skwasm_st.js": "d1326ceef381ad382ab492ba5d96f04d",
"canvaskit/skwasm_st.js.symbols": "c7e7aac7cd8b612defd62b43e3050bdd",
"canvaskit/skwasm_st.wasm": "56c3973560dfcbf28ce47cebe40f3206",
"favicon.png": "0e5b43db0828f021a2bd90d69ebdf524",
"flutter.js": "76f08d47ff9f5715220992f993002504",
"flutter_bootstrap.js": "8c879c15e612bd54b2df553e0f9be03a",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "08306d8dbd6bfa3d981b91868f7defd3",
"/": "08306d8dbd6bfa3d981b91868f7defd3",
"main.dart.js": "70f4b1d24226f33e170461f70732a740",
"manifest.json": "eb74412c93ecc685cd0f2a71937a4af8",
"version.json": "32239cff50291da719c80199ddaa073d"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
