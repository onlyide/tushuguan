<template>
	<view>
		<uv-list>
			<uv-list-item v-for="(item,index) in indexList" :customStyle="{paddingTop: '15px',paddingLeft:'10px',paddingRight:'10px'}">
				<view class="items">
					<view class="items-content">
						<view class="content">
							<view class="fa-title">
								<view class="title">
									{{item.roomName}}
								</view>
								<view class="floor">
									<span>({{item.floorName}})</span>
								</view>
							</view>
							<view class="seat">
								<span style='color: #6ECEB0;font-weight: bold;'>{{item.seatName}}</span>
							</view>
							<view class="seat-time">
								预约时间:{{item.orderTime}}
							</view>
							<view style="padding: 10px 0px;" class="seat-time">
								<span v-if="item.status == '1' || item.status == '2'">签到</span><span v-else>签退</span>时间:{{item.createTime}}
							</view>
						</view>
						<view class="tagsbtn">
							<uv-tags v-if="item.status == '1'"  text="正常签到"></uv-tags>
							<uv-tags v-if="item.status == '2'" type="warning"  text="迟到签到"></uv-tags>
							<uv-tags v-if="item.status == '3'" type="success" text="正常签退"></uv-tags>
							<uv-tags v-if="item.status == '4'"  type="error" text="漏签退"></uv-tags>
						</view>
					</view>
				</view>
				<uv-line></uv-line>
			</uv-list-item>
		</uv-list>
		<uv-load-more @loadmore='loadmore' :status="loadStatus"></uv-load-more>
	</view>
</template>

<script setup>
	import {
		ref
	} from 'vue';
	import {
		onLoad,
		onReachBottom
	} from '@dcloudio/uni-app'
	import {
		getMySeatHistryListApi
	} from '../../api/index.js'
	const loadStatus = ref('loadmore')
	const indexList = ref([])
	const currentPage = ref(1)
	const pageSize = ref(6)
	const pages = ref(0)
	const getList = async () => {
		let res = await getMySeatHistryListApi({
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
			console.log(indexList.value)
		}
	}
	//加载更多
	const loadmore = () => {
		if (currentPage.value >= pages.value) {
			loadStatus.value = 'nomore'
			return;
		}
		loadStatus.value = 'loading'
		//页数加1
		currentPage.value = ++currentPage.value;
		getList()
	}
	onReachBottom(() => {
		console.log('触底加载')
		if (currentPage.value >= pages.value) {
			loadStatus.value = 'nomore'
			return;
		}
		loadStatus.value = 'loading'
		//页数加1
		currentPage.value = ++currentPage.value;
		getList()
	})
	onLoad(() => {
		getList()
	})
</script>

<style lang="scss">
	page {
		background-color: #FFF;
	}

	.items {
		display: flex;
		flex-direction: column;
		margin-bottom: 15px;

		.items-content {
			display: flex;
			flex-grow: 1;

			.content {
				display: flex;
				flex-grow: 1;
				flex-direction: column;

				.fa-title {
					display: flex;
					align-items: center;
				}

				.title {
					color: #303133;
					font-size: 32rpx;
					font-weight: 600;
				}

				.floor {
					color: #606266;
					font-size: 28rpx;
				}

				.seat {
					color: #606266;
					font-size: 28rpx;
					padding: 10rpx 0rpx;
				}

				.seat-time {
					color: #606266;
					font-size: 28rpx;
				}
			}

			.tagsbtn {
				display: flex;
				align-items: center;
			}
		}
	}
</style>
