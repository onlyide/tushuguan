// 图片基础URL配置
const imageBaseUrl = 'http://localhost:8089'

/**
 * 处理图片路径，转换为完整URL
 * @param {string} path - 图片相对路径或完整路径
 * @returns {string} 完整图片URL
 */
export const getFullImageUrl = (path) => {
  if (!path) return ''
  // 已经是完整URL，直接返回
  if (path.startsWith('http://') || path.startsWith('https://')) {
    return path
  }
  // 已经是 /upload/ 开头
  if (path.startsWith('/upload/')) {
    return imageBaseUrl + path
  }
  // 相对路径，添加 /upload/ 前缀
  return imageBaseUrl + '/upload/' + path
}

export default {
  imageBaseUrl,
  getFullImageUrl
}
