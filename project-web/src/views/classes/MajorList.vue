<template>
  <el-main>
    <!-- 搜索栏 -->
    <el-form :model="searchParm" :inline="true" size="default">
      <el-form-item>
        <el-input
          v-model="searchParm.majorName"
          placeholder="请输入专业名称"
        ></el-input>
      </el-form-item>
      <el-form-item>
        <el-button @click="searchBtn" icon="Search">搜索</el-button>
        <el-button @click="resetBtn" type="danger" plain icon="Close"
          >重置</el-button
        >
        <el-button type="primary" @click="addBtn" icon="Plus">新增</el-button>
      </el-form-item>
    </el-form>
    <!-- 表格数据 -->
    <el-table :height="tableHeight" :data="tableList" border stripe>
      <el-table-column label="专业名称" prop="majorName"></el-table-column>
      <el-table-column label="专业编号" prop="majorNum"></el-table-column>
      <el-table-column label="操作" width="220" align="center">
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

    <!-- 新增、编辑弹框 -->
    <SysDialog
      :title="dialog.title"
      :visible="dialog.visible"
      :width="dialog.width"
      :height="dialog.height"
      @on-close="onClose"
      @on-confirm="commite"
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
          <el-form-item prop="majorName" label="专业名称">
            <el-input v-model="addModel.majorName"></el-input>
          </el-form-item>
          <el-form-item prop="majorNum" label="专业编号">
            <el-input v-model="addModel.majorNum"></el-input>
          </el-form-item>
          <el-form-item prop="orderNum" label="序号">
            <el-input v-model="addModel.orderNum"></el-input>
          </el-form-item>
        </el-form>
      </template>
    </SysDialog>
  </el-main>
</template>

<script setup lang="ts">
import { nextTick, onMounted, reactive, ref } from "vue";
import SysDialog from "@/components/SysDialog.vue";
import useDialog from "@/hooks/useDialog";
import { ElMessage, FormInstance } from "element-plus";
import { addApi, getListApi, editApi, deleteApi } from "@/api/major/index";
import { Major } from "@/api/major/MajorModel";
import useInstance from "@/hooks/useInstance";
//获取全局属性
const { global } = useInstance();
//表单的ref属性
const addRef = ref<FormInstance>();
//弹框属性
const { dialog, onClose, onShow } = useDialog();
//搜索表单
const searchParm = reactive({
  currentPage: 1,
  pageSize: 10,
  majorName: "",
  total: 0,
});
//新增表单对象
const addModel = reactive({
  majorId: "",
  majorName: "",
  majorNum: "",
  orderNum: "",
});
//表单验证规则
const rules = reactive({
  majorName: [
    {
      required: true,
      message: "请输入专业名称",
      trigger: "change",
    },
  ],
  majorNum: [
    {
      required: true,
      message: "请输入专业编号",
      trigger: "change",
    },
  ],
});
//搜索
const searchBtn = () => {
  getList();
};
//重置
const resetBtn = () => {
  searchParm.currentPage = 1;
  searchParm.majorName = "";
  getList();
};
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
const editBtn = (row: Major) => {
  console.log(row);
  tags.value = "1";
  dialog.title = "编辑";
  dialog.height = 180;
  onShow();
  //设置数据回显
  nextTick(() => {
    Object.assign(addModel, row);
  });
  //清空表单
  addRef.value?.resetFields();
};
//删除
const deleteBtn = async (row: Major) => {
  console.log(row);
  const confirm = await global.$myconfirm("确定删除该数据吗?");
  if (confirm) {
    let res = await deleteApi(row.majorId);
    if (res && res.code == 200) {
      //信息提示
      ElMessage.success(res.msg);
      //刷新列表
      getList();
    }
  }
};
//提交
const commite = () => {
  addRef.value?.validate(async (valid) => {
    if (valid) {
      let res = null;
      if (tags.value == "0") {
        res = await addApi(addModel);
      } else {
        res = await editApi(addModel);
      }
      if (res && res.code == 200) {
        //信息提示
        ElMessage.success(res.msg);
        //刷新列表
        getList();
        //关闭弹框
        onClose();
      }
    }
  });
};
//表格高度
const tableHeight = ref(0);
//表格数据
const tableList = ref([]);
//列表查询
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
onMounted(() => {
  getList();
  nextTick(() => {
    tableHeight.value = window.innerHeight - 230;
  });
});
</script>

<style scoped></style>
