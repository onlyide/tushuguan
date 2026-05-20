<template>
	<view class="notice-detail-page">
		<!-- 标题区 -->
		<view class="header">
			<view class="tag" :class="'tag-' + categoryKey">
				<text class="tag-text">{{ categoryName }}</text>
			</view>
			<text class="title">{{ item.noticeTitle }}</text>
		</view>

		<!-- 元信息：发布时间 -->
		<view class="meta">
			<uv-icon name="calendar" size="26rpx" color="#bbb"></uv-icon>
			<text class="date">{{ item.createTime }}</text>
		</view>

		<!-- 分割线 -->
		<view class="divider"></view>

		<!-- 正文（富文本） -->
		<view class="content">
			<rich-text :nodes="item.noticeText" selectable="true"></rich-text>
		</view>
	</view>
</template>

<script setup>
	import { reactive, ref, computed } from 'vue'
	import { onLoad } from '@dcloudio/uni-app'

	// 公告类型映射
	const categoryMap = {
		1: { name: '普通', key: 'normal' },
		2: { name: '行政', key: 'admin' },
		3: { name: '紧急', key: 'urgent' }
	}

	const item = reactive({
		noticeTitle: '',
		noticeText: '',
		createTime: '',
		cagegoryId: 1
	})

	const categoryName = computed(() => categoryMap[item.cagegoryId]?.name || '公告')
	const categoryKey  = computed(() => categoryMap[item.cagegoryId]?.key  || 'normal')

	onLoad((option) => {
		try {
			const data = JSON.parse(decodeURIComponent(option.item))
			Object.assign(item, data)
		} catch (e) {
			console.error('公告详情解析失败', e)
		}
	})
</script>

<style>
	page {
		background-color: #f5f5f5;
	}
</style>

<style scoped lang="scss">
	.notice-detail-page {
		min-height: 100vh;
		background: #f5f5f5;
		padding-bottom: 40rpx;
	}

	/* 标题区 */
	.header {
		background: #fff;
		padding: 36rpx 30rpx 24rpx;
		display: flex;
		flex-direction: column;
		gap: 20rpx;

		.tag {
			display: inline-flex;
			align-items: center;
			align-self: flex-start;
			border-radius: 8rpx;
			padding: 6rpx 20rpx;

			.tag-text {
				font-size: 24rpx;
				font-weight: bold;
				letter-spacing: 1rpx;
			}
		}

		/* 紧急 */
		.tag-urgent {
			background: #fff1f0;
			.tag-text { color: #f5222d; }
		}

		/* 行政 */
		.tag-admin {
			background: #e6f7ff;
			.tag-text { color: #1890ff; }
		}

		/* 普通 */
		.tag-normal {
			background: #f6ffed;
			.tag-text { color: #52c41a; }
		}

		.title {
			font-size: 34rpx;
			font-weight: 700;
			color: #222;
			line-height: 1.5;
		}
	}

	/* 元信息 */
	.meta {
		background: #fff;
		display: flex;
		align-items: center;
		justify-content: flex-end;
		padding: 16rpx 30rpx;
		border-top: 1rpx solid #f0f0f0;

		.date {
			margin-left: 8rpx;
			font-size: 24rpx;
			color: #bbb;
		}
	}

	/* 分割线 */
	.divider {
		height: 16rpx;
		background: #f5f5f5;
	}

	/* 正文 */
	.content {
		background: #fff;
		padding: 32rpx 30rpx 40rpx;
		font-size: 30rpx;
		color: #444;
		line-height: 1.9;

		/* 确保富文本内部样式可读 */
		:deep(p) {
			margin: 0 0 16rpx;
			font-size: 30rpx;
			color: #444;
			line-height: 1.9;
		}

		:deep(img) {
			max-width: 100%;
			border-radius: 8rpx;
		}

		:deep(strong), :deep(b) {
			font-weight: 700;
		}
	}
</style>
