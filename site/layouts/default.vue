<template>
  <div class="layout">
    <NavBar />
    <main>
      <slot />
    </main>
    <Footer />
  </div>
</template>

<style>
.layout {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}
main {
  flex: 1;
}
</style>
