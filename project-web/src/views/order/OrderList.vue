<template>
  <el-main>
    <!-- 搜索栏 -->
    <el-form :model="searchParm" :inline="true" size="default">
      <el-form-item>
        <el-select
          v-model="searchParm.useStatus"
          class="m-2"
          placeholder="请选择使用状态"
          size="default"
          style="width: 240px"
        >
          <el-option
            v-for="item in useOptions"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-select
          v-model="searchParm.status"
          class="m-2"
          placeholder="请选择签到状态"
          size="default"
          style="width: 240px"
        >
          <el-option
            v-for="item in signOptions"
            :key="item.value"
            :label="item.label"
            :value="item.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-input
          v-model="searchParm.stuName"
          placeholder="请输入预约人姓名"
          style="width: 200px"
          clearable
        />
      </el-form-item>
      <el-form-item>
        <el-button @click="searchBtn" icon="Search">搜索</el-button>
        <el-button @click="resetBtn" plain type="danger" icon="Close">重置</el-button>
      </el-form-item>
      <el-form-item>
        <el-button @click="batchDeleteBtn" plain type="danger" icon="Delete">批量删除</el-button>
      </el-form-item>
      <el-form-item>
        <el-button @click="cleanupBtn" plain type="warning" icon="Delete">清理已完成</el-button>
      </el-form-item>
    </el-form>
    <!-- 表格数据 -->
    <el-table :height="tableHeight" :data="tableList" border stripe @selection-change="handleSelectionChange">
        <el-table-column type="selection" width="55"></el-table-column>
        <el-table-column prop="roomName" label="阅览室名称"></el-table-column>
        <el-table-column prop="seatName" label="预约座位"></el-table-column>
        <el-table-column prop="stuName" label="预约人"></el-table-column>
        <el-table-column prop="phone" label="预约人电话"></el-table-column>
        <el-table-column prop="orderTime" label="预约时间"></el-table-column>
        <el-table-column prop="status" label="签到状态">
        <template #default="scope">
          <el-tag
            v-if="scope.row.status == '1'"
            type="primary"
            size="default"
            effect="dark"
            >已预约</el-tag
          >
          <el-tag
            v-if="scope.row.status == '2'"
            type="danger"
            size="default"
            effect="dark"
            >已签到</el-tag
          >
          <el-tag
            v-if="scope.row.status == '3'"
            type="success"
            size="default"
            effect="dark"
            >已签退</el-tag
          >
          <el-tag
            v-if="scope.row.status == '4'"
            type="warning"
            size="default"
            effect="dark"
            >已取消</el-tag
          >
        </template>
      </el-table-column>
      <el-table-column prop="useStatus" label="使用状态">
        <template #default="scope">
          <el-tag
            v-if="scope.row.useStatus == '0'"
            type="danger"
            size="default"
            effect="dark"
            >未使用</el-tag
          >
          <el-tag
            v-if="scope.row.useStatus == '1'"
            type="success"
            size="default"
            effect="dark"
            >使用中</el-tag
          >
        </template>
      </el-table-column>
      <el-table-column label="操作" width="100">
        <template #default="scope">
          <el-button
            type="danger"
            size="small"
            @click="deleteBtn(scope.row)"
            >删除</el-button
          >
        </template>
      </el-table-column>
    </el-table>
    <el-pagination
        @size-change="sizeChange"
        @current-change="currentChange"
        :current-page.sync="searchParm.currentPage"
        :page-sizes="[10, 20, 40, 80, 100]"
        :page-size="searchParm.pageSize"
        layout="total, sizes, prev, pager, next, jumper"
        :total="searchParm.total"
        background>
    </el-pagination>
  </el-main>
</template>

<script setup lang="ts">
import { nextTick, onMounted, reactive, ref } from "vue";
import { ElMessage, ElMessageBox } from "element-plus";
import { getListApi, deleteApi, batchDeleteApi, cleanupApi } from '@/api/select_seat/index'
//搜索参数
const searchParm = reactive({
  currentPage: 1,
  pageSize: 10,
  status: "",
  useStatus: "",
  stuName: "",
  total: 0,
  deleted: 0
});
//使用下拉数据
const useOptions = ref([
  {
    value: "",
    label: "全部",
  },
  {
    value: "0",
    label: "未使用",
  },
  {
    value: "1",
    label: "使用中",
  },
]);
//签到下拉数据
const signOptions = ref([
  {
    value: "",
    label: "全部",
  },
  {
    value: "1",
    label: "已预约",
  },
  {
    value: "2",
    label: "已签到",
  },
  {
    value: "3",
    label: "已签退",
  },
  {
    value: "4",
    label: "已取消"
  }
]);
//表格数据
const tableList = ref([])
//选中的记录
const selectedRows = ref<number[]>([])
//获取表格数据
const getList = async () => {
    let res = await getListApi(searchParm)
    if (res && res.code == 200) {
        tableList.value = res.data.records;
        searchParm.total = res.data.total;
    }
}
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
//搜索按钮
const searchBtn = () => {
    searchParm.currentPage = 1;
    getList()
}
//重置按钮
const resetBtn = () => {
    searchParm.currentPage = 1;
    searchParm.status = '';
    searchParm.stuName = '';
    searchParm.useStatus = '';
    getList()
}
//表格选择改变
const handleSelectionChange = (selection: any[]) => {
    selectedRows.value = selection.map((item: any) => item.selectId);
}
//单条删除按钮
const deleteBtn = (row: any) => {
    ElMessageBox.confirm('确定删除该预约记录吗？删除后可在回收站恢复。', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning',
    }).then(async () => {
        let res = await deleteApi(row.selectId);
        if (res && res.code == 200) {
            ElMessage.success('删除成功！');
            getList();
        }
    }).catch(() => {});
}
//批量删除按钮
const batchDeleteBtn = () => {
    if (selectedRows.value.length == 0) {
        ElMessage.warning('请选择要删除的记录！');
        return;
    }
    ElMessageBox.confirm(`确定删除选中的 ${selectedRows.value.length} 条记录吗？删除后可在回收站恢复。`, '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning',
    }).then(async () => {
        let res = await batchDeleteApi(selectedRows.value);
        if (res && res.code == 200) {
            ElMessage.success('批量删除成功！');
            getList();
        }
    }).catch(() => {});
}
//清理已完成
const cleanupBtn = () => {
    ElMessageBox.confirm('确定清理所有已签退和已取消的预约记录吗？', '提示', {
        confirmButtonText: '确定',
        cancelButtonText: '取消',
        type: 'warning',
    }).then(async () => {
        let res = await cleanupApi();
        if (res && res.code == 200) {
            ElMessage.success(res.msg);
            getList();
        }
    }).catch(() => {});
}
//表格高度
const tableHeight = ref(0)
onMounted(() => {
    getList()
    nextTick(() => {
        tableHeight.value = window.innerHeight - 280
    })
})
</script>

<style scoped></style>
