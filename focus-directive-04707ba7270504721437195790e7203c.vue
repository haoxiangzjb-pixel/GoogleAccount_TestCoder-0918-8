<template>
  <div>
    <h2>Vue Focus Directive Example</h2>
    <p>Example 1: Simple focus directive</p>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    
    <p>Example 2: Focus with options (delayed focus)</p>
    <input v-focus="{ delay: 1000 }" type="text" placeholder="This input will be focused after 1 second" />
    
    <p>Example 3: Focus with immediate option</p>
    <input v-focus="{ immediate: false }" type="text" placeholder="This input won't be focused (immediate: false)\" />
    
    <p>Example 4: Conditional focus</p>
    <input v-focus="focusCondition" type="text" placeholder="Will be focused based on condition" />
    <button @click="toggleFocusCondition">Toggle Focus Condition</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      focusCondition: true
    }
  },
  methods: {
    toggleFocusCondition() {
      this.focusCondition = !this.focusCondition;
    }
  },
  directives: {
    focus: {
      // Called when the bound element's parent component is mounted
      mounted(el, binding) {
        // Get the directive value
        const options = binding.value || {};
        
        // Check if focus should be immediate or delayed
        if (options.immediate === false) {
          // Don't focus if immediate is explicitly set to false
          return;
        }
        
        // Handle delayed focus
        if (options.delay) {
          setTimeout(() => {
            el.focus();
          }, options.delay);
        } else {
          // Handle boolean value (true/false)
          if (binding.value === true || binding.value === undefined) {
            // Focus the element immediately
            el.focus();
          } else if (binding.value === false) {
            // Don't focus if value is explicitly false
            return;
          } else if (typeof binding.value === 'object') {
            // Handle object with options
            if (options.immediate !== false) {
              el.focus();
            }
          }
        }
      },
      // Called when the bound element's parent component is updated
      updated(el, binding) {
        // Handle updates to the directive value
        if (binding.value && binding.oldValue !== binding.value) {
          // If the value changed to true from false, focus the element
          if (binding.value === true && binding.oldValue === false) {
            setTimeout(() => el.focus(), 0);
          }
        }
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>