/** @type {import('next').NextConfig} */
export default {
  serverExternalPackages: ['pg'],
  // Strona dokumentu czyta notatki z odczytów (badania/skany/*.md) – muszą trafić na serwer.
  outputFileTracingIncludes: {
    '/dokumenty/*': ['./badania/**/*.md'],
  },
};
