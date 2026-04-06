<template>
  <header class="nav">
    <div class="wrap nav__inner">
      <NuxtLink to="/" class="nav__home">ru-ros.org</NuxtLink>
      <nav class="nav__links">
        <NuxtLink to="/install">Установка</NuxtLink>
        <NuxtLink to="/mirror">Зеркало</NuxtLink>
        <a href="https://t.me/rosrussia" target="_blank" rel="noopener">Telegram</a>
        <a href="https://max.ru/join/tQMuZCaeTv4zkxwZZrJ-m55DajZW2knW2lSLBpao8g4" target="_blank" rel="noopener">MAX</a>
      </nav>
    </div>
  </header>
</template>

<style scoped>
.nav {
  height: var(--nav-h);
  border-bottom: 1px solid var(--border);
  background: var(--bg);
  position: sticky;
  top: 0;
  z-index: 10;
}

.nav__inner {
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
}

.nav__home {
  font-weight: 600;
  font-size: 0.95rem;
  color: var(--fg);
  text-decoration: none;
  letter-spacing: -0.01em;
}
.nav__home:hover { color: var(--fg); }

.nav__links {
  display: flex;
  gap: 1.5rem;
  font-size: 0.9rem;
}
.nav__links a {
  color: var(--muted);
  text-decoration: none;
}
.nav__links a:hover { color: var(--fg); }
.nav__links .router-link-active { color: var(--fg); }
</style>
