<template>
  <div class="filter-container">
    <h2>Filtro de Lista</h2>
    
    <!-- Campo de busca -->
    <input 
      v-model="searchTerm" 
      type="text" 
      placeholder="Digite para filtrar..."
      class="search-input"
    />
    
    <!-- Lista filtrada -->
    <ul class="item-list">
      <li v-for="item in filteredList" :key="item.id" class="list-item">
        {{ item.name }}
      </li>
    </ul>
    
    <!-- Mensagem quando não há resultados -->
    <p v-if="filteredList.length === 0" class="no-results">
      Nenhum item encontrado.
    </p>
  </div>
</template>

<script>
export default {
  name: 'FilteredList',
  
  data() {
    return {
      searchTerm: '',
      items: [
        { id: 1, name: 'Maçã' },
        { id: 2, name: 'Banana' },
        { id: 3, name: 'Laranja' },
        { id: 4, name: 'Uva' },
        { id: 5, name: 'Morango' },
        { id: 6, name: 'Abacaxi' },
        { id: 7, name: 'Manga' },
        { id: 8, name: 'Pera' }
      ]
    }
  },
  
  computed: {
    /**
     * Propriedade computada que filtra a lista de itens
     * com base no termo de busca digitado pelo usuário.
     * @returns {Array} Lista filtrada de itens
     */
    filteredList() {
      // Se não houver termo de busca, retorna todos os itens
      if (!this.searchTerm.trim()) {
        return this.items;
      }
      
      // Filtra os itens que contêm o termo de busca (case-insensitive)
      const searchLower = this.searchTerm.toLowerCase();
      return this.items.filter(item => 
        item.name.toLowerCase().includes(searchLower)
      );
    }
  }
}
</script>

<style scoped>
.filter-container {
  max-width: 400px;
  margin: 20px auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

h2 {
  text-align: center;
  color: #333;
}

.search-input {
  width: 100%;
  padding: 10px;
  font-size: 16px;
  border: 2px solid #ddd;
  border-radius: 4px;
  box-sizing: border-box;
  margin-bottom: 20px;
}

.search-input:focus {
  outline: none;
  border-color: #42b983;
}

.item-list {
  list-style: none;
  padding: 0;
  margin: 0;
}

.list-item {
  padding: 10px;
  border-bottom: 1px solid #eee;
  transition: background-color 0.2s;
}

.list-item:hover {
  background-color: #f5f5f5;
}

.no-results {
  text-align: center;
  color: #999;
  font-style: italic;
  margin-top: 20px;
}
</style>
