<script setup lang="ts">
const props = defineProps<{
  eventName: string
  variable: string | number
  value: number
  content: string
}>()
</script>

<template>
  <div @click="$emit(eventName, variable, value)" class="button notSelectable">
    {{ content }}
  </div>
</template>

<style scoped>
.button {
  padding: 1rem 0.65rem 1rem 0.65rem;
  border-radius: 25px;
  box-shadow: 0px 0px 10px -5px rgba(0,0,0,1);
  user-select: none;
  cursor: pointer;
} 
.button:hover { box-shadow: 0px 0px 10px -5px rgba(150,150,150,1); } 
.button:active { box-shadow: 0px 0px 10px -5px rgba(255,255,255,1); }
.active {
  background-color: rgba(0,128,0,0.2);
}
</style>