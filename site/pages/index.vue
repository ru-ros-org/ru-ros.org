<template>
  <div>
    <section class="section hero">
      <div class="wrap">
        <h1>Российское сообщество ROS</h1>
        <p class="hero__sub">
          Русскоязычное сообщество разработчиков на
          <a href="https://www.ros.org" target="_blank" rel="noopener">Robot Operating System</a>.
          Обсуждение, помощь, совместные проекты — и зеркало пакетов ROS&nbsp;2 на российской инфраструктуре.
        </p>
      </div>
    </section>

    <section class="section">
      <div class="wrap">
        <h2 class="group-label">Сообщество</h2>
        <div class="cards mt-sm">

          <a href="https://t.me/rosrussia" target="_blank" rel="noopener" class="card">
            <div class="card__head">
              <span class="card__title">Telegram</span>
              <span class="card__arrow">↗</span>
            </div>
            <p class="card__desc">
              Более 5 600 участников. Вопросы, проекты, новости робототехники — всё на русском языке.
            </p>
            <span class="card__meta">t.me/rosrussia</span>
          </a>

          <a href="https://max.ru/join/tQMuZCaeTv4zkxwZZrJ-m55DajZW2knW2lSLBpao8g4" target="_blank" rel="noopener" class="card">
            <div class="card__head">
              <span class="card__title">MAX</span>
              <span class="card__arrow">↗</span>
            </div>
            <p class="card__desc">
              Чат сообщества в российском мессенджере MAX — альтернатива для тех, кто предпочитает отечественные платформы.
            </p>
            <span class="card__meta">max.ru / ROS russia</span>
          </a>

          <a href="https://stepik.org/course/221157" target="_blank" rel="noopener" class="card">
            <div class="card__head">
              <span class="card__title">Курс на Stepik</span>
              <span class="card__arrow">↗</span>
            </div>
            <p class="card__desc">
              Бесплатный курс «ROS 2 — Введение в робототехнику» на русском языке. 35 уроков, от основ до навигации и симуляции.
            </p>
            <span class="card__meta">stepik.org/course/221157</span>
          </a>

        </div>

        <h2 class="group-label mt">Ресурсы</h2>
        <div class="cards mt-sm">

          <NuxtLink to="/install" class="card">
            <div class="card__head">
              <span class="card__title">Установка ROS&nbsp;2</span>
              <span class="card__arrow">→</span>
            </div>
            <p class="card__desc">
              Перевод официальной документации на русский язык. Kilted, Jazzy, Humble и другие дистрибутивы.
            </p>
            <span class="card__meta">docs → /install</span>
          </NuxtLink>

          <NuxtLink to="/mirror" class="card">
            <div class="card__head">
              <span class="card__title">Зеркало ROS&nbsp;2</span>
              <span class="card__arrow">→</span>
            </div>
            <p class="card__desc">
              Копия packages.ros.org на российских серверах. Синхронизируется каждые 6 часов.
            </p>
            <span class="card__meta">mirror.ru-ros.org</span>
          </NuxtLink>

        </div>
      </div>
    </section>

  </div>
</template>

<style scoped>
.hero { padding-top: 4rem; padding-bottom: 3rem; }

.hero__sub {
  margin-top: 0.85rem;
  max-width: 560px;
  font-size: 1rem;
  color: var(--muted);
}
.hero__sub a { color: var(--muted); }
.hero__sub a:hover { color: var(--fg); }

.mt-sm { margin-top: 0.75rem; }
.mt { margin-top: 2rem; }

.group-label {
  font-size: 0.75rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  color: var(--muted);
}

/* Cards */
.cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
  gap: 1px;
  background: var(--border);
  border: 1px solid var(--border);
  border-radius: 8px;
  overflow: hidden;
}

.card {
  display: flex;
  flex-direction: column;
  padding: 1.5rem;
  background: var(--bg);
  text-decoration: none;
  color: inherit;
  transition: background 0.1s;
}
.card:hover { background: var(--mono-bg); }

@media (max-width: 600px) {
  .cards { grid-template-columns: 1fr; }
}

.card__head {
  display: flex;
  justify-content: space-between;
  align-items: baseline;
}

.card__title {
  font-weight: 600;
  font-size: 0.95rem;
  color: var(--fg);
}

.card__arrow {
  color: var(--muted);
  font-size: 0.9rem;
}

.card__desc {
  margin-top: 0.5rem;
  font-size: 0.875rem;
  color: var(--muted);
  line-height: 1.5;
  flex: 1;
}

.card__meta {
  display: block;
  margin-top: 1rem;
  font-size: 0.8rem;
  color: var(--muted);
  font-family: var(--mono);
}

@media (max-width: 600px) {
  .cards { grid-template-columns: 1fr; }
}
</style>
