  <template>
    <div :class="{ 'hide-upload': hideUpload }">
      <el-upload
        action="#"
        list-type="picture-card"
        :auto-upload="false"
        ref="uploadRef"
        :on-change="uploadFile"
        :on-remove="handleRemove"
        :file-list="fileList"
        :limit="1"
        :on-exceed="moreLimit"
      >
        <el-icon><Plus /></el-icon>
      </el-upload>
    </div>
    <el-dialog v-model="dialogVisible">
      <img w-full :src="dialogImageUrl" alt="Preview Image" />
    </el-dialog>
  </template>
  
  <script setup lang="ts">
  import { uploadImageApi, deleteImageApi } from "@/api/img/index";
  import { ref, computed, watch } from "vue";
  import { Plus } from "@element-plus/icons-vue";
  import { NewType } from "@/type/BaseType";
  import { ElMessage, UploadFile, UploadUserFile,UploadFiles } from "element-plus";
  //注册事件
  const emit = defineEmits(['getImg'])
  //图片上传组件的ref属性
  const uploadRef = ref();
  const dialogImageUrl = ref("");
  const dialogVisible = ref(false);
  // 控制上传按钮是否显示（已有1张图片时隐藏）
  const hideUpload = computed(() => {
    return (props.fileList?.length || 0) + newImgRes.value.newImgUrl.length >= 1;
  });
  type PropType = {
    fileList: UploadUserFile[];
    oldUrl: Array<{ url: string }>;
    type?: string;  // 图片类型：room / lost / student
  };
  //接收父组件传递的参数
  const props = withDefaults(defineProps<PropType>(), {
    fileList: () => [],
    oldUrl: () => [],
    type: 'room',  // 默认 room 类型
  });
  //返回给父组件的值
  const newImgRes = ref<NewType>({
    newImgUrl: [],
    deleteUrl: [],
  });
  
  //删除图片
  const handleRemove = async (file: UploadFile) => {
    // 获取相对路径（如 "room/xxx.jpg"）
    let filePath = '';
    
    // 从 file.url 获取（编辑时，已上传的文件有 url）
    if (file.url) {
        // /upload/room/xxx.jpg -> room/xxx.jpg
        if (file.url.startsWith('/upload/')) {
            filePath = file.url.substring('/upload/'.length);
        } else if (file.url.startsWith('http')) {
            // http://localhost:8089/upload/room/xxx.jpg -> room/xxx.jpg
            const idx = file.url.indexOf('/upload/');
            if (idx !== -1) {
                filePath = file.url.substring(idx + '/upload/'.length);
            }
        } else {
            filePath = file.url;
        }
    }
    
    // 从 file.name 获取（新上传的文件，name 被设置为相对路径）
    if (!filePath && file.name) {
        filePath = file.name;
    }
    
    // 调用后端删除接口，删除服务器上的文件
    if (filePath) {
      try {
        const res = await deleteImageApi(filePath);
        if (res && res.code === 200) {
          ElMessage.success('图片已从服务器删除');
        }
      } catch (error) {
        ElMessage.warning('服务器文件删除失败，但已从列表移除');
      }
    }
    
    // 判断是旧图片还是新图片
    const comparePath1 = '/upload/' + filePath;
    const comparePath2 = filePath;
    if(props.oldUrl.some(item => item.url === comparePath1 || item.url === comparePath2)){
      // 使用完整路径（与 oldUrl 格式一致），确保 getImg 中过滤逻辑能正确匹配
      newImgRes.value.deleteUrl.push({url: comparePath1})
      emit("getImg", newImgRes.value);
    }else{
      let images = newImgRes.value.newImgUrl.filter((item) => {
          return item.url !== comparePath1 && item.url !== comparePath2;
      });
      newImgRes.value.newImgUrl = images;
      emit("getImg", newImgRes.value);
    }
  };
  //文件个数超出
  const moreLimit = (files: File[], uploadFiles: UploadFiles) => {
    console.log(files)
    ElMessage.warning("最多只能上传1张图片!");
  };
  //上传数据提交
  const uploadFile = async (file: any) => {
    //判断选择的图片是不是图片类型
    const typeArr = ["image/png", "image/gif", "image/jpeg", "image/webp"];
    const isImg = typeArr.indexOf(file.raw.type) !== -1;
    const isMore3M = file.size / 1024 / 1024 < 3;
    if (!isImg) {
      ElMessage.warning("只能上传图片类型!");
      uploadRef.value?.clearFiles();
      return;
    }
    if (!isMore3M) {
      ElMessage.warning("图片大小不能超过3M!");
      uploadRef.value?.clearFiles();
      return;
    }
    //组装上传的数据
    const formData = new FormData();
    formData.append("file", file.raw);
    formData.append("type", props.type || 'room');
    //提交数据
    const res = await uploadImageApi(formData)
    if(res && res.code == 200 && res.data){
      ElMessage.success('图片上传成功')
      // 使用相对路径，让Vite代理生效
      const relativePath = res.data.startsWith('/') ? res.data : '/upload/' + res.data
      file.name = res.data  // 存相对路径，方便删除逻辑判断
      //设置到返回子组件的数据里面
      newImgRes.value.newImgUrl.push({
        url: relativePath
      })
      emit('getImg',newImgRes.value)
    }
  };
  //清空数据
  const clearimg = ()=>{
    uploadRef.value?.clearFiles();
    newImgRes.value.deleteUrl = [];
    newImgRes.value.newImgUrl = [];
  }
  defineExpose({
    clearimg
  })
  </script>
  
  <style scoped>
  /* 隐藏上传按钮（当已有1张图片时） */
  .hide-upload :deep(.el-upload--picture-card) {
    display: none;
  }
  </style>
  