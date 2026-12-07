# Moodify v0.1
Static browser prototype. Open index.html or serve the directory using a static web server. No build required. 50 real track metadata entries, 12 mood collections, search, artist pages, local favorites/playlists/profile/history, preview player. Preview URLs are requested from iTunes Search API at runtime; network and regional availability are not verified. No audio is bundled. Data currently uses localStorage, not Supabase. Registration, password reset, cloud sync, avatar uploads and deployment are pending. Visual artwork is original CSS abstract art. Next: Supabase schema with RLS and Auth, then deployment and browser testing.

## v0.2 — Supabase
1. Создайте проект Supabase на бесплатном тарифе.
2. В SQL Editor выполните schema.sql.
3. В config.js вставьте Project URL и publishable (или anon) key. Никогда не используйте service_role/secret key.
4. Загрузите содержимое этой папки в GitHub, подключите репозиторий в Vercel (Framework Preset: Other, без команды сборки).
5. В Supabase Authentication → URL Configuration укажите публичный URL Vercel как Site URL и разрешённый redirect URL.
6. Проверьте регистрацию, подтверждение email, вход, восстановление пароля, сохранение избранного и выход. Проверьте из другого браузера и с другим аккаунтом.
Гостевые данные остаются отдельно и не переносятся автоматически в аккаунт. Сервер хранит четыре JSON-набора на пользователя; одновременное редактирование на нескольких устройствах может привести к перезаписи последним сохранением. Реальное подключение и тестирование требуют проекта Supabase.

## v0.3
Новые локальные SVG-обложки настроений, обновлённая цветовая система, адаптивные карточки, загрузка аватара (уменьшается до 192×192 и сохраняется вместе с профилем). Обложки иллюстративные, не официальные фотографии альбомов. Для публикации используйте инструкции v0.2.
