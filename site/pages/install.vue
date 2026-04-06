<template>
  <div>
    <section class="section">
      <div class="wrap">
        <h1>Установка ROS&nbsp;2 на Ubuntu</h1>
        <p class="sub">
          Перевод официальной документации
          <a href="https://docs.ros.org/en/jazzy/Installation/Ubuntu-Install-Debs.html" target="_blank" rel="noopener">docs.ros.org</a>.
        </p>

        <div class="distro-tabs mt">
          <button
            v-for="d in distros"
            :key="d.id"
            :class="['dtab', { 'dtab--on': activeDistro === d.id }]"
            @click="activeDistro = d.id"
          >
            {{ d.label }}
            <span v-if="d.eol" class="eol">EOL</span>
          </button>
        </div>

        <p v-if="currentDistro.eol" class="warn mt-sm">
          {{ currentDistro.label }} достиг конца жизненного цикла (EOL) и больше не получает обновлений безопасности.
          Для новых проектов рекомендуется использовать
          <button class="inline-link" @click="activeDistro = 'jazzy'">Jazzy</button> или
          <button class="inline-link" @click="activeDistro = 'kilted'">Kilted</button>.
        </p>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Шаг 1 — настройка локали</h2>
        <p class="mt-sm">
          Убедитесь, что система использует локаль с поддержкой UTF-8.
          В минимальных окружениях (Docker и т.п.) это может быть не так.
        </p>
        <CopyButton class="mt-sm" :text="cmd.locale"><pre><code>{{ cmd.locale }}</code></pre></CopyButton>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Шаг 2 — включите репозиторий Universe</h2>
        <CopyButton class="mt-sm" :text="cmd.universe"><pre><code>{{ cmd.universe }}</code></pre></CopyButton>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Шаг 3 — добавьте репозиторий ROS&nbsp;2</h2>

        <div class="mirror-toggle">
          <label class="toggle-label">
            <input type="checkbox" v-model="useMirror" />
            <span>Использовать зеркало <strong>mirror.ru-ros.org</strong></span>
          </label>
          <p v-if="useMirror" class="toggle-note">
            Зеркало синхронизируется с packages.ros.org каждые 6 часов.
            GPG-подпись пакетов не изменяется — <NuxtLink to="/mirror">подробнее</NuxtLink>.
          </p>
        </div>

        <template v-if="currentDistro.modern">
          <p class="mt-sm">
            Установите пакет <code>ros2-apt-source</code> — он автоматически добавит репозиторий и GPG-ключ OSRF:
          </p>
          <CopyButton class="mt-sm" :text="cmd.aptSource"><pre><code>{{ cmd.aptSource }}</code></pre></CopyButton>

          <template v-if="useMirror">
            <p class="mt-sm">Переключите установленный репозиторий на зеркало:</p>
            <CopyButton class="mt-sm" :text="cmd.switchMirror"><pre><code>{{ cmd.switchMirror }}</code></pre></CopyButton>
          </template>
        </template>

        <template v-else>
          <p class="mt-sm">
            Для {{ currentDistro.label }} пакет <code>ros2-apt-source</code> недоступен.
            Добавьте репозиторий вручную:
          </p>
          <CopyButton class="mt-sm" :text="cmd.manualRepo"><pre><code>{{ cmd.manualRepo }}</code></pre></CopyButton>
        </template>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Шаг 4 — установите ROS&nbsp;2</h2>
        <p class="mt-sm">Обновите индекс пакетов и систему:</p>
        <CopyButton class="mt-sm" :text="cmd.update"><pre><code>{{ cmd.update }}</code></pre></CopyButton>

        <p class="mt-sm">Выберите вариант установки:</p>

        <div class="install-variants">
          <div class="variant">
            <p class="step-label">Desktop (рекомендуется)</p>
            <p class="step-note">ROS, RViz, демо-пакеты, туториалы.</p>
            <CopyButton :text="cmd.desktop"><pre><code>{{ cmd.desktop }}</code></pre></CopyButton>
          </div>
          <div class="variant">
            <p class="step-label">ROS Base</p>
            <p class="step-note">Только библиотеки коммуникации и CLI-инструменты. Без GUI.</p>
            <CopyButton :text="cmd.base"><pre><code>{{ cmd.base }}</code></pre></CopyButton>
          </div>
        </div>

        <p class="mt-sm step-note">
          Дополнительно — инструменты разработки (компиляторы, colcon, rosdep):
        </p>
        <CopyButton class="mt-sm" :text="cmd.devTools"><pre><code>{{ cmd.devTools }}</code></pre></CopyButton>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Шаг 5 — настройте окружение</h2>
        <p class="mt-sm">
          После установки добавьте source в конфигурацию shell,
          чтобы не вводить команду каждый раз:
        </p>
        <CopyButton class="mt-sm" :text="cmd.envSetup"><pre><code>{{ cmd.envSetup }}</code></pre></CopyButton>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Проверка установки</h2>
        <p class="mt-sm">
          Если установлен <code>ros-{{ currentDistro.ros }}-desktop</code>,
          запустите классический пример talker/listener:
        </p>
        <CopyButton class="mt-sm" :text="cmd.talker"><pre><code>{{ cmd.talker }}</code></pre></CopyButton>
        <CopyButton class="mt-sm" :text="cmd.listener"><pre><code>{{ cmd.listener }}</code></pre></CopyButton>
        <p class="mt-sm step-note">
          Если <code>talker</code> выводит <em>Publishing</em>, а <code>listener</code> — <em>I heard</em>,
          установка прошла успешно.
        </p>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2>Удаление</h2>
        <CopyButton class="mt-sm" :text="cmd.remove"><pre><code>{{ cmd.remove }}</code></pre></CopyButton>
        <p class="mt-sm step-note">Также удалите конфигурацию репозитория:</p>
        <CopyButton class="mt-sm" :text="cmd.removeRepo"><pre><code>{{ cmd.removeRepo }}</code></pre></CopyButton>
      </div>
    </section>
  </div>
</template>

<script setup lang="ts">
const distros = [
  { id: 'kilted',   label: 'Kilted',   ros: 'kilted',   suite: 'noble',  modern: true,  eol: false },
  { id: 'jazzy',    label: 'Jazzy',    ros: 'jazzy',    suite: 'noble',  modern: true,  eol: false },
  { id: 'humble',   label: 'Humble',   ros: 'humble',   suite: 'jammy',  modern: true,  eol: false },
  { id: 'iron',     label: 'Iron',     ros: 'iron',     suite: 'jammy',  modern: true,  eol: true  },
  { id: 'foxy',     label: 'Foxy',     ros: 'foxy',     suite: 'focal',  modern: true,  eol: true  },
  { id: 'galactic', label: 'Galactic', ros: 'galactic', suite: 'focal',  modern: true,  eol: true  },
]

const activeDistro = ref('jazzy')
const useMirror = ref(true)
const currentDistro = computed(() => distros.find(d => d.id === activeDistro.value)!)

const repoBase = computed(() =>
  useMirror.value ? 'https://mirror.ru-ros.org' : 'http://packages.ros.org'
)

const cmd = computed(() => {
  const ros = currentDistro.value.ros
  const suite = currentDistro.value.suite

  return {
    locale: `locale  # проверьте наличие UTF-8\n\nsudo apt update && sudo apt install locales\nsudo locale-gen en_US en_US.UTF-8\nsudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8\nexport LANG=en_US.UTF-8\n\nlocale  # убедитесь что настройки применились`,

    universe: `sudo apt install software-properties-common\nsudo add-apt-repository universe`,

    aptSource: `sudo apt update && sudo apt install curl -y\nexport ROS_APT_SOURCE_VERSION=$(curl -s https://api.github.com/repos/ros-infrastructure/ros-apt-source/releases/latest \\\n  | grep -F "tag_name" | awk -F'"' '{print $4}')\ncurl -L -o /tmp/ros2-apt-source.deb \\\n  "https://github.com/ros-infrastructure/ros-apt-source/releases/download/\${ROS_APT_SOURCE_VERSION}/ros2-apt-source_\${ROS_APT_SOURCE_VERSION}.\$(. /etc/os-release && echo \${UBUNTU_CODENAME:-\${VERSION_CODENAME}})_all.deb"\nsudo dpkg -i /tmp/ros2-apt-source.deb`,

    switchMirror: `sudo sed -i 's|http://packages.ros.org|https://mirror.ru-ros.org|g' \\\n  /etc/apt/sources.list.d/ros2.sources`,

    manualRepo: `sudo apt install curl gnupg\nsudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key \\\n  -o /usr/share/keyrings/ros-archive-keyring.gpg\n\necho "deb [arch=\$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] \\\n  ${repoBase.value}/ros2/ubuntu \\\n  ${suite} main" \\\n  | sudo tee /etc/apt/sources.list.d/ros2.list > /dev/null`,

    update: `sudo apt update\nsudo apt upgrade`,

    desktop: `sudo apt install ros-${ros}-desktop`,

    base: `sudo apt install ros-${ros}-ros-base`,

    devTools: `sudo apt install ros-dev-tools`,

    envSetup: `# Для bash\necho "source /opt/ros/${ros}/setup.bash" >> ~/.bashrc\nsource ~/.bashrc\n\n# Для zsh\necho "source /opt/ros/${ros}/setup.zsh" >> ~/.zshrc\nsource ~/.zshrc`,

    talker: `# Терминал 1\nsource /opt/ros/${ros}/setup.bash\nros2 run demo_nodes_cpp talker`,

    listener: `# Терминал 2\nsource /opt/ros/${ros}/setup.bash\nros2 run demo_nodes_py listener`,

    remove: `sudo apt remove '~nros-${ros}-*' && sudo apt autoremove`,

    removeRepo: `sudo apt remove ros2-apt-source\nsudo apt update && sudo apt autoremove && sudo apt upgrade`,
  }
})
</script>

<style scoped>
.sub {
  margin-top: 0.75rem;
  color: var(--muted);
  max-width: 580px;
}

.mt { margin-top: 1rem; }
.mt-sm { margin-top: 0.75rem; }

/* Distro tabs */
.distro-tabs {
  display: flex;
  gap: 0.375rem;
  flex-wrap: wrap;
}

.dtab {
  display: flex;
  align-items: center;
  gap: 0.4rem;
  padding: 0.3rem 0.85rem;
  border: 1px solid var(--border);
  border-radius: 4px;
  background: none;
  color: var(--muted);
  font-size: 0.85rem;
  font-weight: 500;
  cursor: pointer;
  font-family: var(--font);
  transition: color 0.1s, border-color 0.1s;
}
.dtab:hover { color: var(--fg); border-color: var(--fg); }
.dtab--on { color: var(--fg); border-color: var(--fg); }

.eol {
  font-size: 0.7rem;
  font-weight: 600;
  color: var(--muted);
  border: 1px solid var(--border);
  border-radius: 3px;
  padding: 0.05rem 0.3rem;
  text-transform: uppercase;
  letter-spacing: 0.04em;
}

.warn {
  font-size: 0.875rem;
  color: var(--muted);
  border-left: 3px solid var(--border);
  padding-left: 0.85rem;
}

.inline-link {
  background: none;
  border: none;
  padding: 0;
  color: var(--accent);
  cursor: pointer;
  font-size: inherit;
  font-family: inherit;
  text-decoration: underline;
  text-underline-offset: 3px;
}

.mirror-toggle {
  margin-top: 1rem;
  padding: 0.85rem 1rem;
  border: 1px solid var(--border);
  border-radius: 6px;
  background: var(--mono-bg);
}

.toggle-label {
  display: flex;
  align-items: center;
  gap: 0.6rem;
  cursor: pointer;
  font-size: 0.9rem;
  color: var(--fg);
}

.toggle-label input[type="checkbox"] {
  width: 1rem;
  height: 1rem;
  cursor: pointer;
  accent-color: var(--accent);
  flex-shrink: 0;
}

.toggle-note {
  margin-top: 0.5rem;
  font-size: 0.825rem;
  color: var(--muted);
  padding-left: 1.6rem;
}

/* Install variants */
.install-variants {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 0;
  margin-top: 1rem;
  border: 1px solid var(--border);
  border-radius: 6px;
  overflow: hidden;
}

.variant {
  display: flex;
  flex-direction: column;
  padding: 1rem 1.25rem;
  border-right: 1px solid var(--border);
}
.variant:last-child { border-right: none; }

.variant :deep(.code-block) {
  margin-top: auto;
  padding-top: 0.75rem;
}

.step-label {
  font-weight: 600;
  font-size: 0.9rem;
  color: var(--fg);
}

.step-note {
  margin-top: 0.25rem;
  font-size: 0.825rem;
  color: var(--muted);
}

@media (max-width: 540px) {
  .install-variants { grid-template-columns: 1fr; }
}
</style>
