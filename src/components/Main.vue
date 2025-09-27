<script setup lang="ts">
import { onMounted, ref, type Ref } from 'vue';

import axios from 'axios';

import Tv from './tv/tv.component.vue';
import Bottombar from './bottomBar/bottombar.component.vue';

const page: Ref<string> = ref("page");
const subPage: Ref<string>= ref("subPage");
const imgUrl: Ref<string> = ref("imgUrl");
const imgSize: Ref<number> = ref(2);
const imgHeight: Ref<number>= ref(336);
const imgWidth: Ref<number> = ref(480);
const livePage: Ref<boolean> = ref(false);
const liveSub: Ref<boolean> = ref(false);
const autoMode: Ref<boolean> = ref(false);

function setPage(pageId: string) {
  console.log(" > Page set "+pageId)
  const urlParams = new URLSearchParams(window.location.search);
  urlParams.set("page", pageId);
  window.history.pushState({}, "", "?"+urlParams.toString());
  page.value = pageId;
  setSub("0001");
}
async function testPage(pageId: string, direction: number) {
  if(subPage.value != "0001") setSub("0001");
  if(parseInt(pageId) < 100 || parseInt(pageId) > 999 ) setPage("100");
  await axios.get("https://img.rtve.es/tve/teletexto/"+(pageId+direction).substring(0,1)+"00/"+(parseInt(pageId)+direction)+"_"+subPage.value+".png")
    .then(() => { setPage((parseInt(pageId)+direction).toString()); })
    .catch(() => { testPage((parseInt(pageId)+direction).toString(), direction); });
}

function setSub(subId: string) {
  console.log(" > Sub set "+subId)
  const urlParams = new URLSearchParams(window.location.search);
  urlParams.set("sub", subId);
  window.history.pushState({}, "", "?"+urlParams.toString());
  subPage.value = subId;
  setImg();
}
async function testSub(subId: string, direction: number) {
  await axios.get("https://img.rtve.es/tve/teletexto/"+page.value.substring(0,1)+"00/"+page.value+"_"+(parseInt(subId)+direction).toString().padStart(4,'0')+".png")
    .then(() => { setSub((parseInt(subId)+direction).toString().padStart(4,'0')); })
    .catch(() => { setSub("0001"); });
}

async function testAutoMode() {
  await axios.get("https://img.rtve.es/tve/teletexto/"+page.value.substring(0,1)+"00/"+page.value+"_"+(parseInt(subPage.value)+1).toString().padStart(4,'0')+".png")
    .then(() => { setSub((parseInt(subPage.value)+1).toString().padStart(4,'0')); })
    .catch(() => { testPage((parseInt(page.value)+1).toString(), 1); });
}

function setSize(size: number) {
  if(size < 1 || size > 5) return;
  console.log(" > Size set "+size)
  const urlParams = new URLSearchParams(window.location.search);
  urlParams.set("size", size.toString());
  window.history.pushState({}, "", "?"+urlParams.toString());
  imgSize.value = size
  imgHeight.value = 336 * size;
  imgWidth.value = 480 * size;
  setImg();
}

function setImg() { 
  imgUrl.value = "https://img.rtve.es/tve/teletexto/"+page.value.substring(0,1)+"00/"+page.value+"_"+subPage.value+".png"; 
  console.log(" > "+imgUrl.value);
}

// Update the live page and sub
function toggleLivePage() { livePage.value = livePage.value? false : true; console.log(" > Live page set "+livePage.value); }
function toggleLiveSub() { liveSub.value = liveSub.value? false : true; console.log(" > Live sub set "+liveSub.value); }
function toggleAutoMode() { autoMode.value = autoMode.value? false : true; console.log(" > Auto mode set "+liveSub.value); }

// Set the current page to the url
function setupPage() {
  const urlParams = new URLSearchParams(window.location.search);
  if(!urlParams.has("page")) setPage("100");
  else setPage(urlParams.get("page")!);
  if(!urlParams.has("sub")) setSub("0001");
  else setSub(urlParams.get("sub")!);
  if(!urlParams.has("size")) setSize(2);
  else setSize(parseInt(urlParams.get("size")!));

  setImg();
}

onMounted(() => { 
  setupPage(); 
  setInterval(function() {
    if(autoMode.value) {
      testAutoMode();
    } else {
      if(liveSub.value) {
        testSub(subPage.value.padStart(4,'0'), 1);
      }
      if(livePage.value) {
        testPage(page.value, 1);
      }
    }
  }, 5*1000);
})
</script>

<template>
  <div class="main">
    <Tv :imgUrl :page :subPage :imgHeight :imgWidth :imgSize></Tv>
    <Bottombar 
      :page :subPage :imgSize :livePage :liveSub :autoMode
      @changePage="(page: string, direction: number) => testPage(page, direction)"
      @changeSubPage="(sub: string, direction: number) => testSub(sub, direction)"
      @changeSize="(amount: number) => setSize(imgSize+amount)"
      @toggleLivePage="toggleLivePage()"
      @toggleLiveSub="toggleLiveSub()"
      @toggleAutoMode="toggleAutoMode()"
    ></Bottombar>
  </div>
</template>

<style scoped>
.main {
  background-color: var(--body-color);
  color: var(--text-color);
  display: flex;
  flex-direction: column;
}
</style>