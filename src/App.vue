<script setup lang="ts">
import { ref, type Ref } from 'vue';

import Main from './components/Main.vue';

const isInstagram: Ref = ref(!!navigator.userAgent.match(/Instagram/i));
const isAndroid: Ref = ref(!!navigator.userAgent.match(/Android/i));
const isIOS: Ref = ref(!!navigator.userAgent.match(/iPad|iPhone|iPod/i));
</script>

<template>
  <div v-if="isInstagram">
    <a v-if="isAndroid" href="intent://tv.cait.moe#Intent;scheme=https;end" target="_blank" class="openIn">Open your default browser</a>
    <a v-else-if="isIOS" href="x-safari-https://tv.cait.moe" target="_blank" class="openIn">Open in Safari</a>
    <h1 v-else>Please manually open the site in your native browser of choice :D</h1>
  </div>
  <Main></Main>
</template>