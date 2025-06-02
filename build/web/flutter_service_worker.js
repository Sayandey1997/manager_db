'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"2fb5af30": "7feff82ca215f678309edb91d9269225",
"35f8396b": "7feff82ca215f678309edb91d9269225",
"assets/AssetManifest.bin": "fc84ee33728cb71e989c50a6e8ba28be",
"assets/AssetManifest.bin.json": "4be778ba6ac6c7aa39076e63aac4d893",
"assets/AssetManifest.json": "1d648b2a5ea191038bcf2c6fd7efc315",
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
"assets/assets/svg/calendar.svg": "149dd470898e459185c9488e6ccbc67b",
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
"assets/assets/svg/dragging_icon.svg": "dfdb7ecd73c181fcc8bbf4694953f9f7",
"assets/assets/svg/drag_icon.svg": "3fcf41cf52f9738e55a041274ab3448b",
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
"assets/assets/svg/minus.svg": "6c15346c00f9254d21adb03668ef8110",
"assets/assets/svg/min_icon.svg": "c4c56d3347a995a0f3e82f07f1957e74",
"assets/assets/svg/moon_dark.svg": "39e0eb2ce8a2b0a6e4700108026339db",
"assets/assets/svg/moon_light.svg": "42c1ef914440dcd386b74b7efb79dddb",
"assets/assets/svg/mouse_pointer.svg": "be402c29a8c3d4a0784ac0546926823f",
"assets/assets/svg/move_column.svg": "046b6196497fdcaf72200fe42b088553",
"assets/assets/svg/my_diagram.svg": "51328fba9d3c2c8088653e409a72995e",
"assets/assets/svg/note_edit.svg": "d302027aa71a9303c44e76992eedc3ad",
"assets/assets/svg/notification.svg": "d6dda7cf7b07b0b2ed3892d03e5b4824",
"assets/assets/svg/no_data_found.svg": "aa9f9fef8c3adb596b891383340d6592",
"assets/assets/svg/n_image.svg": "3c15bbf8b74f77fa22575bfabc4bc71d",
"assets/assets/svg/plus.svg": "ff25837704f9f988412f917856323d07",
"assets/assets/svg/plus_icon.svg": "3b8bdb0166dbeeb15bd1604fad92769c",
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
"assets/assets/svg/visibility.svg": "d70f17e9994189c009363105f777a907",
"assets/assets/svg/visibility_off.svg": "89e17652d4ce83518c59a7f8c3c2cd60",
"assets/assets/welcome_sql.png": "9c85892dd0e2af676e677a4bbac151f0",
"assets/FontManifest.json": "dc3d03800ccca4601324923c0b1d6d57",
"assets/fonts/MaterialIcons-Regular.otf": "0ee5241a6e2a8a0b6f5f657781f39749",
"assets/NOTICES": "2e939c7ab7b3cf3f89993adc55da3347",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/flutter_dropzone_web/assets/flutter_dropzone.js": "dddc5c70148f56609c3fb6b29929388e",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/20dd3b8c": "86e461cf471c1640fd2b461ece4589df",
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
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "76f08d47ff9f5715220992f993002504",
"flutter_bootstrap.js": "81493ab45426d4a2193d70b4db416edc",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "e563b2cc7fd46a5b2dc3a02c086d72c2",
"/": "e563b2cc7fd46a5b2dc3a02c086d72c2",
"main.dart.js": "7feff82ca215f678309edb91d9269225",
"manifest.json": "1f131c8f801bd0b7acc8d9406f2c559d",
"version.json": "41d415fc5353d369298d18ac6ed72514"};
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
