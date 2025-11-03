<template>
  <div>
    <h1>Usuarios</h1>
    <ul>
      <li v-for="user in users" :key="user.id">
        {{ user.name }} - {{ user.email }}
      </li>
    </ul>
    <p v-if="loading">Cargando...</p>
    <p v-if="error">Error: {{ error }}</p>
  </div>
</template>

<script>
export default {
  name: 'MyComponent',
  data() {
    return {
      users: [],
      loading: false,
      error: null
    }
  },
  async created() {
    this.loading = true;
    try {
      // Simulamos una llamada a una API
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      if (!response.ok) {
        throw new Error('Error en la red');
      }
      this.users = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
h1 {
  color: #42b883;
}
</style>