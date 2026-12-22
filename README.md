# DREAMLOG v2 — личный облачный дневник

## Функции
- Регистрация по электронной почте и паролю.
- Вход и выход из аккаунта.
- Сброс пароля по электронной почте.
- Сны сохраняются в Supabase и привязаны к аккаунту.
- Row Level Security (RLS) ограничивает доступ владельцем записи.
- Локальный кэш остаётся на устройстве.

## Подключение Supabase
1. Создай проект на https://supabase.com/dashboard .
2. В Authentication -> Providers -> Email включи Email provider. Можно оставить подтверждение почты включённым.
3. В Authentication -> URL Configuration добавь адрес опубликованного сайта в Site URL и Redirect URLs, например `https://USERNAME.github.io/dreamlog/`.
4. Открой SQL Editor и выполни содержимое `supabase-setup.sql`.
5. В Project Settings -> API (или Connect) скопируй Project URL и Publishable key (`sb_publishable_...`; допустим также legacy `anon` key). Никогда не используй `service_role` или secret key в браузере.
6. В `index.html` найди `SUPABASE_URL` и `SUPABASE_KEY`, замени две строки-заглушки на свои значения.
7. Загрузи обновлённые `index.html`, `sw.js`, `README.md` и `supabase-setup.sql` в корень GitHub-репозитория и дождись публикации.

## Безопасность
В браузере разрешено использовать только Supabase Project URL и Publishable/anon key. Таблица защищена RLS-политиками, поэтому пользователь может читать и менять только записи, у которых `user_id` совпадает с его `auth.uid()`. Никогда не публикуй `service_role`/secret key.

## Миграция старых записей
Если на устройстве остались записи из предыдущей версии, при первом входе они автоматически отправятся в аккаунт, в который выполнен вход. Поэтому на общем устройстве не входи в чужой аккаунт до переноса/экспорта своих старых записей.
