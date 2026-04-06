<template>
  <div>
    <section class="section">
      <div class="wrap">
        <h1>Зеркало ROS&nbsp;2</h1>
        <p class="sub">
          <a href="https://mirror.ru-ros.org" target="_blank" rel="noopener">mirror.ru-ros.org</a>
          — копия <a href="https://packages.ros.org" target="_blank" rel="noopener">packages.ros.org</a>,
          синхронизируется каждые 6 часов. GPG-подпись OSRF не изменяется.
        </p>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Почему безопасно</h2>
        <dl class="facts">
          <div class="fact">
            <dt>GPG-подпись не изменяется</dt>
            <dd>Зеркало копирует файлы без модификации. Каждый пакет подписан ключом OSRF.
              <code>apt</code> проверяет подпись автоматически — изменённый пакет не пройдёт проверку.</dd>
          </div>
          <div class="fact">
            <dt>Открытый исходный код</dt>
            <dd>Скрипты синхронизации опубликованы на
              <a href="https://github.com/ru-ros-org/ru-ros.org" target="_blank" rel="noopener">GitHub</a>.
              Используется <code>rsync</code> напрямую от <code>rsync://packages.ros.org/ros2-main/</code>.</dd>
          </div>
          <div class="fact">
            <dt>Актуальность</dt>
            <dd>Синхронизация запускается 4 раза в сутки (00:00, 06:00, 12:00, 18:00 UTC+3)
              через systemd timer с флагом <code>--delete</code>.</dd>
          </div>
        </dl>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Уже установлен ROS&nbsp;2</h2>
        <p class="mt-sm">
          Определите формат вашего файла конфигурации репозитория:
        </p>

        <div class="step-block">
          <p class="step-label">Вариант A — новый формат <code>ros2.sources</code> (DEB822)</p>
          <p class="step-note">
            Используется начиная с пакета <code>ros2-apt-source</code>.
            Проверьте: <code>ls /etc/apt/sources.list.d/ros2.sources</code>
          </p>
          <CopyButton class="mt-sm" :text="cmd.switchSources"><pre><code>{{ cmd.switchSources }}</code></pre></CopyButton>
        </div>

        <div class="step-block">
          <p class="step-label">Вариант Б — старый формат <code>ros2.list</code></p>
          <p class="step-note">
            Проверьте: <code>ls /etc/apt/sources.list.d/ros2.list</code>
          </p>
          <CopyButton class="mt-sm" :text="cmd.switchList"><pre><code>{{ cmd.switchList }}</code></pre></CopyButton>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Вернуться на оригинальный репозиторий</h2>
        <p class="mt-sm">
          Если зеркало больше не нужно — переключитесь обратно на <code>packages.ros.org</code>.
        </p>

        <div class="step-block">
          <p class="step-label">Вариант A — новый формат <code>ros2.sources</code> (DEB822)</p>
          <CopyButton class="mt-sm" :text="cmd.restoreSources"><pre><code>{{ cmd.restoreSources }}</code></pre></CopyButton>
        </div>

        <div class="step-block">
          <p class="step-label">Вариант Б — старый формат <code>ros2.list</code></p>
          <CopyButton class="mt-sm" :text="cmd.restoreList"><pre><code>{{ cmd.restoreList }}</code></pre></CopyButton>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Установка с нуля</h2>
        <p class="mt-sm">
          Подробная пошаговая инструкция с выбором дистрибутива —
          <NuxtLink to="/install">на странице установки</NuxtLink>.
        </p>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Параметры</h2>
        <table class="info">
          <tr>
            <th>Адрес</th>
            <td><code>https://mirror.ru-ros.org</code></td>
          </tr>
          <tr>
            <th>Источник</th>
            <td><code>rsync://packages.ros.org/ros2-main/</code></td>
          </tr>
          <tr>
            <th>Синхронизация</th>
            <td>каждые 6 часов</td>
          </tr>
          <tr>
            <th>GPG-ключ</th>
            <td>оригинальный OSRF, не изменяется</td>
          </tr>
          <tr>
            <th>ОС</th>
            <td>Ubuntu 16.04–24.04, Debian Buster–Trixie</td>
          </tr>
          <tr>
            <th>Дистрибутивы ROS 2</th>
            <td>Ardent, Bouncy, Crystal, Dashing, Eloquent, Foxy, Galactic, Humble, Iron, Jazzy, Kilted и др.</td>
          </tr>
          <tr>
            <th>Исходный код</th>
            <td><a href="https://gitverse.ru/ru-ros-org/ru-ros.org" target="_blank" rel="noopener">gitverse.ru/ru-ros-org/ru-ros.org</a> | <a href="https://github.com/ru-ros-org/ru-ros.org" target="_blank" rel="noopener">github.com/ru-ros-org/ru-ros.org</a></td>
          </tr>
        </table>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
const cmd = {
  switchSources: `sudo sed -i 's|http://packages.ros.org|https://mirror.ru-ros.org|g' \\\n  /etc/apt/sources.list.d/ros2.sources\nsudo apt update`,
  switchList: `sudo sed -i 's|http://packages.ros.org|https://mirror.ru-ros.org|g' \\\n  /etc/apt/sources.list.d/ros2.list\nsudo apt update`,
  restoreSources: `sudo sed -i 's|https://mirror.ru-ros.org|http://packages.ros.org|g' \\\n  /etc/apt/sources.list.d/ros2.sources\nsudo apt update`,
  restoreList: `sudo sed -i 's|https://mirror.ru-ros.org|http://packages.ros.org|g' \\\n  /etc/apt/sources.list.d/ros2.list\nsudo apt update`,
}
</script>

<style scoped>
.sub {
  margin-top: 0.75rem;
  font-size: 1rem;
  color: var(--muted);
  max-width: 560px;
}
.sub a { color: var(--muted); }
.sub a:hover { color: var(--fg); }

.mt-sm { margin-top: 0.75rem; }

/* Steps */
.step-block {
  margin-top: 2rem;
  padding-top: 2rem;
  border-top: 1px solid var(--border);
}
.step-block:first-child { margin-top: 1.5rem; }

.step-label {
  font-weight: 600;
  font-size: 0.95rem;
  color: var(--fg);
}

.step-note {
  margin-top: 0.25rem;
  font-size: 0.875rem;
  color: var(--muted);
}

/* Facts */
.facts {
  margin-top: 1.5rem;
  display: flex;
  flex-direction: column;
}

.fact {
  padding: 1.1rem 0;
  border-top: 1px solid var(--border);
  display: grid;
  grid-template-columns: 185px 1fr;
  gap: 0.25rem 2rem;
  align-items: baseline;
}
.fact:last-child { border-bottom: 1px solid var(--border); }

dt { font-weight: 600; font-size: 0.875rem; color: var(--fg); }
dd { font-size: 0.875rem; color: var(--muted); }

/* Info table */
.info {
  margin-top: 1.25rem;
  width: 100%;
  border-collapse: collapse;
  font-size: 0.875rem;
}
.info tr { border-top: 1px solid var(--border); }
.info tr:last-child { border-bottom: 1px solid var(--border); }
.info th {
  text-align: left;
  font-weight: 600;
  padding: 0.7rem 1.5rem 0.7rem 0;
  color: var(--fg);
  white-space: nowrap;
  vertical-align: top;
  width: 160px;
}
.info td {
  padding: 0.7rem 0;
  color: var(--muted);
}

@media (max-width: 520px) {
  .fact { grid-template-columns: 1fr; gap: 0.2rem; }
  .info th { display: block; padding-bottom: 0; }
  .info td { display: block; padding-top: 0.2rem; }
}
</style>
