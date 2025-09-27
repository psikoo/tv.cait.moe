<script setup lang="ts">
const props = defineProps<{
  imgUrl: string
  imgHeight: number
  imgWidth: number
}>()
</script>

<template>
  <img 
  :width="imgWidth"
  :height="imgHeight"
  :src="imgUrl" :alt="imgUrl" 
  draggable="false"
  class="notIntractable"
  />
</template>

<style scoped>
img {
  background-color: var(--bg-color);
  padding-right: 11px;
}
</style>