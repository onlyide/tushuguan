<template>
  <el-main style="padding: 20px;">
    <!-- 页面标题卡片 -->
    <el-card class="page-header-card" shadow="hover">
      <div class="header-content">
        <div class="header-left">
          <el-icon class="header-icon"><Menu /></el-icon>
          <div>
            <h2 class="page-title">菜单权限管理</h2>
            <p class="page-desc">配置系统导航菜单、页面路由和按钮权限</p>
          </div>
        </div>
        <div class="header-stats">
          <div class="stat-item">
            <span class="stat-num">{{ tableList.length }}</span>
            <span class="stat-label">菜单总数</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-num">{{ getTypeCount('0') }}</span>
            <span class="stat-label">目录</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-num">{{ getTypeCount('1') }}</span>
            <span class="stat-label">菜单</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-num">{{ getTypeCount('2') }}</span>
            <span class="stat-label">按钮</span>
          </div>
        </div>
      </div>
    </el-card>

    <!-- 操作按钮卡片 -->
    <el-card class="action-card" shadow="never">
      <div class="action-bar">
        <div class="tips">
          <el-icon><InfoFilled /></el-icon>
          <span>点击展开按钮可查看子菜单，支持新增、编辑、删除操作</span>
        </div>
        <el-button
          v-if="global.$hasPerm(['sys:menu:add'])"
          type="primary"
          icon="Plus"
          size="default"
          @click="addBtn"
          >新增菜单</el-button>
      </div>
    </el-card>

    <!-- 表格卡片 -->
    <el-card class="table-card" shadow="hover">
      <template #header>
        <div class="table-header">
          <span><el-icon><List /></el-icon> 菜单列表</span>
        </div>
      </template>
      <!-- 表格 -->
      <el-table
        class="menu-table"
        :data="tableList"
        :height="tableHeight"
        row-key="menuId"
        border
        stripe
        highlight-current-row
      >
        <el-table-column label="菜单名称" prop="title" min-width="140">
          <template #default="scope">
            <div class="menu-name-cell">
              <el-icon v-if="scope.row.icon" class="menu-icon"><component :is="scope.row.icon"></component></el-icon>
              <span>{{ scope.row.title }}</span>
            </div>
          </template>
        </el-table-column>
        <el-table-column label="类型" prop="type" width="100" align="center">
          <template #default="scope">
            <el-tag
              :type="scope.row.type == '0' ? 'warning' : scope.row.type == '1' ? 'success' : 'info'"
              effect="plain"
              round
              size="small"
            >
              {{ scope.row.type == '0' ? '目录' : scope.row.type == '1' ? '菜单' : '按钮' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column label="上级菜单" prop="parentName" min-width="120">
          <template #default="scope">
            <span v-if="scope.row.parentName" class="parent-name">{{ scope.row.parentName }}</span>
            <span v-else class="no-parent">顶级</span>
          </template>
        </el-table-column>
        <el-table-column label="路由名称" prop="name" min-width="120"></el-table-column>
        <el-table-column label="路由地址" prop="path" min-width="140"></el-table-column>
        <el-table-column label="组件路径" prop="url" min-width="180" show-overflow-tooltip></el-table-column>
        <el-table-column label="权限字段" prop="code" min-width="140">
          <template #default="scope">
            <code v-if="scope.row.code" class="permission-code">{{ scope.row.code }}</code>
          </template>
        </el-table-column>
        <el-table-column label="排序" prop="orderNum" width="70" align="center"></el-table-column>
        <el-table-column v-if="global.$hasPerm(['sys:menu:edit','sys:menu:delete'])" label="操作" align="center" width="160" fixed="right">
          <template #default="scope">
            <div class="action-buttons">
              <el-button
                v-if="global.$hasPerm(['sys:menu:edit'])"
                type="primary"
                link
                icon="Edit"
                size="small"
                @click="editBtn(scope.row)"
              >编辑</el-button>
              <el-button
                v-if="global.$hasPerm(['sys:menu:delete'])"
                type="danger"
                link
                icon="Delete"
                size="small"
                @click="deleteBtn(scope.row.menuId)"
              >删除</el-button>
            </div>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 新增弹框 -->
    <SysDialog
      :title="dialog.title"
      :width="dialog.width"
      :height="dialog.height"
      :visible="dialog.visible"
      @on-close="onClose"
      @on-confirm="conmmit"
    >
      <template v-slot:content>
        <el-form
          :model="addModel"
          ref="addForm"
          :rules="rules"
          label-width="80px"
          :inline="false"
          size="default"
        >
          <el-form-item prop="type" label="菜单类型">
            <el-radio-group v-model="addModel.type">
              <el-radio :label="'0'">目录</el-radio>
              <el-radio :label="'1'">菜单</el-radio>
              <el-radio :label="'2'">按钮</el-radio>
            </el-radio-group>
          </el-form-item>
          <el-row :gutter="20">
            <el-col :span="12" :offset="0">
              <el-form-item label="上级菜单" prop="parentId">
                <el-tree-select
                  @check-change="treeClick"
                  v-model="addModel.parentId"
                  :data="treeList"
                  :render-after-expand="false"
                  show-checkbox
                  check-strictly
                />
              </el-form-item>
            </el-col>
            <el-col :span="12" :offset="0">
              <el-form-item label="菜单名称" prop="title">
                <el-input v-model="addModel.title"></el-input>
              </el-form-item>
            </el-col>
          </el-row>
          <el-row v-if="addModel.type != '2'" :gutter="20">
            <el-col :span="12" :offset="0">
              <el-form-item label="菜单图标" prop="icon">
                <el-input v-model="addModel.icon"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="12" :offset="0">
              <el-form-item label="路由名称" prop="name">
                <el-input v-model="addModel.name"></el-input>
              </el-form-item>
            </el-col>
          </el-row>
          <el-row :gutter="20">
            <el-col :span="12" :offset="0">
              <el-form-item label="菜单序号" prop="orderNum">
                <el-input v-model="addModel.orderNum"></el-input>
              </el-form-item>
            </el-col>
            <el-col :span="12" :offset="0">
              <el-form-item label="权限字段" prop="code">
                <el-input v-model="addModel.code"></el-input>
              </el-form-item>
            </el-col>
          </el-row>
          <el-row :gutter="20">
            <el-col v-if="addModel.type != '2'" :span="12" :offset="0">
              <el-form-item label="路由地址" prop="path">
                <el-input v-model="addModel.path"></el-input>
              </el-form-item>
            </el-col>
            <el-col v-if="addModel.type == '1'" :span="12" :offset="0">
              <el-form-item label="组件路径" prop="url">
                <el-input v-model="addModel.url"></el-input>
              </el-form-item>
            </el-col>
          </el-row>
        </el-form>
      </template>
    </SysDialog>
  </el-main>
</template>

<script setup lang="ts">
import SysDialog from "@/components/SysDialog.vue";
import useDialog from "@/hooks/useDialog";
import { ElMessage, FormInstance } from "element-plus";
import { nextTick, onMounted, reactive, ref } from "vue";
import {
  getParentApi,
  addApi,
  getListApi,
  editApi,
  deleteApi,
} from "@/api/menu/index";
import { MenuType } from "@/api/menu/MenuModel";
import useInstance from "@/hooks/useInstance";
const { global } = useInstance();
//表单ref属性
const addForm = ref<FormInstance>();
//弹框属性
const { dialog, onClose, onShow } = useDialog();
//表单高度
const tableHeight = ref(0)
//获取上级菜单数据
const treeList = ref([]);
const getParent = async () => {
  let res = await getParentApi();
  if (res && res.code == 200) {
    treeList.value = res.data;
  }
};

// 统计各类菜单数量
const getTypeCount = (type: string) => {
  return tableList.value.filter((item: any) => item.type === type).length;
};

//标识：区分新增和编辑
const tags = ref("");
//新增按钮
const addBtn = () => {
  tags.value = "0";
  dialog.title = "新增菜单";
  //获取上级菜单
  getParent();
  //显示弹框
  onShow();
  //清空表单
  addForm.value?.resetFields();
};

//表单绑定的对象
const addModel = reactive({
  menuId: "",
  parentId: "",
  title: "",
  code: "",
  name: "",
  path: "",
  url: "",
  type: "",
  icon: "",
  parentName: "",
  orderNum: "",
});
//上级菜单选中事件
const treeClick = (item: any) => {
  console.log(item);
  addModel.parentName = item.title;
};
//表单验证规则
const rules = reactive({
  parentId: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择上级菜单",
    },
  ],
  title: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写菜单名称",
    },
  ],
  code: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写权限字段",
    },
  ],
  name: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写路由名称",
    },
  ],
  path: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写路由地址",
    },
  ],
  url: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写组件路径",
    },
  ],
  type: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请选择菜单类型",
    },
  ],
  icon: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写菜单图标",
    },
  ],
  orderNum: [
    {
      required: true,
      trigger: ["blur", "change"],
      message: "请填写菜单序号",
    },
  ],
});
//编辑
const editBtn = async (row: MenuType) => {
  console.log(row);
  tags.value = "1";
  dialog.title = "编辑菜单";
  //获取上级菜单
  await getParent();
  //显示弹框
  onShow();
  //设置回显的数据
  nextTick(() => {
    Object.assign(addModel, row);
  });
  //清空表单
  addForm.value?.resetFields();
};
//删除
const deleteBtn = async (menuId: string) => {
  console.log(menuId);
  const confirm = await global.$myconfirm("确定删除该菜单吗？删除后将同时删除子菜单！");
  if (confirm) {
    let res = await deleteApi(menuId);
    if (res && res.code == 200) {
      ElMessage.success(res.msg);
      //刷新列表
      getList();
      onClose();
    }
  }
};
//表单提交
const conmmit = () => {
  addForm.value?.validate(async (valid) => {
    if (valid) {
      console.log("验证通过");
      console.log(addModel);
      let res = null;
      if (tags.value == "0") {
        res = await addApi(addModel);
      } else {
        res = await editApi(addModel);
      }
      if (res && res.code == 200) {
        ElMessage.success(res.msg);
        //刷新列表
        getList();
        onClose();
      }
    }
  });
};
//获取表格数据
const tableList = ref([]);
const getList = async () => {
  let res = await getListApi();
  if (res && res.code == 200) {
    tableList.value = res.data;
  }
};
onMounted(() => {
  getList();
  nextTick(()=>{
    tableHeight.value = window.innerHeight - 280;
  })
});
</script>

<style scoped>
/* 页面标题卡片 */
.page-header-card {
  margin-bottom: 16px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border: none;
  color: #fff;
}

.page-header-card :deep(.el-card__body) {
  padding: 20px;
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 16px;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 16px;
}

.header-icon {
  font-size: 40px;
  opacity: 0.9;
}

.page-title {
  margin: 0;
  font-size: 20px;
  font-weight: 600;
}

.page-desc {
  margin: 4px 0 0;
  font-size: 13px;
  opacity: 0.85;
}

.header-stats {
  display: flex;
  align-items: center;
  gap: 20px;
  background: rgba(255, 255, 255, 0.15);
  padding: 12px 24px;
  border-radius: 8px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 2px;
}

.stat-num {
  font-size: 24px;
  font-weight: 700;
}

.stat-label {
  font-size: 12px;
  opacity: 0.85;
}

.stat-divider {
  width: 1px;
  height: 36px;
  background: rgba(255, 255, 255, 0.3);
}

/* 操作按钮卡片 */
.action-card {
  margin-bottom: 16px;
}

.action-card :deep(.el-card__body) {
  padding: 12px 16px;
}

.action-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.tips {
  display: flex;
  align-items: center;
  gap: 6px;
  color: #909399;
  font-size: 13px;
}

.tips .el-icon {
  color: #409eff;
}

/* 表格卡片 */
.table-card :deep(.el-card__header) {
  padding: 14px 16px;
  background: #fafafa;
  border-bottom: 1px solid #ebeef5;
}

.table-header {
  display: flex;
  align-items: center;
  gap: 6px;
  font-weight: 600;
  color: #303133;
}

.table-header .el-icon {
  color: #409eff;
}

/* 菜单名称单元格 */
.menu-name-cell {
  display: flex;
  align-items: center;
  gap: 8px;
}

.menu-icon {
  color: #409eff;
  font-size: 16px;
}

/* 上级菜单 */
.parent-name {
  color: #606266;
}

.no-parent {
  color: #c0c4cc;
  font-style: italic;
}

/* 权限字段样式 */
.permission-code {
  background: #f0f2f5;
  padding: 2px 6px;
  border-radius: 4px;
  font-size: 12px;
  color: #606266;
  font-family: Consolas, Monaco, monospace;
}

/* 操作按钮 */
.action-buttons {
  display: flex;
  gap: 8px;
  justify-content: center;
}
</style>
