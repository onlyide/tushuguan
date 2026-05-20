<template>
  <el-main>
    <!-- 搜索 -->
    <el-form :model="searchParm" :inline="true" size="default">
      <el-form-item>
        <el-select
          v-model="searchParm.majorId"
          class="m-2"
          placeholder="请选择专业"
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
        <el-date-picker
          format="YYYY"
          value-format="YYYY"
          v-model="searchParm.years"
          type="year"
          placeholder="请选择年份"
        />
      </el-form-item>
      <el-form-item>
        <el-input
          placeholder="请输入班级名称"
          v-model="searchParm.className"
        ></el-input>
      </el-form-item>
      <el-form-item>
        <el-button icon="Search" @click="searchBtn">搜索</el-button>
        <el-button type="danger" plain icon="Close" @click="resetBtn"
          >重置</el-button
        >
        <el-button icon="Plus" type="primary" @click="addBtn">新增</el-button>
      </el-form-item>
    </el-form>
    <!-- 表格 -->
    <el-table :height="tableHeight" :data="tableList" border stripe>
      <el-table-column label="班级名称" prop="className"></el-table-column>
      <el-table-column label="所属专业" prop="majorName"></el-table-column>
      <el-table-column label="招生年份" prop="years"></el-table-column>
      <el-table-column label="班级编号" prop="calssNum"></el-table-column>
      <el-table-column label="序号" prop="orderNum"></el-table-column>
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
  </el-main>
  <!-- 新增 -->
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
        label-width="85px"
        :inline="false"
        size="default"
      >
        <el-form-item prop="className" label="班级名称:">
          <el-input v-model="addModel.className"></el-input>
        </el-form-item>
        <el-form-item prop="majorId" label="所属专业:">
          <el-select
            style="width: 100%"
            v-model="addModel.majorId"
            class="m-2"
            placeholder="请选择专业"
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
        <el-form-item prop="years" label="招生年份:">
          <el-date-picker
            style="width: 100%"
            format="YYYY"
            value-format="YYYY"
            v-model="addModel.years"
            type="year"
            placeholder="请选择年份"
          />
        </el-form-item>
        <el-form-item prop="calssNum" label="班级编号:">
          <el-input v-model="addModel.calssNum"></el-input>
        </el-form-item>
        <el-form-item prop="orderNum" label="序号:">
          <el-input v-model="addModel.orderNum"></el-input>
        </el-form-item>
      </el-form>
    </template>
  </SysDialog>
</template>

<script setup lang="ts">
import { nextTick, onMounted, reactive, ref } from "vue";
import { selectApi } from "@/api/major/index";
import {
  addApi,
  getListApi,
  SysClass,
  editApi,
  deleteApi,
} from "@/api/classes/index";
import SysDialog from "@/components/SysDialog.vue";
import useDialog from "@/hooks/useDialog";
import { ElMessage, FormInstance } from "element-plus";
import useInstance from "@/hooks/useInstance";
//获取全局属性
const { global } = useInstance();
//表单ref属性
const addRef = ref<FormInstance>();
//弹框属性
const { dialog, onClose, onShow } = useDialog();
//搜索表单绑定对象
const searchParm = reactive({
  currentPage: 1,
  pageSize: 10,
  className: "",
  majorId: "",
  years: "",
  total: 0,
});
//新增表单对象
const addModel = reactive({
  classId: "",
  majorId: "",
  className: "",
  years: "",
  calssNum: "",
  orderNum: "",
});
//表单验证规则
const rules = reactive({
  className: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写班级名称",
    },
  ],
  majorId: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择专业",
    },
  ],
  years: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择招生年份",
    },
  ],
  calssNum: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写班级编号",
    },
  ],
});
//搜索
const searchBtn = () => {
  console.log(searchParm);
  getList();
};
//重置
const resetBtn = () => {
  searchParm.className = "";
  searchParm.currentPage = 1;
  searchParm.majorId = "";
  searchParm.years = "";
  getList();
};
//新增、编辑的标识
const tags = ref("");
//新增
const addBtn = () => {
  tags.value = "0";
  //清空表单
  addRef.value?.resetFields();
  dialog.title = "新增";
  onShow();
};
//编辑
const editBtn = (row: SysClass) => {
  tags.value = "1";
  console.log(row);
  dialog.title = "编辑";
  //数据回显
  nextTick(() => {
    Object.assign(addModel, row);
  });
  onShow();
  //清空表单
  addRef.value?.resetFields();
};
//删除
const deleteBtn = async (row: SysClass) => {
  console.log(row);
  const confirm = await global.$myconfirm("确定删除该数据吗?");
  if (confirm) {
    let res = await deleteApi(row.classId);
    if (res && res.code == 200) {
      ElMessage.success(res.msg);
      //调用表格
      getList();
    }
  }
};
//获取专业下拉数据
const options = ref([]);
const select = async () => {
  let res = await selectApi();
  if (res && res.code == 200) {
    options.value = res.data;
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
        //调用表格
        getList();
        //关闭弹框
        onClose();
      }
    }
  });
};
//表格数据获取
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
  select();
  getList();
  nextTick(() => {
    tableHeight.value = window.innerHeight - 230;
  });
});
</script>

<style scoped></style>
