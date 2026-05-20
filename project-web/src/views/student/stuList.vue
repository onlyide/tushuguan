<template>
  <el-main>
    <!-- 搜索栏 -->
    <el-form :model="searchParm" :inline="true" size="default">
      <el-form-item>
        <el-select
          v-model="searchParm.classId"
          class="m-2"
          placeholder="请选择班级"
          size="default"
        >
          <el-option
            v-for="item in options"
            :key="item['value']"
            :label="item['label']"
            :value="item['value']"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-input
          v-model="searchParm.stuName"
          placeholder="请输入姓名"
        ></el-input>
      </el-form-item>
      <el-form-item>
        <el-input
          v-model="searchParm.phone"
          placeholder="请输入电话"
        ></el-input>
      </el-form-item>
      <el-form-item>
        <el-input
          v-model="searchParm.stuNum"
          placeholder="请输入学号"
        ></el-input>
      </el-form-item>
      <el-form-item>
        <el-button @click="searchBtn" icon="Search">搜索</el-button>
        <el-button @click="resetBtn" icon="Close" type="danger" plain
          >重置</el-button
        >
        <el-button icon="Plus" type="primary" @click="addBtn">新增</el-button>
      </el-form-item>
    </el-form>
    <!-- 表格 -->
    <el-table :height="tableHeight" :data="tableList" border stripe>
      <el-table-column label="姓名" prop="stuName"></el-table-column>
      <el-table-column label="性别" prop="sex">
        <template #default="scope">
          <el-tag v-if="scope.row.sex == '0'" size="defult">男</el-tag>
          <el-tag v-if="scope.row.sex == '1'" type="danger" size="defult"
            >女</el-tag
          >
        </template>
      </el-table-column>
      <el-table-column label="电话" prop="phone"></el-table-column>
      <el-table-column label="学号" prop="stuNum"></el-table-column>
      <el-table-column label="性别" prop="status">
        <template #default="scope">
          <el-tag v-if="scope.row.status == '0'" size="defult">启用</el-tag>
          <el-tag v-if="scope.row.status == '1'" type="danger" size="defult"
            >停用</el-tag
          >
        </template>
      </el-table-column>
      <el-table-column label="操作" width="320" align="center">
        <template #default="scope">
          <el-button
            type="primary"
            icon="Edit"
            size="default"
            @click="editBtn(scope.row)"
            >编辑</el-button
          >
          <el-button
            type="warning"
            icon="Delete"
            size="default"
            @click="resetPasswordBtn(scope.row)"
            >重置密码</el-button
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
    @on-close="onClose"
    @on-confirm="commit"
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
        <el-form-item prop="classId" label="班级">
          <el-select
            style="width: 100%"
            v-model="addModel.classId"
            class="m-2"
            placeholder="请选择班级"
            size="default"
          >
            <el-option
              v-for="item in options"
              :key="item['value']"
              :label="item['label']"
              :value="item['value']"
            />
          </el-select>
        </el-form-item>
        <el-form-item prop="stuName" label="姓名:">
          <el-input
            v-model="addModel.stuName"
            placeholder="请输入姓名"
          ></el-input>
        </el-form-item>
        <el-form-item prop="sex" label="性别:">
          <el-radio-group v-model="addModel.sex">
            <el-radio :label="'0'">男</el-radio>
            <el-radio :label="'1'">女</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item prop="phone" label="电话:">
          <el-input
            v-model="addModel.phone"
            placeholder="请输入电话"
          ></el-input>
        </el-form-item>
        <el-form-item prop="stuNum" label="学号:">
          <el-input
            v-model="addModel.stuNum"
            placeholder="请输入学号"
          ></el-input>
        </el-form-item>
        <el-form-item prop="status" label="状态:">
          <el-radio-group v-model="addModel.status">
            <el-radio :label="'0'">启用</el-radio>
            <el-radio :label="'1'">停用</el-radio>
          </el-radio-group>
        </el-form-item>
      </el-form>
    </template>
  </SysDialog>
</template>

<script setup lang="ts">
import { nextTick, onMounted, reactive, ref } from "vue";
import { getSelectApi } from "@/api/classes/index";
import SysDialog from "@/components/SysDialog.vue";
import useDialog from "@/hooks/useDialog";
import { ElMessage, FormInstance } from "element-plus";
import {
  addApi,
  getListApi,
  Student,
  editApi,
  deleteApi,
  resetPasswordApi
} from "@/api/student/index";
import useInstance from "@/hooks/useInstance";
//获取全局属性
const { global } = useInstance();
//表单ref属性
const addRef = ref<FormInstance>();
//弹框属性
const { dialog, onClose, onShow } = useDialog();
//搜索绑定对象
const searchParm = reactive({
  currentPage: 1,
  pageSize: 10,
  stuName: "",
  phone: "",
  classId: "",
  stuNum: "",
  total: 0,
});
//新增和编辑的标识
const tags = ref("");
//新增
const addBtn = () => {
  tags.value = "0";
  //清空表单
  addRef.value?.resetFields();
  dialog.title = "新增";
  dialog.height = 300;
  onShow();
};
//编辑
const editBtn = (row: Student) => {
  console.log(row);
  tags.value = "1";
  dialog.title = "编辑";
  dialog.height = 300;
  onShow();
  //设置回显的数据
  nextTick(() => {
    Object.assign(addModel, row);
  });
  //清空表单
  addRef.value?.resetFields();
};
//删除
const deleteBtn = async (row: Student) => {
  console.log(row);
  const confirm = await global.$myconfirm("确定删除该数据吗?");
  if (confirm) {
    let res = await deleteApi(row.stuId);
    if (res && res.code == 200) {
      ElMessage.success(res.msg);
      getList();
    }
  }
};
//重置密码
const resetPasswordBtn = async (row: Student) => {
  console.log(row);
  const confirm = await global.$myconfirm("确定重置密码吗，重置后密码为【666666】");
  if (confirm) {
    let res = await resetPasswordApi(row.stuId);
    if (res && res.code == 200) {
      ElMessage.success(res.msg);
      getList();
    }
  }
};
//搜索
const searchBtn = () => {
  getList();
};
//重置
const resetBtn = () => {
  searchParm.classId = "";
  searchParm.currentPage = 1;
  searchParm.phone = "";
  searchParm.stuName = "";
  searchParm.stuNum = "";
  getList();
};
//获取班级下拉数据
const options = ref([]);
const getSelect = async () => {
  let res = await getSelectApi();
  if (res && res.code == 200) {
    options.value = res.data;
  }
};
//新增表单绑定的对象
const addModel = reactive({
  stuId: "",
  classId: "",
  stuName: "",
  sex: "",
  phone: "",
  stuNum: "",
  password: "",
  status: "",
});
//表单验证规则
const rules = reactive({
  classId: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择班级",
    },
  ],
  stuName: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写姓名",
    },
  ],
  sex: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择性别",
    },
  ],
  phone: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写电话",
    },
  ],
  stuNum: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写学号",
    },
  ],
  status: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择状态",
    },
  ],
});
//提交表单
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
        getList();
        onClose();
      }
    }
  });
};
//表格数据
const tableList = ref([]);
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
//表格高度
const tableHeight = ref(0);

onMounted(() => {
  getSelect();
  getList();
  nextTick(() => {
    tableHeight.value = window.innerHeight - 230;
  });
});
</script>

<style scoped></style>
