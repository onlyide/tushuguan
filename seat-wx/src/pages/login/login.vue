<template>
	<view class="login-page">
		<!-- 顶部品牌区域 -->
		<view class="brand-header">
			<view class="brand-logo">
				<uv-image src="/static/logo.png" width="64px" height="64px" shape="circle"></uv-image>
			</view>
			<text class="brand-title">图书馆座位预约</text>
			<text class="brand-slogan">随时预约，智享自习空间</text>
		</view>

		<!-- 登录表单卡片 -->
		<view class="form-card">
			<uv-form labelPosition="left" :model="userInfo" :rules="rules" ref="formRef">
				<uv-form-item label="学号" prop="stuNum" borderBottom>
					<uv-input
						placeholder="请输入学号"
						v-model="userInfo.stuNum"
						border="none"
						placeholderStyle="color: #bbb;"
					></uv-input>
				</uv-form-item>
				<uv-form-item label="密码" prop="password" borderBottom>
					<uv-input
						type="password"
						placeholder="请输入密码"
						v-model="userInfo.password"
						border="none"
						placeholderStyle="color: #bbb;"
					></uv-input>
				</uv-form-item>
			</uv-form>

			<!-- 按钮区 -->
			<view class="btn-group">
				<uv-button
					color="#6ECEB0"
					type="primary"
					text="登 录"
					shape="circle"
					@click="login"
				></uv-button>
				<uv-button
					color="#6ECEB0"
					plain
					type="primary"
					text="注 册"
					shape="circle"
					customStyle="margin-top: 24rpx;"
					@click="toRegister"
				></uv-button>
			</view>
		</view>
	</view>
</template>

<script setup>
	import {
		reactive, ref
	} from 'vue'
	import {loginApi} from '../../api/index.js'
	//表单ref属性
	const formRef = ref()
	//表单绑定的对象
	const userInfo = reactive({
		stuNum: '001',
		password: '11'
	})
	//表单验证规则
	const rules = reactive({
		'stuNum': {
			type: 'string',
			required: true,
			message: '请输入账号',
			trigger: ['blur', 'change']
		},
		'password': {
			type: 'string',
			required: true,
			message: '请输入密码',
			trigger: ['blur', 'change']
		}
	})
	//登录
	const login = ()=>{
		formRef.value.validate().then(async(res) => {
			let result = await loginApi(userInfo)
			if(result && result.code == 200){
				uni.setStorageSync("userId", result.data)
				uni.switchTab({
					url:'../index/index'
				})
			}
		})
	}
	//去注册
	const toRegister = ()=>{
		uni.navigateTo({
			url:'../register/register'
		})
	}
</script>

<style>
	page {
		background-color: #f0faf6;
	}
</style>
<style scoped lang="scss">
	.login-page {
		min-height: 100vh;
		background: linear-gradient(160deg, #6ECEB0 0%, #3ABFA0 40%, #f0faf6 70%);
		display: flex;
		flex-direction: column;
		align-items: center;
	}

	/* 品牌顶部区域 */
	.brand-header {
		display: flex;
		flex-direction: column;
		align-items: center;
		padding: 100rpx 0 70rpx;

		.brand-logo {
			width: 128rpx;
			height: 128rpx;
			background: rgba(255, 255, 255, 0.3);
			border-radius: 50%;
			display: flex;
			align-items: center;
			justify-content: center;
			padding: 12rpx;
			box-shadow: 0 8rpx 24rpx rgba(0,0,0,0.12);
		}

		.brand-title {
			margin-top: 24rpx;
			font-size: 44rpx;
			font-weight: bold;
			color: #fff;
			letter-spacing: 4rpx;
		}

		.brand-slogan {
			margin-top: 12rpx;
			font-size: 26rpx;
			color: rgba(255, 255, 255, 0.85);
			letter-spacing: 2rpx;
		}
	}

	/* 表单卡片 */
	.form-card {
		width: 680rpx;
		background: #fff;
		border-radius: 32rpx;
		padding: 60rpx 50rpx 50rpx;
		box-shadow: 0 16rpx 48rpx rgba(60, 180, 150, 0.18);

		:deep(.uv-form-item__label) {
			font-size: 30rpx;
			color: #333;
			font-weight: 500;
		}

		:deep(.uv-form-item__body) {
			padding: 16rpx 0;
		}
	}

	/* 按钮组 */
	.btn-group {
		margin-top: 60rpx;
		display: flex;
		flex-direction: column;
	}
</style>
