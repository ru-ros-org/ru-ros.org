export default defineNuxtConfig({
  ssr: true,

  nitro: {
    preset: 'static',
  },

  app: {
    head: {
      charset: 'utf-8',
      viewport: 'width=device-width, initial-scale=1',
      title: 'ru-ros.org — Российское сообщество ROS',
      meta: [
        {
          name: 'description',
          content:
            'Российское сообщество Robot Operating System (ROS). Зеркало ROS 2 пакетов, документация и ресурсы на русском языке.',
        },
        { property: 'og:title', content: 'ru-ros.org — Российское сообщество ROS' },
        {
          property: 'og:description',
          content: 'Зеркало ROS 2 пакетов и русскоязычное сообщество Robot Operating System.',
        },
        { property: 'og:type', content: 'website' },
      ],
      link: [{ rel: 'icon', type: 'image/x-icon', href: '/favicon.ico' }],
    },
  },

  css: ['~/assets/main.css'],

  compatibilityDate: '2025-01-01',
})
