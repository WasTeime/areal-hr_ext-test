import { defineConfig } from 'vitepress'

export default defineConfig({
  title: "Areal HR",
  description: "Система кадрового учёта",
  themeConfig: {
    nav: [
      { text: 'Главная', link: '/' },
      { text: 'API', link: '/api/files' },
      { text: 'Архитектура', link: '/architecture' }
    ],

    sidebar: [
      {
        text: 'API',
        items: [
          { text: 'Файлы', link: '/api/files' }
        ]
      },
      {
        text: 'Общее',
        items: [
          { text: 'Архитектура', link: '/architecture' }
        ]
      }
    ],

    socialLinks: [
      { icon: 'github', link: 'https://github.com/твой-юзернейм/areal-hr-test-2026' }
    ]
  }
})