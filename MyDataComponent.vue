<template>
  <div class="data-component">
    <h2>Componente de Datos</h2>
    <div v-if="loading">Cargando...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">
          {{ item.name }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyDataComponent',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulating an API call to load data when component is created
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      this.data = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
.data-component {
  padding: 20px;
}
</style>