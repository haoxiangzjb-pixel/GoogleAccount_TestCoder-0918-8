<template>
  <div>
    <h2>Vue Focus Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused on mount" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="Click button to focus this input" ref="focusableInput" />
    <br><br>
    <button @click="focusInput">Focus Input</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 条件聚焦指令
    focusOnDemand: {
      mounted(el, binding) {
        // 这个指令可以被手动触发
        el.focusOnDemand = function() {
          el.focus();
        };
      }
    }
  },
  methods: {
    focusInput() {
      // 使用ref来访问DOM元素并聚焦
      this.$refs.focusableInput.focus();
    }
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
button {
  padding: 8px 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
</style>