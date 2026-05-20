<template>
  <div class="dashboard-container">
    <!-- 顶部标题栏 -->
    <div class="dashboard-header">
      <div class="header-left">
        <el-icon class="header-icon"><DataAnalysis /></el-icon>
        <div class="header-text">
          <h1>图书馆座位管理系统</h1>
          <p>数据驾驶舱 · 实时监控</p>
        </div>
      </div>
      <div class="header-right">
        <div class="time-display">
          <span class="date">{{ currentDate }}</span>
          <span class="time">{{ currentTime }}</span>
        </div>
      </div>
    </div>

    <!-- 核心指标卡片 -->
    <el-row :gutter="20" class="stats-row">
      <el-col :span="6">
        <div class="stat-card stat-order">
          <div class="stat-icon">
            <el-icon><Calendar /></el-icon>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.todayOrder }}</div>
            <div class="stat-label">今日预约</div>
          </div>
        </div>
      </el-col>
      <el-col :span="6">
        <div class="stat-card stat-seat">
          <div class="stat-icon">
            <el-icon><User /></el-icon>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.currentSeat }}<span class="stat-unit">/{{ stats.totalSeat }}</span></div>
            <div class="stat-label">当前在座</div>
          </div>
        </div>
      </el-col>
      <el-col :span="6">
        <div class="stat-card stat-rate">
          <div class="stat-icon">
            <el-icon><PieChart /></el-icon>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.usageRate }}<span class="stat-unit">%</span></div>
            <div class="stat-label">座位使用率</div>
          </div>
        </div>
      </el-col>
      <el-col :span="6">
        <div class="stat-card stat-violation">
          <div class="stat-icon">
            <el-icon><Warning /></el-icon>
          </div>
          <div class="stat-content">
            <div class="stat-value">{{ stats.monthViolation }}</div>
            <div class="stat-label">本月违约</div>
          </div>
        </div>
      </el-col>
    </el-row>

    <!-- 图表区域 -->
    <el-row :gutter="20" class="charts-row">
      <!-- 本周趋势 -->
      <el-col :span="8">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <el-icon><TrendCharts /></el-icon>
              <span>本周预约趋势</span>
            </div>
          </template>
          <div ref="weekChartRef" class="chart-container"></div>
        </el-card>
      </el-col>
      <!-- 座位状态 -->
      <el-col :span="8">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <el-icon><DataBoard /></el-icon>
              <span>座位状态分布</span>
            </div>
          </template>
          <div ref="seatChartRef" class="chart-container"></div>
        </el-card>
      </el-col>
      <!-- 阅览室使用率 -->
      <el-col :span="8">
        <el-card class="chart-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <el-icon><Histogram /></el-icon>
              <span>阅览室使用排行</span>
            </div>
          </template>
          <div ref="roomChartRef" class="chart-container"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 底部区域 -->
    <el-row :gutter="20" class="bottom-row">
      <!-- 实时活动 -->
      <el-col :span="12">
        <el-card class="activity-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <el-icon><Timer /></el-icon>
              <span>实时动态</span>
            </div>
          </template>
          <div class="activity-list">
            <div v-for="(item, index) in activities" :key="index" class="activity-item">
              <div class="activity-avatar">
                <el-avatar :size="36" :style="getAvatarStyle(item.type)">
                  {{ item.stuName?.charAt(0) || '游' }}
                </el-avatar>
              </div>
              <div class="activity-content">
                <div class="activity-text">
                  <span class="activity-name">{{ item.stuName }}</span>
                  {{ item.message }}
                </div>
                <div class="activity-time">{{ item.time }}</div>
              </div>
            </div>
            <el-empty v-if="activities.length === 0" description="暂无活动记录" />
          </div>
        </el-card>
      </el-col>
      <!-- 公告列表 -->
      <el-col :span="12">
        <el-card class="notice-card" shadow="hover">
          <template #header>
            <div class="card-header">
              <el-icon><Bell /></el-icon>
              <span>系统公告</span>
            </div>
          </template>
          <div class="notice-list">
            <div v-for="(item, index) in noticeList" :key="index" class="notice-item">
              <div class="notice-badge" :class="getNoticeType(item.noticeCategoryId)">
                {{ getNoticeLabel(item.noticeCategoryId) }}
              </div>
              <div class="notice-content">
                <div class="notice-title">{{ item.noticeTitle }}</div>
                <div class="notice-text">{{ item.noticeText }}</div>
                <div class="notice-time">{{ formatTime(item.createTime) }}</div>
              </div>
            </div>
            <el-empty v-if="noticeList.length === 0" description="暂无公告" />
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup lang='ts'>
import { ref, reactive, onMounted, onUnmounted, nextTick } from 'vue'
import useInstance from '@/hooks/useInstance';
import {
  getRealTimeStatsApi,
  getWeekTrendApi,
  getSeatStatusApi,
  getRoomUsageApi,
  getRecentActivityApi,
  getNoticeListApi
} from '@/api/dashboard/index'

const { global } = useInstance()

// 当前时间
const currentDate = ref('')
const currentTime = ref('')
let timeTimer: number

// 更新时间的函数
const updateTime = () => {
  const now = new Date()
  currentDate.value = now.toLocaleDateString('zh-CN', {
    year: 'numeric',
    month: 'long',
    day: 'numeric',
    weekday: 'long'
  })
  currentTime.value = now.toLocaleTimeString('zh-CN', {
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit'
  })
}

// 统计数据
const stats = reactive({
  todayOrder: 0,
  currentSeat: 0,
  totalSeat: 0,
  usageRate: 0,
  monthViolation: 0,
  todaySign: 0,
  todaySignOut: 0
})

// 活动列表
const activities = ref<any[]>([])

// 公告列表
const noticeList = ref<any[]>([])

// 图表容器
const weekChartRef = ref<HTMLElement>()
const seatChartRef = ref<HTMLElement>()
const roomChartRef = ref<HTMLElement>()

// 图表实例
let weekChart: any
let seatChart: any
let roomChart: any

// 获取实时统计
const getRealTimeStats = async () => {
  try {
    const res = await getRealTimeStatsApi()
    if (res && res.code == 200) {
      Object.assign(stats, res.data)
    }
  } catch (e) {
    console.error('获取统计数据失败', e)
  }
}

// 获取本周趋势
const getWeekTrend = async () => {
  try {
    const res = await getWeekTrendApi()
    if (res && res.code == 200 && weekChart) {
      const data = res.data || []
      weekChart.setOption({
        xAxis: {
          type: 'category',
          data: data.map((d: any) => d.name),
          axisLine: { lineStyle: { color: '#e4e7ed' } },
          axisLabel: { color: '#606266' }
        },
        yAxis: {
          type: 'value',
          axisLine: { show: false },
          splitLine: { lineStyle: { color: '#f0f2f5' } },
          axisLabel: { color: '#606266' }
        },
        series: [{
          data: data.map((d: any) => d.value),
          type: 'line',
          smooth: true,
          areaStyle: {
            color: {
              type: 'linear',
              x: 0, y: 0, x2: 0, y2: 1,
              colorStops: [
                { offset: 0, color: 'rgba(64, 158, 255, 0.3)' },
                { offset: 1, color: 'rgba(64, 158, 255, 0.05)' }
              ]
            }
          },
          lineStyle: { color: '#409eff', width: 3 },
          itemStyle: { color: '#409eff' }
        }],
        tooltip: { trigger: 'axis' },
        grid: { left: 50, right: 20, top: 20, bottom: 30 }
      })
    }
  } catch (e) {
    console.error('获取趋势数据失败', e)
  }
}

// 获取座位状态
const getSeatStatus = async () => {
  try {
    const res = await getSeatStatusApi()
    if (res && res.code == 200 && seatChart) {
      const data = res.data || []
      seatChart.setOption({
        tooltip: { trigger: 'item' },
        legend: {
          orient: 'vertical',
          right: 20,
          top: 'center',
          textStyle: { color: '#606266' }
        },
        series: [{
          type: 'pie',
          radius: ['40%', '70%'],
          center: ['35%', '50%'],
          avoidLabelOverlap: false,
          itemStyle: {
            borderRadius: 8,
            borderColor: '#fff',
            borderWidth: 2
          },
          label: { show: false },
          emphasis: {
            label: { show: true, fontSize: 14, fontWeight: 'bold' }
          },
          data: data.map((d: any, i: number) => ({
            name: d.name,
            value: d.value,
            itemStyle: {
              color: i === 0 ? '#67c23a' : '#e6a23c'
            }
          }))
        }]
      })
    }
  } catch (e) {
    console.error('获取座位状态失败', e)
  }
}

// 获取阅览室使用率
const getRoomUsage = async () => {
  try {
    const res = await getRoomUsageApi()
    if (res && res.code == 200 && roomChart) {
      const data = res.data || []
      roomChart.setOption({
        tooltip: { trigger: 'axis' },
        grid: { left: 80, right: 20, top: 20, bottom: 30 },
        xAxis: {
          type: 'value',
          axisLine: { show: false },
          splitLine: { lineStyle: { color: '#f0f2f5' } },
          axisLabel: { color: '#606266' }
        },
        yAxis: {
          type: 'category',
          data: data.map((d: any) => d.name).reverse(),
          axisLine: { lineStyle: { color: '#e4e7ed' } },
          axisLabel: { color: '#606266' }
        },
        series: [{
          type: 'bar',
          data: data.map((d: any) => d.value).reverse(),
          barWidth: 16,
          itemStyle: {
            borderRadius: [0, 4, 4, 0],
            color: {
              type: 'linear',
              x: 0, y: 0, x2: 1, y2: 0,
              colorStops: [
                { offset: 0, color: '#667eea' },
                { offset: 1, color: '#764ba2' }
              ]
            }
          }
        }]
      })
    }
  } catch (e) {
    console.error('获取阅览室数据失败', e)
  }
}

// 获取活动列表
const getActivities = async () => {
  try {
    const res = await getRecentActivityApi()
    if (res && res.code == 200) {
      activities.value = res.data || []
    }
  } catch (e) {
    console.error('获取活动列表失败', e)
  }
}

// 获取公告列表
const getNoticeList = async () => {
  try {
    const res = await getNoticeListApi()
    if (res && res.code == 200) {
      noticeList.value = res.data || []
    }
  } catch (e) {
    console.error('获取公告列表失败', e)
  }
}

// 初始化图表
const initCharts = () => {
  nextTick(() => {
    if (weekChartRef.value) {
      weekChart = global.$echarts.init(weekChartRef.value)
      getWeekTrend()
    }
    if (seatChartRef.value) {
      seatChart = global.$echarts.init(seatChartRef.value)
      getSeatStatus()
    }
    if (roomChartRef.value) {
      roomChart = global.$echarts.init(roomChartRef.value)
      getRoomUsage()
    }
  })
}

// 获取头像样式
const getAvatarStyle = (type: string) => {
  const colors: Record<string, string> = {
    order: 'background: #409eff',
    sign: 'background: #67c23a',
    signOut: 'background: #909399',
    cancel: 'background: #f56c6c'
  }
  return colors[type] || colors.order
}

// 获取公告类型
const getNoticeType = (categoryId: number) => {
  if (categoryId === 3) return 'urgent'
  if (categoryId === 2) return 'admin'
  return 'normal'
}

const getNoticeLabel = (categoryId: number) => {
  if (categoryId === 3) return '紧急'
  if (categoryId === 2) return '行政'
  return '普通'
}

const formatTime = (time: string) => {
  if (!time) return ''
  return new Date(time).toLocaleString('zh-CN', {
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

// 窗口大小变化时重绘图表
const handleResize = () => {
  weekChart?.resize()
  seatChart?.resize()
  roomChart?.resize()
}

onMounted(() => {
  updateTime()
  timeTimer = window.setInterval(updateTime, 1000)

  getRealTimeStats()
  getActivities()
  getNoticeList()
  initCharts()

  window.addEventListener('resize', handleResize)
})

onUnmounted(() => {
  if (timeTimer) clearInterval(timeTimer)
  window.removeEventListener('resize', handleResize)
})
</script>

<style scoped lang="scss">
.dashboard-container {
  padding: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  min-height: 100vh;
}

/* 顶部标题栏 */
.dashboard-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 24px 30px;
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
  border-radius: 16px;
  margin-bottom: 20px;
  color: #fff;

  .header-left {
    display: flex;
    align-items: center;
    gap: 16px;

    .header-icon {
      font-size: 48px;
      opacity: 0.9;
    }

    h1 {
      margin: 0;
      font-size: 24px;
      font-weight: 600;
    }

    p {
      margin: 4px 0 0;
      font-size: 14px;
      opacity: 0.8;
    }
  }

  .header-right {
    .time-display {
      text-align: right;

      .date {
        display: block;
        font-size: 14px;
        opacity: 0.9;
      }

      .time {
        display: block;
        font-size: 28px;
        font-weight: 700;
        font-family: 'Orbitron', monospace;
      }
    }
  }
}

/* 统计卡片 */
.stats-row {
  margin-bottom: 20px;
}

.stat-card {
  background: rgba(255, 255, 255, 0.95);
  border-radius: 16px;
  padding: 24px;
  display: flex;
  align-items: center;
  gap: 20px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease;

  &:hover {
    transform: translateY(-4px);
  }

  .stat-icon {
    width: 64px;
    height: 64px;
    border-radius: 16px;
    display: flex;
    align-items: center;
    justify-content: center;

    .el-icon {
      font-size: 32px;
      color: #fff;
    }
  }

  .stat-content {
    .stat-value {
      font-size: 36px;
      font-weight: 700;
      color: #303133;
      line-height: 1;

      .stat-unit {
        font-size: 16px;
        color: #909399;
        font-weight: 400;
      }
    }

    .stat-label {
      font-size: 14px;
      color: #909399;
      margin-top: 8px;
    }
  }
}

.stat-order .stat-icon { background: linear-gradient(135deg, #409eff, #66b1ff); }
.stat-seat .stat-icon { background: linear-gradient(135deg, #67c23a, #85ce61); }
.stat-rate .stat-icon { background: linear-gradient(135deg, #e6a23c, #f5c06c); }
.stat-violation .stat-icon { background: linear-gradient(135deg, #f56c6c, #f78989); }

/* 图表卡片 */
.charts-row {
  margin-bottom: 20px;
}

.chart-card {
  height: 320px;
  border-radius: 16px;
  overflow: hidden;

  :deep(.el-card__header) {
    padding: 16px 20px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #fff;
    border: none;
  }

  .card-header {
    display: flex;
    align-items: center;
    gap: 8px;
    font-weight: 600;

    .el-icon {
      font-size: 18px;
    }
  }

  .chart-container {
    height: 240px;
    width: 100%;
  }
}

/* 底部区域 */
.bottom-row {
  margin-bottom: 20px;
}

.activity-card,
.notice-card {
  border-radius: 16px;
  height: 380px;

  :deep(.el-card__header) {
    padding: 16px 20px;
    background: #fafafa;
    border-bottom: 1px solid #ebeef5;
  }
}

/* 活动列表 */
.activity-list {
  padding: 12px;
  max-height: 300px;
  overflow-y: auto;
}

.activity-item {
  display: flex;
  align-items: flex-start;
  gap: 12px;
  padding: 12px;
  border-radius: 12px;
  transition: background 0.2s;

  &:hover {
    background: #f5f7fa;
  }

  .activity-content {
    flex: 1;

    .activity-text {
      font-size: 14px;
      color: #606266;
      line-height: 1.5;

      .activity-name {
        font-weight: 600;
        color: #303133;
        margin-right: 4px;
      }
    }

    .activity-time {
      font-size: 12px;
      color: #c0c4cc;
      margin-top: 4px;
    }
  }
}

/* 公告列表 */
.notice-list {
  padding: 12px;
  max-height: 300px;
  overflow-y: auto;
}

.notice-item {
  padding: 12px;
  border-radius: 12px;
  margin-bottom: 8px;
  background: #f9fafc;
  transition: background 0.2s;

  &:hover {
    background: #f0f2f5;
  }

  .notice-badge {
    display: inline-block;
    padding: 2px 8px;
    border-radius: 4px;
    font-size: 12px;
    color: #fff;
    margin-bottom: 8px;

    &.urgent { background: #f56c6c; }
    &.admin { background: #409eff; }
    &.normal { background: #67c23a; }
  }

  .notice-content {
    .notice-title {
      font-size: 14px;
      font-weight: 600;
      color: #303133;
      margin-bottom: 4px;
    }

    .notice-text {
      font-size: 13px;
      color: #606266;
      line-height: 1.5;
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
    }

    .notice-time {
      font-size: 12px;
      color: #c0c4cc;
      margin-top: 8px;
    }
  }
}
</style>
