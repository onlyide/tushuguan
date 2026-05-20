<template>
	<view class="order-page">
		<!-- 无数据时 -->
		<view v-if="indexList.length === 0 && loadStatus === 'nomore'" class="empty-state">
			<uv-image src="/static/logo.png" width="120rpx" height="120rpx" :duration="0"></uv-image>
			<text class="empty-text">暂无预约记录</text>
			<text class="empty-sub">快去预约一个座位吧</text>
		</view>

		<!-- 预约列表 -->
		<view v-else class="card-list">
			<view
				v-for="(item, index) in indexList"
				:key="index"
				class="order-card"
				:class="'card-' + item.status"
			>
				<!-- 卡片顶部：阅览室信息 + 状态标签 -->
				<view class="card-header">
					<view class="room-info">
						<view class="room-name">{{ item.roomName }}</view>
						<view class="floor-name">{{ item.floorName }}</view>
					</view>
					<view class="status-badge">
						<uv-tags
							v-if="item.status == '1'" type="warning" plain shape="horn" text="已预约"
						></uv-tags>
						<uv-tags
							v-if="item.status == '2'" type="success" plain shape="horn" text="已签到"
						></uv-tags>
						<uv-tags
							v-if="item.status == '3'" type="info" plain shape="horn" text="已签退"
						></uv-tags>
						<uv-tags
							v-if="item.status == '4'" type="error" plain shape="horn" text="已取消"
						></uv-tags>
					</view>
				</view>

				<!-- 分割线 -->
				<uv-line></uv-line>

				<!-- 卡片中部：座位 + 时间 -->
				<view class="card-body">
					<view class="info-row">
						<uv-icon name="grid" size="30rpx" color="#6ECEB0"></uv-icon>
						<text class="info-label">座位</text>
						<text class="info-value">{{ item.seatName }}</text>
					</view>
					<view class="info-row">
						<uv-icon name="clock" size="30rpx" color="#6ECEB0"></uv-icon>
						<text class="info-label">预约</text>
						<text class="info-value">{{ item.orderTime }}</text>
					</view>
				</view>

				<!-- 卡片底部：操作按钮 -->
				<view class="card-footer" v-if="item.status == '1' || item.status == '2'">
					<uv-button
						v-if="item.status == '1'"
						plain
						type="error"
						text="取消预约"
						size="small"
						shape="circle"
						:customStyle="{ flex: 1 }"
						@click="cancelBtn(item)"
					></uv-button>
					<uv-button
						v-if="item.status == '1'"
						type="primary"
						text="签到"
						size="small"
						shape="circle"
						:customStyle="{ flex: 1, marginLeft: '20rpx', background: '#6ECEB0', borderColor: '#6ECEB0' }"
						@click="signBtn(item)"
					></uv-button>
					<uv-button
						v-if="item.status == '2'"
						type="primary"
						text="签退"
						size="small"
						shape="circle"
						:customStyle="{ width: '100%', background: '#6ECEB0', borderColor: '#6ECEB0' }"
						@click="signOutBtn(item)"
					></uv-button>
				</view>

				<!-- 已结束状态：显示灰色底纹 -->
				<view class="card-overlay" v-if="item.status == '3' || item.status == '4'">
					<text class="overlay-text">{{ item.status == '3' ? '已完成' : '已取消' }}</text>
				</view>
			</view>
		</view>

		<uv-load-more @loadmore="loadmore" :status="loadStatus"></uv-load-more>

		<!-- 信息提示 -->
		<uv-notify ref="uvToast"></uv-notify>

		<!-- 取消预约确认弹窗 -->
		<uv-modal
			showCancelButton
			:asyncClose="true"
			ref="cancelModal"
			title="系统提示"
			content="确定取消预约吗？"
			@cancel="cancelCancel"
			@confirm="cancelConfirm"
		></uv-modal>
	</view>
</template>

<script setup>
	import { ref } from 'vue';
	import { onLoad, onReachBottom } from '@dcloudio/uni-app';
	import {
		getMySeatListApi,
		cancelApi,
		signApi,
		signOutApi
	} from '../../api/index.js'

	const loadStatus = ref('loadmore')
	const indexList = ref([])
	const currentPage = ref(1)
	const pageSize = ref(6)
	const pages = ref(0)
	const uvToast = ref();
	const cancelModal = ref();
	const parms = { selectId: '' }

	const getList = async () => {
		let res = await getMySeatListApi({
			currentPage: currentPage.value,
			pageSize: pageSize.value,
			stuId: uni.getStorageSync("userId")
		})
		if (res && res.code == 200) {
			pages.value = res.data.pages;
			indexList.value = indexList.value.concat(res.data.records)
			if (currentPage.value >= pages.value) {
				loadStatus.value = 'nomore'
			} else {
				loadStatus.value = 'loadmore'
			}
		}
	}

	const loadmore = () => {
		if (currentPage.value >= pages.value) {
			loadStatus.value = 'nomore'
			return;
		}
		loadStatus.value = 'loading'
		currentPage.value = ++currentPage.value;
		getList()
	}

	onReachBottom(() => {
		if (currentPage.value >= pages.value) {
			loadStatus.value = 'nomore'
			return;
		}
		loadStatus.value = 'loading'
		currentPage.value = ++currentPage.value;
		getList()
	})

	onLoad(() => {
		getList()
	})

	// 取消预约
	const cancelBtn = (item) => {
		parms.selectId = item.selectId
		cancelModal.value.open()
	}

	const cancelCancel = () => {
		cancelModal.value.close()
	}

	const cancelConfirm = async () => {
		let res = await cancelApi(parms)
		if (res && res.code == 200) {
			indexList.value = []
			currentPage.value = 1
			getList()
			uvToast.value.show({ type: 'success', message: res.msg, bgColor: '#6ECEB0' })
			cancelModal.value.close()
		}
	}

	// 签到
	const signBtn = async (item) => {
		parms.selectId = item.selectId
		let res = await signApi(parms)
		if (res && res.code == 200) {
			indexList.value = []
			currentPage.value = 1
			getList()
			uvToast.value.show({ type: 'success', message: res.msg, bgColor: '#6ECEB0' })
		}
	}

	// 签退
	const signOutBtn = async (item) => {
		parms.selectId = item.selectId
		let res = await signOutApi(parms)
		if (res && res.code == 200) {
			indexList.value = []
			currentPage.value = 1
			getList()
			uvToast.value.show({ type: 'success', message: res.msg, bgColor: '#6ECEB0' })
		}
	}
</script>

<style>
	page {
		background-color: #f5f5f5;
	}
</style>
<style scoped lang="scss">
	.order-page {
		padding: 20rpx 0;
		min-height: 100vh;
		background-color: #f5f5f5;
	}

	/* 无数据空状态 */
	.empty-state {
		display: flex;
		flex-direction: column;
		align-items: center;
		justify-content: center;
		padding-top: 160rpx;
		opacity: 0.6;

		.empty-text {
			margin-top: 24rpx;
			font-size: 32rpx;
			color: #999;
			font-weight: 500;
		}

		.empty-sub {
			margin-top: 12rpx;
			font-size: 26rpx;
			color: #bbb;
		}
	}

	/* 卡片列表 */
	.card-list {
		padding: 0 24rpx;
	}

	.order-card {
		position: relative;
		background: #fff;
		border-radius: 24rpx;
		padding: 28rpx 30rpx 24rpx;
		margin-bottom: 20rpx;
		overflow: hidden;
		box-shadow: 0 4rpx 20rpx rgba(0, 0, 0, 0.06);

		/* 左侧状态色条 */
		border-left: 8rpx solid #ddd;

		&.card-1 { border-left-color: #ff9900; }  /* 已预约 - 橙 */
		&.card-2 { border-left-color: #6ECEB0; }  /* 已签到 - 绿 */
		&.card-3 { border-left-color: #909399; }  /* 已签退 - 灰 */
		&.card-4 { border-left-color: #f56c6c; }  /* 已取消 - 红 */
	}

	/* 卡片顶部 */
	.card-header {
		display: flex;
		justify-content: space-between;
		align-items: flex-start;
		margin-bottom: 20rpx;

		.room-info {
			flex: 1;
			padding-right: 16rpx;

			.room-name {
				font-size: 34rpx;
				font-weight: 600;
				color: #303133;
				line-height: 1.3;
			}

			.floor-name {
				font-size: 26rpx;
				color: #909399;
				margin-top: 4rpx;
			}
		}
	}

	/* 卡片中部 */
	.card-body {
		padding: 16rpx 0;

		.info-row {
			display: flex;
			align-items: center;
			margin-bottom: 12rpx;

			&:last-child {
				margin-bottom: 0;
			}

			.info-label {
				font-size: 26rpx;
				color: #909399;
				margin-left: 10rpx;
				width: 72rpx;
			}

			.info-value {
				font-size: 28rpx;
				color: #606266;
				font-weight: 500;
			}
		}
	}

	/* 卡片底部按钮 */
	.card-footer {
		display: flex;
		margin-top: 20rpx;
		padding-top: 20rpx;
		border-top: 1rpx solid #f0f0f0;
	}

	/* 已结束卡片的灰色遮罩 */
	.card-overlay {
		position: absolute;
		top: 0; left: 0; right: 0; bottom: 0;
		background: rgba(245, 245, 245, 0.6);
		display: flex;
		align-items: center;
		justify-content: flex-end;
		padding-right: 24rpx;
		pointer-events: none;

		.overlay-text {
			font-size: 28rpx;
			color: #bbb;
			font-weight: 500;
		}
	}
</style>
