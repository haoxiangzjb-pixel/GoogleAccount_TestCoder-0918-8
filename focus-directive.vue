<template>
  <div class="focus-demo">
    <h3>自定义聚焦指令示例</h3>
    
    <!-- 使用 v-focus 指令 -->
    <input 
      v-focus 
      type="text" 
      placeholder="页面加载后自动聚焦这里"
      class="demo-input"
    />
    
    <button @click="focusInput" class="demo-button">
      点击按钮聚焦输入框
    </button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      },
      updated(el, binding) {
        if (binding.value) {
          el.focus();
        }
      }
    }
  },
  
  methods: {
    focusInput() {
      const input = this.$el.querySelector('input');
      if (input) {
        input.focus();
      }
    }
  }
};
</script>

<style scoped>
.demo-input {
  padding: 8px 12px;
  font-size: 14px;
  border: 2px solid #42b983;
  border-radius: 4px;
  outline: none;
  margin-right: 10px;
}

.demo-input:focus {
  border-color: #66afe9;
  box-shadow: 0 0 5px rgba(102, 175, 233, 0.5);
}

.demo-button {
  padding: 8px 20px;
  font-size: 14px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.demo-button:hover {
  background-color: #369970;
}
</style>
