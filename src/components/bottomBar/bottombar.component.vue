<script setup lang="ts">
import Button from './button.component.vue';
import Toggle from './toggle.component.vue';

const props = defineProps<{
  page: string;
  subPage: string;
  imgSize: number;
  livePage: boolean;
  liveSub: boolean;
  autoMode: boolean;
}>()
</script>

<template>
  <div class="bottomBar">
    <Button 
      @changePage="$emit('changePage', page, 1)"
      eventName="changePage" :variable="page" :value="1" content="Next page" 
    />
    <Button 
      @changePage="$emit('changePage', page, -1)"
      eventName="changePage" :variable="page" :value="-1" content="Last page" 
    />

    <Button 
      @changeSubPage="$emit('changeSubPage', subPage, 1)"
      eventName="changeSubPage" :variable="subPage.padStart(4,'0')" :value="1" content="Next subpage" 
    />
    <Button 
      @changeSubPage="$emit('changeSubPage', subPage, -1)"
      eventName="changeSubPage" :variable="subPage.padStart(4,'0')" :value="-1" content="Last subpage" 
    />

    <Button 
      @changeSize="$emit('changeSize', 1)"
      eventName="changeSize" :variable="imgSize" :value="1" content="Zoom in" 
    />
    <Button
      @changeSize="$emit('changeSize', -1)"
      eventName="changeSize" :variable="imgSize" :value="-1" content="Zoom out" 
    />

    <Toggle
      @toggleLivePage="$emit('toggleLivePage')"
      eventName="toggleLivePage" :bool="livePage" content="Live Page" 
    />
    <Toggle 
      @toggleLiveSub="$emit('toggleLiveSub')" 
      eventName="toggleLiveSub" :bool="liveSub" content="Live Subpage" 
    /><Toggle 
      @toggleAutoMode="$emit('toggleAutoMode')" 
      eventName="toggleAutoMode" :bool="autoMode" content="Auto mode" 
    />
  </div>
</template>

<style scoped>
.bottomBar {
  display: flex;
  gap: 1rem;
  margin: 0rem auto 1rem auto;
}
</style>