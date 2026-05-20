const baseUrl = 'http://localhost:8089'
// const baseUrl = 'http://192.168.31.70:8089'  
const http = (options = {}) => {
	return new Promise((resolve, reject) => {
		// 对于GET请求，将data转换为查询参数
		let url = baseUrl + options.url || '';
		if (options.type === 'get' && options.data && Object.keys(options.data).length > 0) {
			const queryString = Object.keys(options.data).map(key => `${key}=${options.data[key]}`).join('&');
			url += (url.includes('?') ? '&' : '?') + queryString;
			options.data = {}; // 清空data，因为已经追加到URL中
		}
		console.log('Request URL:', url);
		uni.request({
			url: url,
			method: options.type || 'GET',
			data: options.data || {},
			header: options.header || {},
		}).then((response) => {
			// console.log(response)
			if (response.data && response.data.code == 200) {
				resolve(response.data);
			} else {
				// console.log('')
				uni.showToast({
					icon: 'none',
					title: response.data.msg,
					duration: 2000
				});
			}

		}).catch(error => {
			reject(error)
		})
	});
}
const get = (url, data, options = {}) => {
	options.type = 'get';
	options.data = data;
	options.url = url;
	// 打印请求的URL和参数，用于调试
	console.log('GET Request - URL:', url, 'Params:', data);
	return http(options)
}
const post = (url, data, options = {}) => {
	options.type = 'post';
	options.data = data;
	options.url = url;
	return http(options)
}
const put = (url, data, options = {}) => {
	options.type = 'put';
	options.data = data;
	options.url = url;
	return http(options)
}
const upload = (parm) => {
	return new Promise((resolve, reject) => {
		uni.uploadFile({
			url: baseUrl + parm.url,
			filePath: parm.filePath,
			name: 'file',
			formData: {
				openid: uni.getStorageSync('openid')
			},
			header: {
				// Authorization: uni.getStorageSync("token")
			},
			success: (res) => {
				resolve(res.data);
			},
			fail: (error) => {
				reject(error)
			}
		})
	})
}
export default {
	get,
	post,
	put,
	upload,
	baseUrl
}
