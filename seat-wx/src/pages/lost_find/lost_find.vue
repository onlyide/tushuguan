<template>
	<view>
		<!-- 顶部 Tab 切换 -->
		<view class="tab-bar">
			<view 
				class="tab-item" 
				:class="{ active: activeTab === 0 }" 
				@click="switchTab(0)"
			>
				失物
			</view>
			<view 
				class="tab-item" 
				:class="{ active: activeTab === 1 }" 
				@click="switchTab(1)"
			>
				招领
			</view>
		</view>

		<!-- 瀑布流列表 -->
		<uv-waterfall 
			ref="waterfall" 
			v-model="list" 
			:add-time="10" 
			:left-gap="leftGap" 
			:right-gap="rightGap"
			:column-gap="columnGap" 
			@changeList="changeList"
		>
			<!-- 第一列数据 -->
			<template v-slot:list1>
				<view>
					<view 
						@click="toDetail(item)" 
						v-for="(item, index) in list1" 
						:key="item.lostId" 
						class="waterfall-item"
					>
						<view class="waterfall-item__image" :style="imageStyle(item)">
							<image :src="getFullImageUrl(item.image)" mode="widthFix" :style="{width:item.width+'px'}"></image>
						</view>
						<view class="waterfall-item__ft">
							<view class="waterfall-item__ft__title">
								<text class="value">{{item.title}}</text>
							</view>
							<view class="waterfall-item__ft__desc uv-line-2">
								<text class="value">{{item.titleDesc}}</text>
							</view>
						</view>
					</view>
				</view>
			</template>
			<!-- 第二列数据 -->
			<template v-slot:list2>
				<view>
					<view 
						@click="toDetail(item)" 
						v-for="(item, index) in list2" 
						:key="item.lostId" 
						class="waterfall-item"
					>
						<view class="waterfall-item__image" :style="imageStyle(item)">
							<image :src="getFullImageUrl(item.image)" mode="widthFix" :style="{width:item.width+'px'}"></image>
						</view>
						<view class="waterfall-item__ft">
							<view class="waterfall-item__ft__title">
								<text class="value">{{item.title}}</text>
							</view>
							<view class="waterfall-item__ft__desc uv-line-2">
								<text class="value">{{item.titleDesc}}</text>
							</view>
						</view>
					</view>
				</view>
			</template>
		</uv-waterfall>
		<uv-load-more @loadmore='loadmore' :status="loadStatus"></uv-load-more>
	</view>
</template>

<script setup>
	import {
		ref,
		computed,
		watch
	} from 'vue'
	import {
		onLoad,
		onReachBottom
	} from '@dcloudio/uni-app'
	import { getLostListApi } from '../../api/index.js'
	import { getFullImageUrl } from '../../common/utils.js'

	// 当前选中的 Tab：0=失物，1=招领
	const activeTab = ref(0)

	// 列表数据
	const list = ref([])
	const list1 = ref([]) // 瀑布流第一列数据
	const list2 = ref([]) // 瀑布流第二列数据
	const leftGap = ref(10)
	const rightGap = ref(10)
	const columnGap = ref(10)
	const loadStatus = ref('loadmore')
	const pages = ref(0)

	// 列表查询的参数
	const parms = {
		currentPage: 1,
		pageSize: 5,
		type: '0' // 默认查询失物
	}

	// 切换 Tab
	const switchTab = (tab) => {
		if (activeTab.value === tab) return
		activeTab.value = tab
		parms.type = tab.toString()
		// 清空列表并重新加载
		list.value = []
		list1.value = []
		list2.value = []
		parms.currentPage = 1
		getList()
	}

	// 跳转详情页面
	const toDetail = (item) => {
		const detailPage = activeTab.value === 0 ? 'lost_detail' : 'find_detail'
		uni.navigateTo({
			url: `../${detailPage}/${detailPage}?item=` + encodeURIComponent(JSON.stringify(item))
		})
	}

	// 设置list1和list2里面的数据
	const changeList = (e) => {
		const res = [e.name][0];
		if (res == 'list1') {
			list1.value.push(e.value)
		}
		if (res == 'list2') {
			list2.value.push(e.value)
		}
	}

	// 设置图片的尺寸
	const imageStyle = computed((item) => {
		return item => {
			const v = uni.upx2px(750) - leftGap.value - rightGap.value - columnGap.value;
			const w = v / 2;
			return {
				width: w + 'px',
			}
		}
	})

	// 获取列表
	const getList = async () => {
		let res = await getLostListApi(parms)
		if (res && res.code == 200) {
			pages.value = res.data.pages;
			list.value = list.value.concat(res.data.records);
			if (parms.currentPage >= pages.value) {
				loadStatus.value = 'nomore'
			} else {
				loadStatus.value = 'loadmore'
			}
		}
	}

	// 加载更多
	const loadmore = () => {
		if (parms.currentPage >= pages.value) {
			loadStatus.value = 'nomore'
			return;
		}
		loadStatus.value = 'loading'
		parms.currentPage = ++parms.currentPage;
		getList()
	}

	onReachBottom(() => {
		if (parms.currentPage >= pages.value) {
			loadStatus.value = 'nomore'
			return;
		}
		loadStatus.value = 'loading'
		parms.currentPage = ++parms.currentPage;
		getList()
	})

	onLoad(() => {
		getList()
	})
</script>

<style>
	/* #ifndef APP-NVUE */
	page {
		background: #f1f1f1;
	}
	/* #endif */
</style>
<style scoped lang="scss">
	$show-lines: 1;
	@import '@/uni_modules/uv-ui-tools/libs/css/variable.scss';

	/* 顶部 Tab 栏 */
	.tab-bar {
		display: flex;
		background: #fff;
		border-bottom: 1px solid #f1f1f1;
		
		.tab-item {
			flex: 1;
			text-align: center;
			padding: 20rpx 0;
			font-size: 30rpx;
			color: #666;
			position: relative;
			
			&.active {
				color: #6ECEB0;
				font-weight: 600;
				
				&::after {
					content: '';
					position: absolute;
					bottom: 0;
					left: 50%;
					transform: translateX(-50%);
					width: 60rpx;
					height: 4rpx;
					background: #6ECEB0;
					border-radius: 2rpx;
				}
			}
		}
	}

	.waterfall {
		background-color: #f1f1f1;
	}
	.waterfall-item {
		overflow: hidden;
		margin-top: 10px;
		border-radius: 6px;
	}
	.waterfall-item__ft {
		padding: 20rpx;
		background: #fff;
		&__title {
			margin-bottom: 10rpx;
			line-height: 48rpx;
			font-weight: 700;
			.value {
				font-size: 32rpx;
				color: #303133;
			}
		}
		&__desc .value {
			font-size: 28rpx;
			color: #606266;
		}
		&__btn {
			padding: 10px 0;
		}
	}
</style>
