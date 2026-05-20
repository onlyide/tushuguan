<script>
export default {
  onLaunch: function () {
    console.log('App Launch')
  },
  onShow: function () {
    console.log('App Show')
  },
  onHide: function () {
    console.log('App Hide')
  },
}
</script>

<style lang='scss'>
	/*每个页面公共css */
	page {
		background: #f1f1f1;
	}

	@import '@/uni_modules/uv-ui-tools/index.scss';
</style>
