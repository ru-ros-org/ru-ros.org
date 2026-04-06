<template>
  <footer class="footer">
    <div class="wrap footer__inner">
      <span class="muted small">© {{ new Date().getFullYear() }} ru-ros.org</span>
      <div class="link-row">
        <a href="https://gitverse.ru/ru-ros-org" target="_blank" rel="noopener">GitVerse</a>
        <a href="https://github.com/ru-ros-org" target="_blank" rel="noopener">GitHub</a>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.footer {
  border-top: 1px solid var(--border);
  padding: 1.5rem 0;
}

.footer__inner {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 0.75rem;
}
</style>
