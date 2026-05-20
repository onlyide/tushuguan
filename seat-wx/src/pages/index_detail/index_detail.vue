<template>
	<view class="seat-page">
		<!-- 轮播图 -->
		<uv-swiper radius='0' height='180' :list="list"></uv-swiper>

		<!-- 头部信息 -->
		<uv-sticky>
			<view class="header-bar">
				<view class="header-left">
					<view class="roomName">{{roomName}}</view>
					<view class="floorName">{{floorName}}</view>
				</view>
				<view @click='selectOpen' class="header-right">
					<view class="time-info">
						<uv-icon name="clock" size="14" color="#909399"></uv-icon>
						<text>{{begin}} - {{end}}</text>
					</view>
					<view class="select-time">
						<uv-icon name="edit-pen" size="14" color="#6ECEB0"></uv-icon>
						<text>选择时间: {{parms.times || '请选择'}}</text>
					</view>
				</view>
			</view>
		</uv-sticky>

		<!-- 图例说明 -->
		<view class="legend-bar">
			<view class="legend-item">
				<view class="legend-dot available"></view>
				<text>空闲</text>
			</view>
			<view class="legend-item">
				<view class="legend-dot booked"></view>
				<text>已预约</text>
			</view>
			<view class="legend-item">
				<view class="legend-dot selected"></view>
				<text>已选择</text>
			</view>
		</view>

		<!-- 座位平面图 -->
		<scroll-view scroll-y class="seat-container">
			<view class="seat-plan-wrapper">
				<!-- 讲台/前台指示 -->
				<view class="stage-area">
					<view class="stage-text">讲台区域</view>
				</view>

				<!-- 座位矩阵 -->
				<view class="seat-grid" :style="{ gridTemplateColumns: 'repeat(' + roomColumn + ', 1fr)' }">
					<view
						v-for="(item, index) in baseList"
						:key="index"
						class="seat-item"
						:class="getSeatClass(item)"
						@click="itemBtn(item)"
					>
						<view class="seat-inner">
							<text class="seat-number">{{ getSeatLabel(item) }}</text>
						</view>
					</view>
				</view>

				<!-- 走廊区域 -->
				<view class="aisle-area" v-if="roomColumn > 5"></view>

				<!-- 座位统计 -->
				<view class="seat-stats">
					<view class="stat-item">
						<text class="stat-num available-num">{{ getAvailableCount() }}</text>
						<text class="stat-label">空闲座位</text>
					</view>
					<view class="stat-divider"></view>
					<view class="stat-item">
						<text class="stat-num booked-num">{{ getBookedCount() }}</text>
						<text class="stat-label">已预约</text>
					</view>
					<view class="stat-divider"></view>
					<view class="stat-item">
						<text class="stat-num total-num">{{ baseList.length }}</text>
						<text class="stat-label">总座位</text>
					</view>
				</view>
			</view>
		</scroll-view>

		<!-- 底部确认按钮 -->
		<view class="bottom-bar">
			<view class="selected-info" v-if="parms.seatId">
				<uv-icon name="checkbox-mark" size="16" color="#6ECEB0"></uv-icon>
				<text>已选: {{ parms.seatName }}</text>
			</view>
			<view class="confirm-btn" :class="{ active: parms.seatId }" @click="toConfirm">
				确定预约
			</view>
		</view>

		<!-- 时间选择器 -->
		<uv-datetime-picker maxHour='21' ref="datetimePicker" v-model="parms.times" mode="time" @confirm="dateConfirm">
		</uv-datetime-picker>
		<uv-toast ref="toast"></uv-toast>
	</view>
</template>

<script setup>
	import {
		onLoad
	} from '@dcloudio/uni-app'
	import {
		ref,
		reactive
	} from 'vue';
	import {
		getSeatListApi
	} from '../../api/index.js'
	import {getFullImageUrl} from '../../common/utils.js'

	const toast = ref()
	const datetimePicker = ref()

	let today = new Date();
	let year = today.getFullYear();
	let month = today.getMonth() + 1;
	let day = today.getDate();

	// 轮播图数据
	const list = ref([])
	const roomName = ref('')
	const floorName = ref('')
	const roomColumn = ref(5) // 默认5列

	// 开门时间
	const begin = ref('')
	// 关门时间
	const end = ref('')

	// 预约参数
	const parms = reactive({
		times: '',
		roomName: "",
		floorName: "",
		roomId: '',
		orderTime: '',
		seatId: '',
		seatName: '',
		createTime: '',
		beginTime: '',
		stuId: uni.getStorageSync("userId")
	})

	const selectOpen = () => {
		datetimePicker.value.open()
	}

	const timeAdd0 = (str) => {
		if (str < 10) {
			str = '0' + str;
		}
		return str
	}

	// 时间选择
	const dateConfirm = (e) => {
		// 设置预约时间
		parms.orderTime = year + "-" + timeAdd0(month) + "-" + timeAdd0(day) + " " + e.value + ":00"
		// 设置签退时间
		parms.createTime = year + "-" + timeAdd0(month) + "-" + timeAdd0(day) + " " + end.value
		// 开始时间
		parms.beginTime = year + "-" + timeAdd0(month) + "-" + timeAdd0(day) + " " + begin.value
	}

	// 获取座位列表
	const getSeatList = async (roomId) => {
		let res = await getSeatListApi({
			roomId: roomId
		})
		if (res && res.code == 200) {
			baseList.value = res.data;
			// 动态设置列数（根据座位数量估算）
			if (res.data.length > 0) {
				// 根据座位名称估算列数
				const firstSeat = res.data[0];
				const seatNum = parseInt(firstSeat.seatName.split('-')[1]) || 5;
				roomColumn.value = Math.min(seatNum, 8); // 最多8列
			}
		}
	}

	// 获取座位显示标签
	const getSeatLabel = (item) => {
		if (item.seatName) {
			return item.seatName.split('-')[1] || item.seatName;
		}
		return '';
	}

	// 获取座位样式类
	const getSeatClass = (item) => {
		if (item.hasSelect == '1') {
			return 'seat-booked'; // 已预约
		}
		if (item.select) {
			return 'seat-selected'; // 已选择
		}
		return 'seat-available'; // 空闲
	}

	// 统计空闲座位
	const getAvailableCount = () => {
		return baseList.value.filter(item => item.hasSelect != '1').length;
	}

	// 统计已预约座位
	const getBookedCount = () => {
		return baseList.value.filter(item => item.hasSelect == '1').length;
	}

	// 跳转确认页
	const toConfirm = () => {
		if (!parms.seatId) {
			toast.value.show({
				type: 'default',
				message: "请选择座位！"
			})
			return;
		}
		if (!parms.times) {
			toast.value.show({
				type: 'default',
				message: "请选择预约时间！"
			})
			return;
		}
		if (new Date(parms.orderTime) < new Date()) {
			toast.value.show({
				type: 'default',
				message: "预约时间不能小于当前时间！"
			})
			return;
		}
		uni.navigateTo({
			url: '../confirm/confirm?item=' + JSON.stringify(parms)
		})
	}

	// 座位点击事件
	const itemBtn = (item) => {
		if (item.hasSelect == '1') {
			toast.value.show({
				type: 'default',
				message: "该座位已经被预约！"
			})
		} else {
			// 取消所有选中的数据
			baseList.value.filter((dom) => {
				if (dom.select == true && dom.hasSelect == '0') {
					dom.select = false;
				}
			})
			item.select = !item.select;
			parms.seatId = item.select ? item.seatId : '';
			parms.seatName = item.select ? item.seatName : '';
		}
	}

	const baseList = ref([])

	onLoad((option) => {
		let item = JSON.parse(option.item)
		roomName.value = item.roomName
		floorName.value = item.floorName
		parms.floorName = item.floorName
		parms.roomName = item.roomName
		parms.roomId = item.roomId
		begin.value = item.beginTime
		end.value = item.endTime
		getSeatList(item.roomId)
		if (item.image) {
			let imgs = item.image.split(',')
			for (let i = 0; i < imgs.length; i++) {
				list.value.push(getFullImageUrl(imgs[i]))
			}
		}
	})
</script>

<style>
	page {
		background-color: #f5f7fa;
	}
</style>

<style scoped lang="scss">
	.seat-page {
		min-height: 100vh;
		padding-bottom: 120rpx;
		background: linear-gradient(180deg, #f5f7fa 0%, #ffffff 100%);
	}

	/* 头部信息栏 */
	.header-bar {
		padding: 24rpx 30rpx;
		background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
		color: #fff;
		display: flex;
		justify-content: space-between;
		align-items: center;
	}

	.header-left {
		.roomName {
			font-size: 34rpx;
			font-weight: 700;
		}
		.floorName {
			font-size: 24rpx;
			opacity: 0.85;
			margin-top: 4rpx;
		}
	}

	.header-right {
		text-align: right;
		.time-info {
			font-size: 24rpx;
			opacity: 0.9;
			display: flex;
			align-items: center;
			justify-content: flex-end;
			gap: 6rpx;
		}
		.select-time {
			font-size: 26rpx;
			margin-top: 8rpx;
			display: flex;
			align-items: center;
			justify-content: flex-end;
			gap: 6rpx;
		}
	}

	/* 图例 */
	.legend-bar {
		display: flex;
		justify-content: center;
		gap: 40rpx;
		padding: 20rpx;
		background: #fff;
		border-bottom: 1rpx solid #ebeef5;
	}

	.legend-item {
		display: flex;
		align-items: center;
		gap: 10rpx;
		font-size: 24rpx;
		color: #606266;

		.legend-dot {
			width: 24rpx;
			height: 24rpx;
			border-radius: 6rpx;

			&.available { background: #67c23a; }
			&.booked { background: #e6a23c; }
			&.selected { background: #409eff; }
		}
	}

	/* 座位容器 */
	.seat-container {
		height: calc(100vh - 600rpx);
	}

	.seat-plan-wrapper {
		padding: 30rpx;
	}

	/* 讲台区域 */
	.stage-area {
		background: linear-gradient(180deg, #909399 0%, #c0c4cc 100%);
		border-radius: 8rpx 8rpx 0 0;
		padding: 20rpx;
		text-align: center;
		margin-bottom: 20rpx;
	}

	.stage-text {
		color: #fff;
		font-size: 24rpx;
		font-weight: 600;
	}

	/* 座位网格 */
	.seat-grid {
		display: grid;
		gap: 16rpx;
		padding: 20rpx;
		background: #f8fafc;
		border-radius: 16rpx;
		border: 2rpx solid #e4e7ed;
	}

	/* 单个座位 */
	.seat-item {
		aspect-ratio: 1;
		border-radius: 12rpx;
		display: flex;
		align-items: center;
		justify-content: center;
		transition: all 0.2s ease;
		position: relative;
		overflow: hidden;

		.seat-inner {
			width: 100%;
			height: 100%;
			display: flex;
			align-items: center;
			justify-content: center;
			border-radius: 12rpx;
		}

		.seat-number {
			font-size: 22rpx;
			font-weight: 600;
			color: #fff;
		}

		// 点击动画效果
		&:active {
			transform: scale(0.95);
		}
	}

	/* 空闲座位 - 绿色 */
	.seat-available {
		background: linear-gradient(135deg, #67c23a 0%, #85ce61 100%);
		box-shadow: 0 4rpx 12rpx rgba(103, 194, 58, 0.3);

		.seat-inner {
			background: rgba(255, 255, 255, 0.2);
		}
	}

	/* 已预约座位 - 橙色 */
	.seat-booked {
		background: linear-gradient(135deg, #e6a23c 0%, #f5c06c 100%);
		box-shadow: 0 4rpx 12rpx rgba(230, 162, 60, 0.3);
		opacity: 0.85;

		.seat-inner {
			background: rgba(255, 255, 255, 0.15);
		}
	}

	/* 已选座位 - 蓝色 */
	.seat-selected {
		background: linear-gradient(135deg, #409eff 0%, #66b1ff 100%);
		box-shadow: 0 4rpx 16rpx rgba(64, 158, 255, 0.4);
		transform: scale(1.05);

		.seat-inner {
			background: rgba(255, 255, 255, 0.25);
		}
	}

	/* 走廊区域 */
	.aisle-area {
		height: 40rpx;
		background: repeating-linear-gradient(
			90deg,
			transparent,
			transparent 10rpx,
			#dcdfe6 10rpx,
			#dcdfe6 12rpx
		);
		margin: 10rpx 0;
		border-radius: 4rpx;
	}

	/* 座位统计 */
	.seat-stats {
		display: flex;
		justify-content: center;
		align-items: center;
		gap: 30rpx;
		margin-top: 30rpx;
		padding: 24rpx;
		background: #fff;
		border-radius: 16rpx;
		box-shadow: 0 4rpx 16rpx rgba(0, 0, 0, 0.06);
	}

	.stat-item {
		display: flex;
		flex-direction: column;
		align-items: center;
		gap: 6rpx;

		.stat-num {
			font-size: 40rpx;
			font-weight: 700;
		}

		.stat-label {
			font-size: 22rpx;
			color: #909399;
		}
	}

	.available-num { color: #67c23a; }
	.booked-num { color: #e6a23c; }
	.total-num { color: #409eff; }

	.stat-divider {
		width: 2rpx;
		height: 60rpx;
		background: #ebeef5;
	}

	/* 底部操作栏 */
	.bottom-bar {
		position: fixed;
		bottom: 0;
		left: 0;
		right: 0;
		height: 120rpx;
		background: #fff;
		box-shadow: 0 -4rpx 20rpx rgba(0, 0, 0, 0.08);
		display: flex;
		align-items: center;
		justify-content: space-between;
		padding: 0 30rpx;
		padding-bottom: env(safe-area-inset-bottom);
	}

	.selected-info {
		display: flex;
		align-items: center;
		gap: 10rpx;
		font-size: 28rpx;
		color: #67c23a;
		font-weight: 600;
	}

	.confirm-btn {
		background: #dcdfe6;
		color: #fff;
		padding: 24rpx 60rpx;
		border-radius: 50rpx;
		font-size: 30rpx;
		font-weight: 600;

		&.active {
			background: linear-gradient(135deg, #67c23a 0%, #85ce61 100%);
			box-shadow: 0 4rpx 16rpx rgba(103, 194, 58, 0.4);
		}
	}
</style>