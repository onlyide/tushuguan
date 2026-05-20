<template>
  <div class="logo">
    <div class="logo-icon">
      <svg viewBox="0 0 100 100" width="40" height="40">
        <!-- 圆形背景 -->
        <circle cx="50" cy="50" r="45" fill="#2b2f3a" stroke="#6ECEB0" stroke-width="3"/>
        <!-- 书本1 -->
        <rect x="25" y="30" width="20" height="35" rx="2" fill="#6ECEB0"/>
        <line x1="35" y1="30" x2="35" y2="65" stroke="#2b2f3a" stroke-width="2"/>
        <!-- 书本2 -->
        <rect x="55" y="30" width="20" height="35" rx="2" fill="#6ECEB0"/>
        <line x1="65" y1="30" x2="65" y2="65" stroke="#2b2f3a" stroke-width="2"/>
        <!-- 座位 -->
        <rect x="25" y="70" width="50" height="10" rx="2" fill="#ffffff"/>
        <rect x="25" y="65" width="50" height="8" rx="1" fill="#6ECEB0"/>
      </svg>
    </div>
    <span v-if="show" class="logo-title">{{ title }}</span>
  </div>
</template>

<script setup lang="ts">
import {ref,watch} from 'vue'
// import MenuLogo from "@/assets/MenuLogo.png";  // 已不再使用图片
import {menuStore} from '@/store/menu/index'
//获取store
const store = menuStore()
const title = ref('图书馆座位预约系统')
// const show = computed(()=>{
//   return store.getCollapse
// })
//解决伸缩僵硬问题：延时
const show = ref(true)
watch(
  ()=>store.getCollapse,
  (collapsed:boolean)=>{
    if(!collapsed){
      setTimeout(() => {
        show.value = !collapsed;
      }, 300);
    }else{
      show.value = !collapsed;
    }
  }
)
</script>

<style scoped lang="scss">
.logo {
  display: flex;
  width: 100%;
  height: 60px;
  background-color: #2b2f3a;
  text-align: center;
  cursor: pointer;
  align-items: center;
  justify-content: center;
  
  .logo-icon {
    width: 40px;
    height: 40px;
    margin-right: 10px;
  }
  
  .logo-title {
    color: #FFF;
    font-weight: 800;
    line-height: 60px;
    font-size: 20px;
    font-family: 'FangSong', serif;
    letter-spacing: 2px;
    background: linear-gradient(135deg, #6ECEB0 0%, #FFF 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
  }
}
</style>
