<template>
	<view class="notice-page">
		<uv-list>
			<uv-list-item v-for="(item, index) in list" :key="index">
				<view class="item-box" @click="goDetail(item)">
					<!-- 标题行：类型标签 + 标题 -->
					<view class="title-row">
						<view class="tag" :class="'tag-' + getCategoryKey(item.cagegoryId)">
							<text class="tag-text">{{ getCategoryName(item.cagegoryId) }}</text>
						</view>
						<text class="title">{{ item.noticeTitle }}</text>
					</view>
					<!-- 内容预览（富文本节点渲染） -->
					<view class="content-preview">
						<rich-text :nodes="item.noticeText" :selectable="false"></rich-text>
					</view>
					<!-- 底部：发布时间 -->
					<view class="footer-row">
						<uv-icon name="calendar" size="26rpx" color="#bbb"></uv-icon>
						<text class="date">{{ item.createTime }}</text>
					</view>
				</view>
				<uv-line></uv-line>
			</uv-list-item>
		</uv-list>
		<uv-load-more @loadmore="loadmore" :status="loadStatus"></uv-load-more>
	</view>
</template>

<script setup>
	import {
		ref,
		reactive
	} from 'vue'
	import {
		getNoticeListApi
	} from '../../api/index.js'
	import {
		onLoad,
		onReachBottom
	} from '@dcloudio/uni-app'

	const loadStatus = ref('loadmore')
	const pages = ref(0)
	const list = ref([])

	// 公告类型映射（cagegoryId: 1=普通, 2=行政, 3=紧急）
	const categoryMap = {
		1: { name: '普通', key: 'normal' },
		2: { name: '行政', key: 'admin' },
		3: { name: '紧急', key: 'urgent' }
	}

	const getCategoryName = (id) => {
		return categoryMap[id]?.name || '公告'
	}

	const getCategoryKey = (id) => {
		return categoryMap[id]?.key || 'normal'
	}

	//列表查询的参数
	const parms = {
		currentPage: 1,
		pageSize: 10
	}

	//获取列表数据
	const getList = async() => {
		let res = await getNoticeListApi(parms)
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

	//加载更多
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

	// 跳转到公告详情
	const goDetail = (item) => {
		uni.navigateTo({
			url: '/pages/notice_detail/notice_detail?item=' + encodeURIComponent(JSON.stringify(item))
		})
	}
</script>

<style>
	page {
		background-color: #f5f5f5;
	}
</style>
<style scoped lang="scss">
	.notice-page {
		padding: 16rpx 0;
		background-color: #f5f5f5;
	}

	:deep(.uv-list) {
		background: transparent !important;
	}

	:deep(.uv-list-item) {
		background: #fff;
		border-radius: 20rpx;
		margin: 0 24rpx 16rpx;
		overflow: hidden;
		box-shadow: 0 2rpx 12rpx rgba(0,0,0,0.05);
	}

	:deep(.uv-list-item__container) {
		padding: 0 !important;
	}

	.item-box {
		padding: 28rpx 30rpx 20rpx;
		width: 100%;
		box-sizing: border-box;

		/* 标题行 */
		.title-row {
			display: flex;
			align-items: center;
			margin-bottom: 16rpx;
			flex-wrap: nowrap;

			.tag {
				flex-shrink: 0;
				border-radius: 8rpx;
				padding: 4rpx 16rpx;
				margin-right: 16rpx;

				.tag-text {
					font-size: 22rpx;
					font-weight: bold;
					letter-spacing: 1rpx;
				}
			}

			/* 紧急 - 红色 */
			.tag-urgent {
				background: #fff1f0;
				.tag-text { color: #f5222d; }
			}

			/* 行政 - 蓝色 */
			.tag-admin {
				background: #e6f7ff;
				.tag-text { color: #1890ff; }
			}

			/* 普通 - 绿色 */
			.tag-normal {
				background: #f6ffed;
				.tag-text { color: #52c41a; }
			}

			.title {
				flex: 1;
				font-size: 30rpx;
				font-weight: 600;
				color: #333;
				overflow: hidden;
				text-overflow: ellipsis;
				white-space: nowrap;
			}
		}

		/* 内容预览区 */
		.content-preview {
			font-size: 26rpx;
			color: #666;
			line-height: 1.7;
			max-height: 100rpx;
			overflow: hidden;
			margin-bottom: 16rpx;

			/* 富文本内部样式覆盖，统一字号 */
			:deep(p), :deep(span), :deep(div) {
				font-size: 26rpx !important;
				color: #666 !important;
				margin: 0 !important;
			}
		}

		/* 底部时间行 */
		.footer-row {
			display: flex;
			align-items: center;
			justify-content: flex-end;

			.date {
				margin-left: 8rpx;
				font-size: 24rpx;
				color: #bbb;
			}
		}
	}
</style>
