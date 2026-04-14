<template>
  <div class="data-loader">
    <h1>Cargador de Datos</h1>
    <div v-if="loading">Cargando datos...</div>
    <div v-else-if="error">{{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">{{ item.name }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'DataLoader',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    };
  },
  created() {
    this.loadData();
  },
  methods: {
    async loadData() {
      try {
        this.loading = true;
        this.error = null;
        
        // Simulación de carga de datos desde una API
        const response = await fetch('https://jsonplaceholder.typicode.com/users');
        
        if (!response.ok) {
          throw new Error('Error al cargar los datos');
        }
        
        this.data = await response.json();
      } catch (err) {
        this.error = err.message;
      } finally {
        this.loading = false;
      }
    }
  }
};
</script>

<style scoped>
.data-loader {
  padding: 20px;
  font-family: Arial, sans-serif;
}

.data-loader h1 {
  color: #333;
}

.data-loader ul {
  list-style-type: none;
  padding: 0;
}

.data-loader li {
  padding: 8px 0;
  border-bottom: 1px solid #eee;
}
</style>
