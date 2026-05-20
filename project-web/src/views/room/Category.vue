<template>
  <el-main>
    <!-- 搜索 -->
    <el-form :model="searchParm" :inline="true" size="defult">
      <el-form-item>
        <el-input
          v-model="searchParm.categoryName"
          placeholder="请输入类型名称"
        ></el-input>
      </el-form-item>
      <el-form-item>
        <el-button @click="searchBtn" icon="Search">搜索</el-button>
        <el-button @click="resetBtn" icon="Close" type="danger" plain
          >重置</el-button
        >
        <el-button type="primary" icon="Plus" @click="addBtn">新增</el-button>
      </el-form-item>
    </el-form>
    <!-- 表格 -->
    <el-table :height="tableHeight" :data="tableList" border stripe>
      <el-table-column prop="categoryName" label="类型名称"></el-table-column>
      <el-table-column prop="orderNum" label="序号"></el-table-column>
      <el-table-column label="操作" width="230" align="center">
        <template #default="scope">
          <el-button
            type="primary"
            icon="Edit"
            size="default"
            @click="editBtn(scope.row)"
            >编辑</el-button
          >
          <el-button
            type="danger"
            icon="Delete"
            size="default"
            @click="deleteBtn(scope.row)"
            >删除</el-button
          >
        </template>
      </el-table-column>
    </el-table>
    <!-- 分页 -->
    <el-pagination
      @size-change="sizeChange"
      @current-change="currentChange"
      :current-page.sync="searchParm.currentPage"
      :page-sizes="[10, 20, 40, 80, 100]"
      :page-size="searchParm.pageSize"
      layout="total, sizes, prev, pager, next, jumper"
      :total="searchParm.total"
      background
    >
    </el-pagination>
  </el-main>
  <!-- 新增弹框 -->
  <SysDialog
    :title="dialog.title"
    :width="dialog.width"
    :height="dialog.height"
    :visible="dialog.visible"
    @onClose="onClose"
    @onConfirm="commit"
  >
    <template v-slot:content>
      <el-form
        :model="addModel"
        ref="addRef"
        :rules="rules"
        label-width="80px"
        :inline="false"
        size="default"
      >
        <el-form-item prop="categoryName" label="类型名称">
          <el-input v-model="addModel.categoryName"></el-input>
        </el-form-item>
        <el-form-item prop="orderNum" label="序号">
          <el-input v-model="addModel.orderNum"></el-input>
        </el-form-item>
      </el-form>
    </template>
  </SysDialog>
</template>

<script setup lang="ts">
import { nextTick, onMounted, reactive, ref } from "vue";
import SysDialog from "@/components/SysDialog.vue";
import useDialog from "@/hooks/useDialog";
import { ElMessage, FormInstance } from "element-plus";
import {
  addApi,
  getListApi,
  RoomCategory,
  editApi,
  deleteApi,
} from "@/api/room_category/index";
import useInstance from "@/hooks/useInstance";
//全局属性
const { global } = useInstance();
//表单ref属性
const addRef = ref<FormInstance>();
//获取弹框属性
const { dialog, onClose, onShow } = useDialog();
//搜索栏绑定表单对象
const searchParm = reactive({
  currentPage: 1,
  pageSize: 10,
  categoryName: "",
  total: 0,
});
//新增表单绑定的对象
const addModel = reactive({
  categoryId: "",
  categoryName: "",
  orderNum: "",
});
//表单验证规则
const rules = reactive({
  categoryName: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写名称",
    },
  ],
});
//编辑和新增的标识
const tags = ref("");
//新增
const addBtn = () => {
  tags.value = "0";
  //清空表单
  addRef.value?.resetFields();
  dialog.title = "新增";
  dialog.height = 180;
  onShow();
};
//编辑按钮
const editBtn = (row: RoomCategory) => {
  tags.value = "1";
  console.log(row);
  //清空表单
  addRef.value?.resetFields();
  dialog.title = "编辑";
  dialog.height = 180;
  onShow();
  nextTick(() => {
    Object.assign(addModel, row);
  });
};
//删除
const deleteBtn = async (row: RoomCategory) => {
  console.log(row);
  const confirm = await global.$myconfirm("确定删除该数据吗?");
  if (confirm) {
    let res = await deleteApi(row.categoryId);
    if (res && res.code == 200) {
      ElMessage.success(res.msg);
      //刷新表格
      getList();
    }
  }
};
//表单提交
const commit = () => {
  addRef.value?.validate(async (valid) => {
    if (valid) {
      let res = null;
      if (tags.value == "0") {
        res = await addApi(addModel);
      } else {
        res = await editApi(addModel);
      }
      if (res && res.code == 200) {
        ElMessage.success(res.msg);
        //刷新表格
        getList();
        onClose();
      }
    }
  });
};
//表格数据
const tableList = ref([]);
//获取列表数据
const getList = async () => {
  let res = await getListApi(searchParm);
  if (res && res.code == 200) {
    console.log(res);
    tableList.value = res.data.records;
    searchParm.total = res.data.total;
  }
};
//页容量改变时触发
const sizeChange = (size: number) => {
  searchParm.pageSize = size;
  getList();
};
//页数改变时触发
const currentChange = (page: number) => {
  searchParm.currentPage = page;
  getList();
};
//搜索
const searchBtn = () => {
  getList();
};
//重置
const resetBtn = () => {
  searchParm.categoryName = "";
  searchParm.currentPage = 1;
  getList();
};
//表格高度
const tableHeight = ref(0);
onMounted(() => {
  getList();
  nextTick(() => {
    tableHeight.value = window.innerHeight - 230;
  });
});
</script>

<style scoped></style>
