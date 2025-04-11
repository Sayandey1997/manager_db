'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"332f112b": "0ba9027648badca9170591e917e148b3",
"79d74b0f": "0ba9027648badca9170591e917e148b3",
"a410f982": "0ba9027648badca9170591e917e148b3",
"assets/AssetManifest.bin": "f482a53eba3d2e9e741d00bf8e2da835",
"assets/AssetManifest.bin.json": "4fa55a4049382ebfd0468c07afd520bd",
"assets/AssetManifest.json": "7293197f0694972898881bd5a15dcd4f",
"assets/assets/7c624476": "cb99e324c3a8c03eaf765de1bd9bce8b",
"assets/assets/964cf35f": "cb99e324c3a8c03eaf765de1bd9bce8b",
"assets/assets/d542bfd5": "cb99e324c3a8c03eaf765de1bd9bce8b",
"assets/assets/icons/color_image.png": "aea8b8628bf1727664bc73010c87653d",
"assets/assets/icons/db_background.png": "673dc31b181bdbb8af9aab60afa6df3c",
"assets/assets/icons/db_background_common.png": "673dc31b181bdbb8af9aab60afa6df3c",
"assets/assets/icons/edit.png": "4db4702c1144f04aab9fe1202b30dd87",
"assets/assets/login_pic.png": "cb99e324c3a8c03eaf765de1bd9bce8b",
"assets/assets/no_results.png": "e61d04ab7ba349ff5740c87973489255",
"assets/assets/svg/apple_logo.svg": "136f3cf2609e7821866238b6602a6e2b",
"assets/assets/svg/arrow_down.svg": "894a714b25035e873d976e5b65168950",
"assets/assets/svg/auto.svg": "dcaf478498ffe3e22f69b38c1d4aa606",
"assets/assets/svg/back_refresh.svg": "2ac98e65af60d816e737538de55a88a1",
"assets/assets/svg/battery.svg": "edb03b495f42a5fd129f3990c906fa07",
"assets/assets/svg/browser.svg": "e89cfe6a997457b371dd065d7f41ac07",
"assets/assets/svg/browser_display.svg": "5c48a61eb48a2dd316cc4691b1b0ca73",
"assets/assets/svg/checkmark.svg": "66bbd25ac61140d94b42c026a4101658",
"assets/assets/svg/checkmark_2.svg": "2b2c65845a52628377eba0eec3b81422",
"assets/assets/svg/clear.svg": "bb22e7f367462e26debf470a117bdd77",
"assets/assets/svg/collapse_icon.svg": "43a212dc006196dd0338387b6dfc18b5",
"assets/assets/svg/color_image.svg": "15d3926900c54234b4bfc472c7880a78",
"assets/assets/svg/column_icon.svg": "e2826d8f54edcd481fa635c669d3f6a7",
"assets/assets/svg/column_id_icon.svg": "d87205424f847b2f157bf3310f9f26c1",
"assets/assets/svg/column_name_icon.svg": "51fe6f226452fc476c356af97312537c",
"assets/assets/svg/comment_image.svg": "86e73340d2b69b56789d83770224f416",
"assets/assets/svg/connector1.svg": "6f8e4ef99940bb46d8586c278de95d1e",
"assets/assets/svg/connector2.svg": "5623b96b802ab466f410404f285e4ad8",
"assets/assets/svg/contact_plus.svg": "f5097e1b9f4d907c216de4b29250d97c",
"assets/assets/svg/copy.svg": "f0e960f2405cea12a08c1d1279845687",
"assets/assets/svg/copy_icon.svg": "0834f8c384102b6d5b503b739e1eccef",
"assets/assets/svg/copy_tick.svg": "3cb48c141e79931559dcd102783f4341",
"assets/assets/svg/cross.svg": "fb0656035eddb056d8fa7b4f34781956",
"assets/assets/svg/dashboard.svg": "cef6b26b172acd69753542dc7a20fc21",
"assets/assets/svg/database_icon.svg": "a175d8a5b17bc37355849e8ae686c638",
"assets/assets/svg/db_background.svg": "49e6afaea36dde8dbaa6457423274948",
"assets/assets/svg/delete.svg": "ae7983857814249de3dba00e7b6e91ba",
"assets/assets/svg/deletes.svg": "9ff8f67c3222067289e4282a0e659213",
"assets/assets/svg/delete_icon.svg": "8b7aae0dfc59d664aadd496058c44aa1",
"assets/assets/svg/direction_up.svg": "62e34f3280677058ad690fe5cece242c",
"assets/assets/svg/dot.svg": "29b52e84226617bd0955f609beed27b5",
"assets/assets/svg/down_arrow.svg": "c3080e173abaa87e89bf1d69ad72c66b",
"assets/assets/svg/edit_icon.svg": "ca5c16c5dbf90b344b1e585887c24565",
"assets/assets/svg/edit_underline.svg": "258d83b01e02fb7f1bbfede65216e2ed",
"assets/assets/svg/even_contact.svg": "7b5687011ac353f0f2445d2daddf79ff",
"assets/assets/svg/expand_icon.svg": "d040849dc38a0b95f2217e83bb7117e6",
"assets/assets/svg/export.svg": "ad9717df1f224999f000e748314ba8ed",
"assets/assets/svg/eye_icon.svg": "4b758cd5ca9d1c3260e476de2432680e",
"assets/assets/svg/facebook_logo.svg": "a826417e4442bb161b01f3f3515c802a",
"assets/assets/svg/file_plus.svg": "5908cf8da673fa13dfe52ebb3f188d64",
"assets/assets/svg/folder.svg": "ea3baf8520044e495a350c7725fc5423",
"assets/assets/svg/folder2.svg": "24df6cdc4f9cfc3b1a148a5774bd0a72",
"assets/assets/svg/folder_minus.svg": "894c03a41ed5f0117e6235b970f7eee5",
"assets/assets/svg/folder_plus.svg": "3658cd00e33b3af070ff968bf8a55573",
"assets/assets/svg/google_icon.svg": "b1f30233ba6d12908f4bb70fc2def004",
"assets/assets/svg/horizontal_menu.svg": "21e68a56403d063d4d9f27ccc0eb4d08",
"assets/assets/svg/icon_arrow_down.svg": "c29be8ad8bc8ec7b951703bb8df49c62",
"assets/assets/svg/icon_home.svg": "3c57e37fb8d788da5807fa31970a68ea",
"assets/assets/svg/icon_maximize.svg": "f5582c29c3f05b52420f54ef3be9e6c7",
"assets/assets/svg/icon_more.svg": "6e24eddaeda0e8e34b42018d85fb44ff",
"assets/assets/svg/icon_notification.svg": "3cad005d96f626f23172a8ae18a0ab60",
"assets/assets/svg/icon_reload.svg": "60e220c8f750cb76c67fb6882427538b",
"assets/assets/svg/icon_search.svg": "52d17f09853c8fbdde8295c0cfdb6161",
"assets/assets/svg/image_load_faild.svg": "098cc65bce2d3fb2b2146c2b6e6b0575",
"assets/assets/svg/import.svg": "d287dae6f485a7d543ed41729f250c1b",
"assets/assets/svg/information.svg": "a201c470219ef7e000e5b98ccec64792",
"assets/assets/svg/insert.svg": "7f0bf4ec1ea399ec71457dddd80242e6",
"assets/assets/svg/kuick_logo.svg": "eb5695c59633a083435f90f2ca5f070a",
"assets/assets/svg/kuick_logo_light.svg": "9abbdbeb6231aa893d3d6c5d2d1fa0d9",
"assets/assets/svg/left_angle_triangle.svg": "fb7948652c57ea38147568e116889c36",
"assets/assets/svg/lock.svg": "9cda2219a115e02e8ff204c52696b055",
"assets/assets/svg/max_icon.svg": "5e1ab9d57ee760099b403fac5a9b99d7",
"assets/assets/svg/max_icons.svg": "f0c616ca28ebc86d25eadca7edf36351",
"assets/assets/svg/menu.svg": "5549f2529c0ebd452e09825fad55938e",
"assets/assets/svg/min_icon.svg": "c4c56d3347a995a0f3e82f07f1957e74",
"assets/assets/svg/moon_dark.svg": "39e0eb2ce8a2b0a6e4700108026339db",
"assets/assets/svg/moon_light.svg": "42c1ef914440dcd386b74b7efb79dddb",
"assets/assets/svg/mouse_pointer.svg": "be402c29a8c3d4a0784ac0546926823f",
"assets/assets/svg/move_column.svg": "046b6196497fdcaf72200fe42b088553",
"assets/assets/svg/my_diagram.svg": "51328fba9d3c2c8088653e409a72995e",
"assets/assets/svg/note_edit.svg": "d302027aa71a9303c44e76992eedc3ad",
"assets/assets/svg/notification.svg": "d6dda7cf7b07b0b2ed3892d03e5b4824",
"assets/assets/svg/n_image.svg": "3c15bbf8b74f77fa22575bfabc4bc71d",
"assets/assets/svg/plus.svg": "ff25837704f9f988412f917856323d07",
"assets/assets/svg/power.svg": "e9c36558848626846b504a8c41aa34dd",
"assets/assets/svg/print.svg": "0aa7e3692d25c0dab7cc634d17c5949d",
"assets/assets/svg/print_frame.svg": "d0bdbbe5cb062c59ce97ce2de81654d3",
"assets/assets/svg/query.svg": "121889e06f7439592743c121836409d6",
"assets/assets/svg/redo.svg": "b19696563c3c661ca2598cff34cb311d",
"assets/assets/svg/remove.svg": "cf1b7995acdd355881d61f5802ff20bb",
"assets/assets/svg/rounded_cross.svg": "c272ddb969700d3b7ae1836439460ce7",
"assets/assets/svg/rounded_tick.svg": "cbb9dc91a3ee2c416e3b16d7d369b06e",
"assets/assets/svg/schema_icon.svg": "30fa335171a2c43954fa709450c2d32f",
"assets/assets/svg/search2.svg": "7769dd4c556f45e4290ade1c631faf0d",
"assets/assets/svg/setting.svg": "d5f2808fc8bb82a98bc50620efaf4e2a",
"assets/assets/svg/share.svg": "c99bbdda1e800321facf3a8198ad8154",
"assets/assets/svg/sql.svg": "a83e5a86a09260bb1b862b2729dae8ad",
"assets/assets/svg/star.svg": "e546e65df0ab44113af244ea56543b29",
"assets/assets/svg/star1.svg": "7df61f200e2a0fd21bee7977a4e61c74",
"assets/assets/svg/structure.svg": "0733651f3470da85153045ad66db43b1",
"assets/assets/svg/table.svg": "5ad84531efe64feb141b19b7e8a444a0",
"assets/assets/svg/tablename_icon.svg": "5dd590defa8db1c5a0bd248b9bb98b15",
"assets/assets/svg/tabler_icon_search.svg": "f6012d97ae0a2d05b10021e0dbf94e37",
"assets/assets/svg/tables_icon.svg": "846d28d6badb00543a46d13a15de5a15",
"assets/assets/svg/table_icon.svg": "af83a351f1d98abfa94eff7697953cec",
"assets/assets/svg/tick.svg": "91796464a4ddb963f6e4c8c910472727",
"assets/assets/svg/t_icon.svg": "e8e95bde53fe0bc6bdd3429d2f1ae65d",
"assets/assets/svg/upload.svg": "5859802aac7c43044abaa871ec7a7429",
"assets/assets/svg/upload_logo.svg": "c38339d95d3c164be0744a2dd1ed550a",
"assets/assets/svg/upload_photo.svg": "c334a4ce1b8f5416f2e6062d62d2ff33",
"assets/assets/svg/upload_photo_light.svg": "880658496db156a707494ef4da3d3def",
"assets/assets/svg/up_down_arrow.svg": "c02cc2fe685955f5d12b68ff451bf8b1",
"assets/assets/svg/vertical_dot.svg": "6f85dcad4e5ba3a183e50ba89b31fa58",
"assets/assets/welcome_sql.png": "9c85892dd0e2af676e677a4bbac151f0",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "f108888eba86eabf53eb66f432772610",
"assets/NOTICES": "16d66c058f8b15b07bd0060223e80f55",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "e986ebe42ef785b27164c36a9abc7818",
"assets/packages/fluttertoast/assets/toastify.css": "a85675050054f179444bc5ad70ffc635",
"assets/packages/fluttertoast/assets/toastify.js": "56e2c9cedd97f10e7e5f1cebd85d53e3",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"c97009c2": "0ba9027648badca9170591e917e148b3",
"c9ac1733": "0ba9027648badca9170591e917e148b3",
"canvaskit/52ffd87d": "3d2a2d663e8c5111ac61a46367f751ac",
"canvaskit/a88cefbe": "38cba9233b92472a36ff011dc21c2c9f",
"canvaskit/canvaskit.js": "c86fbd9e7b17accae76e5ad116583dc4",
"canvaskit/canvaskit.js.symbols": "38cba9233b92472a36ff011dc21c2c9f",
"canvaskit/canvaskit.wasm": "3d2a2d663e8c5111ac61a46367f751ac",
"canvaskit/chromium/canvaskit.js": "43787ac5098c648979c27c13c6f804c3",
"canvaskit/chromium/canvaskit.js.symbols": "4525682ef039faeb11f24f37436dca06",
"canvaskit/chromium/canvaskit.wasm": "f5934e694f12929ed56a671617acd254",
"canvaskit/skwasm.js": "445e9e400085faead4493be2224d95aa",
"canvaskit/skwasm.js.symbols": "741d50ffba71f89345996b0aa8426af8",
"canvaskit/skwasm.wasm": "e42815763c5d05bba43f9d0337fa7d84",
"canvaskit/skwasm.worker.js": "bfb704a6c714a75da9ef320991e88b03",
"canvaskit/skwasm_st.js": "d1326ceef381ad382ab492ba5d96f04d",
"canvaskit/skwasm_st.js.symbols": "c7e7aac7cd8b612defd62b43e3050bdd",
"canvaskit/skwasm_st.wasm": "56c3973560dfcbf28ce47cebe40f3206",
"e66bdb9c": "0ba9027648badca9170591e917e148b3",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "c71a09214cb6f5f8996a531350400a9a",
"icons/938d4fc7": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "99555af675c9cc50ed29211bc5643ae3",
"/": "99555af675c9cc50ed29211bc5643ae3",
"main.dart.js": "0ba9027648badca9170591e917e148b3",
"manifest.json": "bc9612a7c20583375e395e662fd502e2",
"version.json": "a6948179aefa4698bbfb8d66255152cd"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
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
