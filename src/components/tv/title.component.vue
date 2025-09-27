<script setup lang="ts">
const props = defineProps<{
  page: string
  subPage: string
  imgSize: number
}>()
</script>

<template>
  <div class="title notIntractable">
    <span class="tvText">TV.CAIT.MOE</span>
    <span class="tvText">{{ page }}.{{ subPage }}</span>
  </div>
</template>

<style scoped>
.title {
  padding: 11px 11px 0px calc(11px * v-bind(imgSize));
  background-color: var(--bg-color);
  font-weight: bold;
  display: flex;
  justify-content: space-between;
}
</style>