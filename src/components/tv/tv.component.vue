<script setup lang="ts">
import Title from './title.component.vue';
import Feature from './feature.component.vue';

const props = defineProps<{
  imgUrl: string
  page: string
  subPage: string
  imgSize: number
  imgHeight: number
  imgWidth: number
}>()
</script>

<template>
  <div class="tv">
    <Title
      :page :subPage :imgSize
    ></Title>
    <Feature 
      :imgUrl :imgHeight :imgWidth
    ></Feature>
  </div>
</template>

<style scoped>
.tv {
  margin: 1rem;
  margin-inline: auto;
  display: flex;
  flex-direction: column;
  background-color: var(--bg-color);
  padding: 25px;
  border-radius: calc(25px / 2);
  width: fit-content;
}

.top {
  display: flex;
  justify-content: space-between;
  font-weight: bold;
  background-color: var(--bg-color);
  height: 20px;
  padding-inline: 11px;
}

img {
  background-color: var(--bg-color);
  padding-right: 11px;
}
</style>