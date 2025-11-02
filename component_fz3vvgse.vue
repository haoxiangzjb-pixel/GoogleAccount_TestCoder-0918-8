<template>
  <div class="random-component">
    <h2>Componente con nombre aleatorio</h2>
    <p>Datos cargados: {{ items.length }} elementos</p>
    <ul>
      <li v-for="item in items" :key="item.id">
        {{ item.title }}
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'RandomComponent',
  data() {
    return {
      items: []
    }
  },
  async created() {
    try {
      // Using the created hook to load data when component is instantiated
      const response = await fetch('https://jsonplaceholder.typicode.com/posts?_limit=5');
      this.items = await response.json();
      console.log('Datos cargados en el hook created');
    } catch (error) {
      console.error('Error al cargar los datos:', error);
    }
  }
}
</script>

<style scoped>
.random-component {
  padding: 20px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>