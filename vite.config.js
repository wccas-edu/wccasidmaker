export default {
  build: {
    lib: {
      entry: 'src/native-bridge.js',
      formats: ['es'],
      fileName: () => 'native-bridge.bundle.js'
    },
    outDir: 'www/js',
    emptyOutDir: false,
    rollupOptions: {
      output: { inlineDynamicImports: true }
    }
  }
};
