<template>
	<view class="mine-page">
		<!-- 顶部用户信息卡 -->
		<view class="user-header">
			<view class="header-bg"></view>
			<view class="user-info">
				<view class="avatar-wrap">
					<uv-image
						v-if="userInfo.image"
						shape="circle"
						:src="userInfo.image"
						width="160rpx"
						height="160rpx"
					></uv-image>
					<uv-image
						v-else
						shape="circle"
						src="/static/user.jpg"
						width="160rpx"
						height="160rpx"
					></uv-image>
				</view>
				<view class="user-name">
					{{ userInfo.nickName || '图书馆用户' }}
				</view>
				<view class="user-tag">
					<text class="tag-text">学生</text>
				</view>
			</view>
		</view>

		<!-- 菜单列表区 -->
		<view class="menu-card">
			<uv-list>
				<uv-list-item @click="toUserInfo" title="个人信息" border
					show-extra-icon :extra-icon="{icon:'list-dot', color:'#6ECEB0'}" link>
				</uv-list-item>
				<uv-list-item @click="myOrder" title="我的预约" border
					show-extra-icon :extra-icon="{icon:'order', color:'#6ECEB0'}" link>
				</uv-list-item>
				<uv-list-item @click="breakOut" title="签到记录" border
					show-extra-icon :extra-icon="{icon:'tags', color:'#6ECEB0'}" link>
				</uv-list-item>
			</uv-list>
		</view>

		<view class="menu-card">
			<uv-list>
				<uv-list-item @click="suggestion" title="意见反馈" border
					show-extra-icon :extra-icon="{icon:'email', color:'#6ECEB0'}" link>
				</uv-list-item>
				<uv-list-item @click="updateBtn" title="修改密码" border
					show-extra-icon :extra-icon="{icon:'edit-pen', color:'#6ECEB0'}" link>
				</uv-list-item>
			</uv-list>
		</view>

		<view class="menu-card logout-card">
			<uv-list>
				<uv-list-item @click="toLogin" title="退出登录"
					show-extra-icon :extra-icon="{icon:'close', color:'#ff5252'}" link>
					<template #title>
						<text class="logout-text">退出登录</text>
					</template>
				</uv-list-item>
			</uv-list>
		</view>
	</view>
</template>

<script setup>
	import {onShow} from '@dcloudio/uni-app'
	import { reactive } from 'vue';
	import {getStuByIdApi} from '../../api/index.js'
	//用户信息
	const userInfo = reactive({})
	//个人信息
	const toUserInfo = ()=>{
		uni.navigateTo({
			url: '../my_info/my_info?user='+JSON.stringify(userInfo)
		})
	}
	//我的预约
	const myOrder = () => {
		uni.navigateTo({
			url: '../order/order'
		})
	}
	//违约记录
	const breakOut = () => {
		uni.navigateTo({
			url: '../back_out/back_out'
		})
	}
	//修改密码
	const updateBtn = () => {
		uni.navigateTo({
			url: '../update_password/update_password'
		})
	}
	//意见反馈
	const suggestion = () => {
		uni.navigateTo({
			url: '../suggestion/suggestion'
		})
	}
	//退出登录
	const toLogin = () => {
		uni.clearStorage()
		uni.reLaunch({
			url: "../login/login"
		})
	}

	//根据用户id查询用户信息
	const getStuById = async()=>{
		let res = await getStuByIdApi(uni.getStorageSync("userId"))
		if(res && res.code == 200){
			Object.assign(userInfo, res.data)
		}
	}
	onShow(()=>{
		getStuById()
	})
</script>

<style>
	page {
		background-color: #f5f5f5;
	}

	:deep(.uv-list-item__content-title) {
		font-size: 32rpx !important;
		padding: 10rpx 0rpx !important;
	}

	:deep(.uv-icon__icon) {
		font-size: 20px !important;
	}

	:deep(.uv-icon) {
		padding-right: 10px !important;
	}

	:deep(.uv-list-item__icon) {
		margin-right: 0px !important;
	}
</style>
<style scoped lang="scss">
	.mine-page {
		min-height: 100vh;
		background-color: #f5f5f5;
	}

	/* 顶部头部 */
	.user-header {
		position: relative;
		height: 360rpx;
		margin-bottom: 24rpx;
		overflow: hidden;

		.header-bg {
			position: absolute;
			top: 0; left: 0; right: 0;
			height: 100%;
			background: linear-gradient(135deg, #6ECEB0 0%, #3ABFA0 100%);
			border-radius: 0 0 48rpx 48rpx;
		}

		.user-info {
			position: relative;
			z-index: 1;
			display: flex;
			flex-direction: column;
			align-items: center;
			padding-top: 50rpx;

			.avatar-wrap {
				width: 160rpx;
				height: 160rpx;
				border-radius: 50%;
				border: 6rpx solid rgba(255,255,255,0.9);
				box-shadow: 0 8rpx 24rpx rgba(0,0,0,0.15);
				overflow: hidden;
			}

			.user-name {
				margin-top: 20rpx;
				font-size: 36rpx;
				font-weight: bold;
				color: #fff;
				letter-spacing: 2rpx;
			}

			.user-tag {
				margin-top: 10rpx;
				background: rgba(255,255,255,0.25);
				border-radius: 20rpx;
				padding: 4rpx 24rpx;

				.tag-text {
					font-size: 24rpx;
					color: rgba(255,255,255,0.95);
				}
			}
		}
	}

	/* 菜单卡片 */
	.menu-card {
		background: #fff;
		border-radius: 24rpx;
		margin: 0 24rpx 20rpx;
		overflow: hidden;
		box-shadow: 0 2rpx 16rpx rgba(0,0,0,0.05);
	}

	/* 退出登录 */
	.logout-card {
		.logout-text {
			color: #ff5252;
			font-size: 32rpx;
		}
	}
</style>
