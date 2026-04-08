-- ----------------------------
-- 1、部门表
-- ----------------------------
drop table if exists sys_dept;
create table sys_dept (
  dept_id           bigint(20)      not null auto_increment    comment '部门id',
  parent_id         bigint(20)      default 0                  comment '父部门id',
  ancestors         varchar(50)     default ''                 comment '祖级列表',
  dept_name         varchar(30)     default ''                 comment '部门名称',
  order_num         int(4)          default 0                  comment '显示顺序',
  leader            varchar(20)     default null               comment '负责人',
  phone             varchar(11)     default null               comment '联系电话',
  email             varchar(50)     default null               comment '邮箱',
  status            char(1)         default '0'                comment '部门状态（0正常 1停用）',
  del_flag          char(1)         default '0'                comment '删除标志（0代表存在 2代表删除）',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time 	    datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  primary key (dept_id)
) engine=innodb auto_increment=200 comment = '部门表';

-- ----------------------------
-- 初始化-部门表数据
-- ----------------------------
insert into sys_dept values(100,  0,   '0',          '办公管理',   0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(101,  100, '0,100',      '总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(102,  100, '0,100',      '分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(103,  101, '0,100,101',  '研发部门',   1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(104,  101, '0,100,101',  '市场部门',   2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(105,  101, '0,100,101',  '测试部门',   3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(106,  101, '0,100,101',  '财务部门',   4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(107,  101, '0,100,101',  '运维部门',   5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(108,  102, '0,100,102',  '市场部门',   1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);
insert into sys_dept values(109,  102, '0,100,102',  '财务部门',   2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', null);


-- ----------------------------
-- 2、用户信息表
-- ----------------------------
drop table if exists sys_user;
create table sys_user (
  user_id           bigint(20)      not null auto_increment    comment '用户ID',
  dept_id           bigint(20)      default null               comment '部门ID',
  user_name         varchar(30)     not null                   comment '用户账号',
  nick_name         varchar(30)     not null                   comment '用户昵称',
  user_type         varchar(2)      default '00'               comment '用户类型（00系统用户）',
  email             varchar(50)     default ''                 comment '用户邮箱',
  phonenumber       varchar(11)     default ''                 comment '手机号码',
  sex               char(1)         default '0'                comment '用户性别（0男 1女 2未知）',
  avatar            varchar(100)    default ''                 comment '头像地址',
  password          varchar(100)    default ''                 comment '密码',
  status            char(1)         default '0'                comment '账号状态（0正常 1停用）',
  del_flag          char(1)         default '0'                comment '删除标志（0代表存在 2代表删除）',
  login_ip          varchar(128)    default ''                 comment '最后登录IP',
  login_date        datetime                                   comment '最后登录时间',
  pwd_update_date   datetime                                   comment '密码最后更新时间',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  focus             varchar(100)    default ''                 comment '关注方向',
  tags              varchar(255)    default ''                 comment '标签',
  remark            varchar(500)    default null               comment '备注',
  primary key (user_id)
) engine=innodb auto_increment=100 comment = '用户信息表';

-- ----------------------------
-- 初始化-用户信息表数据
-- ----------------------------
insert into sys_user values(1,  103, 'admin', 'admin', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', sysdate(), sysdate(), 'admin', sysdate(), '', null, '紧急运维 · 执行效率', '高效执行,擅长运维,沟通顺畅', '管理员');
insert into sys_user values(2,  105, 'ry',    'ry', '00', 'ry@qq.com',  '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', sysdate(), sysdate(), 'admin', sysdate(), '', null, '常规维护 · 流程优化', '踏实肯干,技术扎实', '测试员');


-- ----------------------------
-- 3、岗位信息表
-- ----------------------------
drop table if exists sys_post;
create table sys_post
(
  post_id       bigint(20)      not null auto_increment    comment '岗位ID',
  post_code     varchar(64)     not null                   comment '岗位编码',
  post_name     varchar(50)     not null                   comment '岗位名称',
  post_sort     int(4)          not null                   comment '显示顺序',
  status        char(1)         not null                   comment '状态（0正常 1停用）',
  create_by     varchar(64)     default ''                 comment '创建者',
  create_time   datetime                                   comment '创建时间',
  update_by     varchar(64)     default ''			       comment '更新者',
  update_time   datetime                                   comment '更新时间',
  remark        varchar(500)    default null               comment '备注',
  primary key (post_id)
) engine=innodb comment = '岗位信息表';

-- ----------------------------
-- 初始化-岗位信息表数据
-- ----------------------------
insert into sys_post values(1, 'ceo',  '董事长',    1, '0', 'admin', sysdate(), '', null, '');
insert into sys_post values(2, 'se',   '项目经理',  2, '0', 'admin', sysdate(), '', null, '');
insert into sys_post values(3, 'hr',   '人力资源',  3, '0', 'admin', sysdate(), '', null, '');
insert into sys_post values(4, 'user', '普通员工',  4, '0', 'admin', sysdate(), '', null, '');


-- ----------------------------
-- 4、角色信息表
-- ----------------------------
drop table if exists sys_role;
create table sys_role (
  role_id              bigint(20)      not null auto_increment    comment '角色ID',
  role_name            varchar(30)     not null                   comment '角色名称',
  role_key             varchar(100)    not null                   comment '角色权限字符串',
  role_sort            int(4)          not null                   comment '显示顺序',
  data_scope           char(1)         default '1'                comment '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  menu_check_strictly  tinyint(1)      default 1                  comment '菜单树选择项是否关联显示',
  dept_check_strictly  tinyint(1)      default 1                  comment '部门树选择项是否关联显示',
  status               char(1)         not null                   comment '角色状态（0正常 1停用）',
  del_flag             char(1)         default '0'                comment '删除标志（0代表存在 2代表删除）',
  create_by            varchar(64)     default ''                 comment '创建者',
  create_time          datetime                                   comment '创建时间',
  update_by            varchar(64)     default ''                 comment '更新者',
  update_time          datetime                                   comment '更新时间',
  remark               varchar(500)    default null               comment '备注',
  primary key (role_id)
) engine=innodb auto_increment=100 comment = '角色信息表';

-- ----------------------------
-- 初始化-角色信息表数据
-- ----------------------------
insert into sys_role values('1', '超级管理员',  'admin',  1, 1, 1, 1, '0', '0', 'admin', sysdate(), '', null, '超级管理员');
insert into sys_role values('2', '普通角色',    'common', 2, 2, 1, 1, '0', '0', 'admin', sysdate(), '', null, '普通角色');


-- ----------------------------
-- 5、菜单权限表
-- ----------------------------
drop table if exists sys_menu;
create table sys_menu (
  menu_id           bigint(20)      not null auto_increment    comment '菜单ID',
  menu_name         varchar(50)     not null                   comment '菜单名称',
  parent_id         bigint(20)      default 0                  comment '父菜单ID',
  order_num         int(4)          default 0                  comment '显示顺序',
  path              varchar(200)    default ''                 comment '路由地址',
  component         varchar(255)    default null               comment '组件路径',
  query             varchar(255)    default null               comment '路由参数',
  route_name        varchar(50)     default ''                 comment '路由名称',
  is_frame          int(1)          default 1                  comment '是否为外链（0是 1否）',
  is_cache          int(1)          default 0                  comment '是否缓存（0缓存 1不缓存）',
  menu_type         char(1)         default ''                 comment '菜单类型（M目录 C菜单 F按钮）',
  visible           char(1)         default 0                  comment '菜单状态（0显示 1隐藏）',
  status            char(1)         default 0                  comment '菜单状态（0正常 1停用）',
  perms             varchar(100)    default null               comment '权限标识',
  icon              varchar(100)    default '#'                comment '菜单图标',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default ''                 comment '备注',
  primary key (menu_id)
) engine=innodb auto_increment=2000 comment = '菜单权限表';

-- ----------------------------
-- 初始化-菜单信息表数据
-- ----------------------------
-- 一级菜单
insert into sys_menu values('1', '系统管理', '0', '1', 'system',           null, '', '', 1, 0, 'M', '0', '0', '', 'system',   'admin', sysdate(), '', null, '系统管理目录');
insert into sys_menu values('2', '系统监控', '0', '2', 'monitor',          null, '', '', 1, 0, 'M', '0', '0', '', 'monitor',  'admin', sysdate(), '', null, '系统监控目录');
# insert into sys_menu values('3', '系统工具', '0', '3', 'tool',             null, '', '', 1, 0, 'M', '0', '0', '', 'tool',     'admin', sysdate(), '', null, '系统工具目录');
-- 二级菜单
insert into sys_menu values('100',  '用户管理', '1',   '1', 'user',       'system/user/index',        '', '', 1, 0, 'C', '0', '0', 'system:user:list',        'user',          'admin', sysdate(), '', null, '用户管理菜单');
insert into sys_menu values('101',  '角色管理', '1',   '2', 'role',       'system/role/index',        '', '', 1, 0, 'C', '0', '0', 'system:role:list',        'peoples',       'admin', sysdate(), '', null, '角色管理菜单');
insert into sys_menu values('102',  '菜单管理', '1',   '3', 'menu',       'system/menu/index',        '', '', 1, 0, 'C', '0', '0', 'system:menu:list',        'tree-table',    'admin', sysdate(), '', null, '菜单管理菜单');
insert into sys_menu values('103',  '部门管理', '1',   '4', 'dept',       'system/dept/index',        '', '', 1, 0, 'C', '0', '0', 'system:dept:list',        'tree',          'admin', sysdate(), '', null, '部门管理菜单');
insert into sys_menu values('104',  '岗位管理', '1',   '5', 'post',       'system/post/index',        '', '', 1, 0, 'C', '0', '0', 'system:post:list',        'post',          'admin', sysdate(), '', null, '岗位管理菜单');
insert into sys_menu values('105',  '字典管理', '1',   '6', 'dict',       'system/dict/index',        '', '', 1, 0, 'C', '0', '0', 'system:dict:list',        'dict',          'admin', sysdate(), '', null, '字典管理菜单');
insert into sys_menu values('106',  '参数设置', '1',   '7', 'config',     'system/config/index',      '', '', 1, 0, 'C', '0', '0', 'system:config:list',      'edit',          'admin', sysdate(), '', null, '参数设置菜单');
insert into sys_menu values('107',  '通知公告', '1',   '8', 'notice',     'system/notice/index',      '', '', 1, 0, 'C', '0', '0', 'system:notice:list',      'message',       'admin', sysdate(), '', null, '通知公告菜单');
insert into sys_menu values('108',  '日志管理', '1',   '9', 'log',        '',                         '', '', 1, 0, 'M', '0', '0', '',                        'log',           'admin', sysdate(), '', null, '日志管理菜单');
insert into sys_menu values('109',  '在线用户', '2',   '1', 'online',     'monitor/online/index',     '', '', 1, 0, 'C', '0', '0', 'monitor:online:list',     'online',        'admin', sysdate(), '', null, '在线用户菜单');
insert into sys_menu values('110',  '定时任务', '2',   '2', 'job',        'monitor/job/index',        '', '', 1, 0, 'C', '0', '0', 'monitor:job:list',        'job',           'admin', sysdate(), '', null, '定时任务菜单');
insert into sys_menu values('111',  '数据监控', '2',   '3', 'druid',      'monitor/druid/index',      '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list',      'druid',         'admin', sysdate(), '', null, '数据监控菜单');
insert into sys_menu values('112',  '服务监控', '2',   '4', 'server',     'monitor/server/index',     '', '', 1, 0, 'C', '0', '0', 'monitor:server:list',     'server',        'admin', sysdate(), '', null, '服务监控菜单');
insert into sys_menu values('113',  '缓存监控', '2',   '5', 'cache',      'monitor/cache/index',      '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',      'redis',         'admin', sysdate(), '', null, '缓存监控菜单');
insert into sys_menu values('114',  '缓存列表', '2',   '6', 'cacheList',  'monitor/cache/list',       '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list',      'redis-list',    'admin', sysdate(), '', null, '缓存列表菜单');
insert into sys_menu values('115',  '表单构建', '3',   '1', 'build',      'tool/build/index',         '', '', 1, 0, 'C', '0', '0', 'tool:build:list',         'build',         'admin', sysdate(), '', null, '表单构建菜单');
insert into sys_menu values('116',  '代码生成', '3',   '2', 'gen',        'tool/gen/index',           '', '', 1, 0, 'C', '0', '0', 'tool:gen:list',           'code',          'admin', sysdate(), '', null, '代码生成菜单');
insert into sys_menu values('117',  '系统接口', '3',   '3', 'swagger',    'tool/swagger/index',       '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list',       'swagger',       'admin', sysdate(), '', null, '系统接口菜单');
-- 三级菜单
insert into sys_menu values('500',  '操作日志', '108', '1', 'operlog',    'monitor/operlog/index',    '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list',    'form',          'admin', sysdate(), '', null, '操作日志菜单');
insert into sys_menu values('501',  '登录日志', '108', '2', 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor',    'admin', sysdate(), '', null, '登录日志菜单');
-- 用户管理按钮
insert into sys_menu values('1000', '用户查询', '100', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1001', '用户新增', '100', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1002', '用户修改', '100', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1003', '用户删除', '100', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1004', '用户导出', '100', '5',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1005', '用户导入', '100', '6',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1006', '重置密码', '100', '7',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd',       '#', 'admin', sysdate(), '', null, '');
-- 角色管理按钮
insert into sys_menu values('1007', '角色查询', '101', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1008', '角色新增', '101', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1009', '角色修改', '101', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1010', '角色删除', '101', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1011', '角色导出', '101', '5',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export',         '#', 'admin', sysdate(), '', null, '');
-- 菜单管理按钮
insert into sys_menu values('1012', '菜单查询', '102', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1013', '菜单新增', '102', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1014', '菜单修改', '102', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1015', '菜单删除', '102', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove',         '#', 'admin', sysdate(), '', null, '');
-- 部门管理按钮
insert into sys_menu values('1016', '部门查询', '103', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1017', '部门新增', '103', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1018', '部门修改', '103', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1019', '部门删除', '103', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove',         '#', 'admin', sysdate(), '', null, '');
-- 岗位管理按钮
insert into sys_menu values('1020', '岗位查询', '104', '1',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1021', '岗位新增', '104', '2',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1022', '岗位修改', '104', '3',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1023', '岗位删除', '104', '4',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1024', '岗位导出', '104', '5',  '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export',         '#', 'admin', sysdate(), '', null, '');
-- 字典管理按钮
insert into sys_menu values('1025', '字典查询', '105', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1026', '字典新增', '105', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1027', '字典修改', '105', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1028', '字典删除', '105', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1029', '字典导出', '105', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export',         '#', 'admin', sysdate(), '', null, '');
-- 参数设置按钮
insert into sys_menu values('1030', '参数查询', '106', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query',        '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1031', '参数新增', '106', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1032', '参数修改', '106', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1033', '参数删除', '106', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove',       '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1034', '参数导出', '106', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export',       '#', 'admin', sysdate(), '', null, '');
-- 通知公告按钮
insert into sys_menu values('1035', '公告查询', '107', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query',        '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1036', '公告新增', '107', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1037', '公告修改', '107', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1038', '公告删除', '107', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove',       '#', 'admin', sysdate(), '', null, '');
-- 操作日志按钮
insert into sys_menu values('1039', '操作查询', '500', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query',      '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1040', '操作删除', '500', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove',     '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1041', '日志导出', '500', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export',     '#', 'admin', sysdate(), '', null, '');
-- 登录日志按钮
insert into sys_menu values('1042', '登录查询', '501', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query',   '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1043', '登录删除', '501', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove',  '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1044', '日志导出', '501', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export',  '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1045', '账户解锁', '501', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock',  '#', 'admin', sysdate(), '', null, '');
-- 在线用户按钮
insert into sys_menu values('1046', '在线查询', '109', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query',       '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1047', '批量强退', '109', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1048', '单条强退', '109', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', sysdate(), '', null, '');
-- 定时任务按钮
insert into sys_menu values('1049', '任务查询', '110', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query',          '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1050', '任务新增', '110', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add',            '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1051', '任务修改', '110', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit',           '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1052', '任务删除', '110', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove',         '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1053', '状态修改', '110', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus',   '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('1054', '任务导出', '110', '6', '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export',         '#', 'admin', sysdate(), '', null, '');
-- 代码生成按钮
# insert into sys_menu values('1055', '生成查询', '116', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query',             '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1056', '生成修改', '116', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit',              '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1057', '生成删除', '116', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove',            '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1058', '导入代码', '116', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import',            '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1059', '预览代码', '116', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview',           '#', 'admin', sysdate(), '', null, '');
# insert into sys_menu values('1060', '生成代码', '116', '6', '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code',              '#', 'admin', sysdate(), '', null, '');


-- ----------------------------
-- 6、用户和角色关联表  用户N-1角色
-- ----------------------------
drop table if exists sys_user_role;
create table sys_user_role (
  user_id   bigint(20) not null comment '用户ID',
  role_id   bigint(20) not null comment '角色ID',
  primary key(user_id, role_id)
) engine=innodb comment = '用户和角色关联表';

-- ----------------------------
-- 初始化-用户和角色关联表数据
-- ----------------------------
insert into sys_user_role values ('1', '1');
insert into sys_user_role values ('2', '2');


-- ----------------------------
-- 7、角色和菜单关联表  角色1-N菜单
-- ----------------------------
drop table if exists sys_role_menu;
create table sys_role_menu (
  role_id   bigint(20) not null comment '角色ID',
  menu_id   bigint(20) not null comment '菜单ID',
  primary key(role_id, menu_id)
) engine=innodb comment = '角色和菜单关联表';

-- ----------------------------
-- 初始化-角色和菜单关联表数据
-- ----------------------------
insert into sys_role_menu values ('2', '1');
insert into sys_role_menu values ('2', '2');
insert into sys_role_menu values ('2', '3');
insert into sys_role_menu values ('2', '4');
insert into sys_role_menu values ('2', '100');
insert into sys_role_menu values ('2', '101');
insert into sys_role_menu values ('2', '102');
insert into sys_role_menu values ('2', '103');
insert into sys_role_menu values ('2', '104');
insert into sys_role_menu values ('2', '105');
insert into sys_role_menu values ('2', '106');
insert into sys_role_menu values ('2', '107');
insert into sys_role_menu values ('2', '108');
insert into sys_role_menu values ('2', '109');
insert into sys_role_menu values ('2', '110');
insert into sys_role_menu values ('2', '111');
insert into sys_role_menu values ('2', '112');
insert into sys_role_menu values ('2', '113');
insert into sys_role_menu values ('2', '114');
insert into sys_role_menu values ('2', '115');
insert into sys_role_menu values ('2', '116');
insert into sys_role_menu values ('2', '117');
insert into sys_role_menu values ('2', '500');
insert into sys_role_menu values ('2', '501');
insert into sys_role_menu values ('2', '1000');
insert into sys_role_menu values ('2', '1001');
insert into sys_role_menu values ('2', '1002');
insert into sys_role_menu values ('2', '1003');
insert into sys_role_menu values ('2', '1004');
insert into sys_role_menu values ('2', '1005');
insert into sys_role_menu values ('2', '1006');
insert into sys_role_menu values ('2', '1007');
insert into sys_role_menu values ('2', '1008');
insert into sys_role_menu values ('2', '1009');
insert into sys_role_menu values ('2', '1010');
insert into sys_role_menu values ('2', '1011');
insert into sys_role_menu values ('2', '1012');
insert into sys_role_menu values ('2', '1013');
insert into sys_role_menu values ('2', '1014');
insert into sys_role_menu values ('2', '1015');
insert into sys_role_menu values ('2', '1016');
insert into sys_role_menu values ('2', '1017');
insert into sys_role_menu values ('2', '1018');
insert into sys_role_menu values ('2', '1019');
insert into sys_role_menu values ('2', '1020');
insert into sys_role_menu values ('2', '1021');
insert into sys_role_menu values ('2', '1022');
insert into sys_role_menu values ('2', '1023');
insert into sys_role_menu values ('2', '1024');
insert into sys_role_menu values ('2', '1025');
insert into sys_role_menu values ('2', '1026');
insert into sys_role_menu values ('2', '1027');
insert into sys_role_menu values ('2', '1028');
insert into sys_role_menu values ('2', '1029');
insert into sys_role_menu values ('2', '1030');
insert into sys_role_menu values ('2', '1031');
insert into sys_role_menu values ('2', '1032');
insert into sys_role_menu values ('2', '1033');
insert into sys_role_menu values ('2', '1034');
insert into sys_role_menu values ('2', '1035');
insert into sys_role_menu values ('2', '1036');
insert into sys_role_menu values ('2', '1037');
insert into sys_role_menu values ('2', '1038');
insert into sys_role_menu values ('2', '1039');
insert into sys_role_menu values ('2', '1040');
insert into sys_role_menu values ('2', '1041');
insert into sys_role_menu values ('2', '1042');
insert into sys_role_menu values ('2', '1043');
insert into sys_role_menu values ('2', '1044');
insert into sys_role_menu values ('2', '1045');
insert into sys_role_menu values ('2', '1046');
insert into sys_role_menu values ('2', '1047');
insert into sys_role_menu values ('2', '1048');
insert into sys_role_menu values ('2', '1049');
insert into sys_role_menu values ('2', '1050');
insert into sys_role_menu values ('2', '1051');
insert into sys_role_menu values ('2', '1052');
insert into sys_role_menu values ('2', '1053');
insert into sys_role_menu values ('2', '1054');
insert into sys_role_menu values ('2', '1055');
insert into sys_role_menu values ('2', '1056');
insert into sys_role_menu values ('2', '1057');
insert into sys_role_menu values ('2', '1058');
insert into sys_role_menu values ('2', '1059');
insert into sys_role_menu values ('2', '1060');

-- ----------------------------
-- 8、角色和部门关联表  角色1-N部门
-- ----------------------------
drop table if exists sys_role_dept;
create table sys_role_dept (
  role_id   bigint(20) not null comment '角色ID',
  dept_id   bigint(20) not null comment '部门ID',
  primary key(role_id, dept_id)
) engine=innodb comment = '角色和部门关联表';

-- ----------------------------
-- 初始化-角色和部门关联表数据
-- ----------------------------
insert into sys_role_dept values ('2', '100');
insert into sys_role_dept values ('2', '101');
insert into sys_role_dept values ('2', '105');


-- ----------------------------
-- 9、用户与岗位关联表  用户1-N岗位
-- ----------------------------
drop table if exists sys_user_post;
create table sys_user_post
(
  user_id   bigint(20) not null comment '用户ID',
  post_id   bigint(20) not null comment '岗位ID',
  primary key (user_id, post_id)
) engine=innodb comment = '用户与岗位关联表';

-- ----------------------------
-- 初始化-用户与岗位关联表数据
-- ----------------------------
insert into sys_user_post values ('1', '1');
insert into sys_user_post values ('2', '2');


-- ----------------------------
-- 10、操作日志记录
-- ----------------------------
drop table if exists sys_oper_log;
create table sys_oper_log (
  oper_id           bigint(20)      not null auto_increment    comment '日志主键',
  title             varchar(50)     default ''                 comment '模块标题',
  business_type     int(2)          default 0                  comment '业务类型（0其它 1新增 2修改 3删除）',
  method            varchar(200)    default ''                 comment '方法名称',
  request_method    varchar(10)     default ''                 comment '请求方式',
  operator_type     int(1)          default 0                  comment '操作类别（0其它 1后台用户 2手机端用户）',
  oper_name         varchar(50)     default ''                 comment '操作人员',
  dept_name         varchar(50)     default ''                 comment '部门名称',
  oper_url          varchar(255)    default ''                 comment '请求URL',
  oper_ip           varchar(128)    default ''                 comment '主机地址',
  oper_location     varchar(255)    default ''                 comment '操作地点',
  oper_param        varchar(2000)   default ''                 comment '请求参数',
  json_result       varchar(2000)   default ''                 comment '返回参数',
  status            int(1)          default 0                  comment '操作状态（0正常 1异常）',
  error_msg         varchar(2000)   default ''                 comment '错误消息',
  oper_time         datetime                                   comment '操作时间',
  cost_time         bigint(20)      default 0                  comment '消耗时间',
  primary key (oper_id),
  key idx_sys_oper_log_bt (business_type),
  key idx_sys_oper_log_s  (status),
  key idx_sys_oper_log_ot (oper_time)
) engine=innodb auto_increment=100 comment = '操作日志记录';


-- ----------------------------
-- 11、字典类型表
-- ----------------------------
drop table if exists sys_dict_type;
create table sys_dict_type
(
  dict_id          bigint(20)      not null auto_increment    comment '字典主键',
  dict_name        varchar(100)    default ''                 comment '字典名称',
  dict_type        varchar(100)    default ''                 comment '字典类型',
  status           char(1)         default '0'                comment '状态（0正常 1停用）',
  create_by        varchar(64)     default ''                 comment '创建者',
  create_time      datetime                                   comment '创建时间',
  update_by        varchar(64)     default ''                 comment '更新者',
  update_time      datetime                                   comment '更新时间',
  remark           varchar(500)    default null               comment '备注',
  primary key (dict_id),
  unique (dict_type)
) engine=innodb auto_increment=100 comment = '字典类型表';

insert into sys_dict_type values(1,  '用户性别', 'sys_user_sex',        '0', 'admin', sysdate(), '', null, '用户性别列表');
insert into sys_dict_type values(2,  '菜单状态', 'sys_show_hide',       '0', 'admin', sysdate(), '', null, '菜单状态列表');
insert into sys_dict_type values(3,  '系统开关', 'sys_normal_disable',  '0', 'admin', sysdate(), '', null, '系统开关列表');
insert into sys_dict_type values(4,  '任务状态', 'sys_job_status',      '0', 'admin', sysdate(), '', null, '任务状态列表');
insert into sys_dict_type values(5,  '任务分组', 'sys_job_group',       '0', 'admin', sysdate(), '', null, '任务分组列表');
insert into sys_dict_type values(6,  '系统是否', 'sys_yes_no',          '0', 'admin', sysdate(), '', null, '系统是否列表');
insert into sys_dict_type values(7,  '通知类型', 'sys_notice_type',     '0', 'admin', sysdate(), '', null, '通知类型列表');
insert into sys_dict_type values(8,  '通知状态', 'sys_notice_status',   '0', 'admin', sysdate(), '', null, '通知状态列表');
insert into sys_dict_type values(11, '公告范围', 'sys_notice_scope',    '0', 'admin', sysdate(), '', null, '公告范围列表');
insert into sys_dict_type values(9,  '操作类型', 'sys_oper_type',       '0', 'admin', sysdate(), '', null, '操作类型列表');
insert into sys_dict_type values(10, '系统状态', 'sys_common_status',   '0', 'admin', sysdate(), '', null, '登录状态列表');


-- ----------------------------
-- 12、字典数据表
-- ----------------------------
drop table if exists sys_dict_data;
create table sys_dict_data
(
  dict_code        bigint(20)      not null auto_increment    comment '字典编码',
  dict_sort        int(4)          default 0                  comment '字典排序',
  dict_label       varchar(100)    default ''                 comment '字典标签',
  dict_value       varchar(100)    default ''                 comment '字典键值',
  dict_type        varchar(100)    default ''                 comment '字典类型',
  css_class        varchar(100)    default null               comment '样式属性（其他样式扩展）',
  list_class       varchar(100)    default null               comment '表格回显样式',
  is_default       char(1)         default 'N'                comment '是否默认（Y是 N否）',
  status           char(1)         default '0'                comment '状态（0正常 1停用）',
  create_by        varchar(64)     default ''                 comment '创建者',
  create_time      datetime                                   comment '创建时间',
  update_by        varchar(64)     default ''                 comment '更新者',
  update_time      datetime                                   comment '更新时间',
  remark           varchar(500)    default null               comment '备注',
  primary key (dict_code)
) engine=innodb auto_increment=100 comment = '字典数据表';

insert into sys_dict_data values(1,  1,  '男',       '0',       'sys_user_sex',        '',   '',        'Y', '0', 'admin', sysdate(), '', null, '性别男');
insert into sys_dict_data values(2,  2,  '女',       '1',       'sys_user_sex',        '',   '',        'N', '0', 'admin', sysdate(), '', null, '性别女');
insert into sys_dict_data values(3,  3,  '未知',     '2',       'sys_user_sex',        '',   '',        'N', '0', 'admin', sysdate(), '', null, '性别未知');
insert into sys_dict_data values(4,  1,  '显示',     '0',       'sys_show_hide',       '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '显示菜单');
insert into sys_dict_data values(5,  2,  '隐藏',     '1',       'sys_show_hide',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '隐藏菜单');
insert into sys_dict_data values(6,  1,  '正常',     '0',       'sys_normal_disable',  '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(7,  2,  '停用',     '1',       'sys_normal_disable',  '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '停用状态');
insert into sys_dict_data values(8,  1,  '正常',     '0',       'sys_job_status',      '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(9,  2,  '暂停',     '1',       'sys_job_status',      '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '停用状态');
insert into sys_dict_data values(10, 1,  '默认',     'DEFAULT', 'sys_job_group',       '',   '',        'Y', '0', 'admin', sysdate(), '', null, '默认分组');
insert into sys_dict_data values(11, 2,  '系统',     'SYSTEM',  'sys_job_group',       '',   '',        'N', '0', 'admin', sysdate(), '', null, '系统分组');
insert into sys_dict_data values(12, 1,  '是',       'Y',       'sys_yes_no',          '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '系统默认是');
insert into sys_dict_data values(13, 2,  '否',       'N',       'sys_yes_no',          '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '系统默认否');
insert into sys_dict_data values(14, 1,  '通知',     '1',       'sys_notice_type',     '',   'warning', 'Y', '0', 'admin', sysdate(), '', null, '通知');
insert into sys_dict_data values(15, 2,  '公告',     '2',       'sys_notice_type',     '',   'success', 'N', '0', 'admin', sysdate(), '', null, '公告');
insert into sys_dict_data values(16, 1,  '正常',     '0',       'sys_notice_status',   '',   'primary', 'Y', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(17, 2,  '关闭',     '1',       'sys_notice_status',   '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '关闭状态');
insert into sys_dict_data values(30, 1,  '全员',     '0',       'sys_notice_scope',    '',   'success', 'Y', '0', 'admin', sysdate(), '', null, '全员公告');
insert into sys_dict_data values(31, 2,  '部门',     '1',       'sys_notice_scope',    '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '部门公告');
insert into sys_dict_data values(18, 99, '其他',     '0',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', sysdate(), '', null, '其他操作');
insert into sys_dict_data values(19, 1,  '新增',     '1',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', sysdate(), '', null, '新增操作');
insert into sys_dict_data values(20, 2,  '修改',     '2',       'sys_oper_type',       '',   'info',    'N', '0', 'admin', sysdate(), '', null, '修改操作');
insert into sys_dict_data values(21, 3,  '删除',     '3',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '删除操作');
insert into sys_dict_data values(22, 4,  '授权',     '4',       'sys_oper_type',       '',   'primary', 'N', '0', 'admin', sysdate(), '', null, '授权操作');
insert into sys_dict_data values(23, 5,  '导出',     '5',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '导出操作');
insert into sys_dict_data values(24, 6,  '导入',     '6',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '导入操作');
insert into sys_dict_data values(25, 7,  '强退',     '7',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '强退操作');
insert into sys_dict_data values(26, 8,  '生成代码', '8',       'sys_oper_type',       '',   'warning', 'N', '0', 'admin', sysdate(), '', null, '生成操作');
insert into sys_dict_data values(27, 9,  '清空数据', '9',       'sys_oper_type',       '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '清空操作');
insert into sys_dict_data values(28, 1,  '成功',     '0',       'sys_common_status',   '',   'primary', 'N', '0', 'admin', sysdate(), '', null, '正常状态');
insert into sys_dict_data values(29, 2,  '失败',     '1',       'sys_common_status',   '',   'danger',  'N', '0', 'admin', sysdate(), '', null, '停用状态');


-- ----------------------------
-- 13、参数配置表
-- ----------------------------
drop table if exists sys_config;
create table sys_config (
  config_id         int(5)          not null auto_increment    comment '参数主键',
  config_name       varchar(100)    default ''                 comment '参数名称',
  config_key        varchar(100)    default ''                 comment '参数键名',
  config_value      varchar(500)    default ''                 comment '参数键值',
  config_type       char(1)         default 'N'                comment '系统内置（Y是 N否）',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default null               comment '备注',
  primary key (config_id)
) engine=innodb auto_increment=100 comment = '参数配置表';

insert into sys_config values(1, '主框架页-默认皮肤样式名称',     'sys.index.skinName',               'skin-blue',     'Y', 'admin', sysdate(), '', null, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow' );
insert into sys_config values(2, '用户管理-账号初始密码',         'sys.user.initPassword',            '123456',        'Y', 'admin', sysdate(), '', null, '初始化密码 123456' );
insert into sys_config values(3, '主框架页-侧边栏主题',           'sys.index.sideTheme',              'theme-dark',    'Y', 'admin', sysdate(), '', null, '深色主题theme-dark，浅色主题theme-light' );
insert into sys_config values(4, '账号自助-验证码开关',           'sys.account.captchaEnabled',       'true',          'Y', 'admin', sysdate(), '', null, '是否开启验证码功能（true开启，false关闭）');
insert into sys_config values(5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser',         'true',         'Y', 'admin', sysdate(), '', null, '是否开启注册用户功能（true开启，false关闭）');
insert into sys_config values(6, '用户登录-黑名单列表',           'sys.login.blackIPList',            '',              'Y', 'admin', sysdate(), '', null, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
insert into sys_config values(7, '用户管理-初始密码修改策略',     'sys.account.initPasswordModify',   '1',             'Y', 'admin', sysdate(), '', null, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
insert into sys_config values(8, '用户管理-账号密码更新周期',     'sys.account.passwordValidateDays', '0',             'Y', 'admin', sysdate(), '', null, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');


-- ----------------------------
-- 14、系统访问记录
-- ----------------------------
drop table if exists sys_logininfor;
create table sys_logininfor (
  info_id        bigint(20)     not null auto_increment   comment '访问ID',
  user_name      varchar(50)    default ''                comment '用户账号',
  ipaddr         varchar(128)   default ''                comment '登录IP地址',
  login_location varchar(255)   default ''                comment '登录地点',
  browser        varchar(50)    default ''                comment '浏览器类型',
  os             varchar(50)    default ''                comment '操作系统',
  status         char(1)        default '0'               comment '登录状态（0成功 1失败）',
  msg            varchar(255)   default ''                comment '提示消息',
  login_time     datetime                                 comment '访问时间',
  primary key (info_id),
  key idx_sys_logininfor_s  (status),
  key idx_sys_logininfor_lt (login_time)
) engine=innodb auto_increment=100 comment = '系统访问记录';


-- ----------------------------
-- 15、定时任务调度表
-- ----------------------------
drop table if exists sys_job;
create table sys_job (
  job_id              bigint(20)    not null auto_increment    comment '任务ID',
  job_name            varchar(64)   default ''                 comment '任务名称',
  job_group           varchar(64)   default 'DEFAULT'          comment '任务组名',
  invoke_target       varchar(500)  not null                   comment '调用目标字符串',
  cron_expression     varchar(255)  default ''                 comment 'cron执行表达式',
  misfire_policy      varchar(20)   default '3'                comment '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  concurrent          char(1)       default '1'                comment '是否并发执行（0允许 1禁止）',
  status              char(1)       default '0'                comment '状态（0正常 1暂停）',
  create_by           varchar(64)   default ''                 comment '创建者',
  create_time         datetime                                 comment '创建时间',
  update_by           varchar(64)   default ''                 comment '更新者',
  update_time         datetime                                 comment '更新时间',
  remark              varchar(500)  default ''                 comment '备注信息',
  primary key (job_id, job_name, job_group)
) engine=innodb auto_increment=100 comment = '定时任务调度表';

insert into sys_job values(1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams',        '0/10 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', null, '');
insert into sys_job values(2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')',  '0/15 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', null, '');
insert into sys_job values(3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)',  '0/20 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', null, '');


-- ----------------------------
-- 16、定时任务调度日志表
-- ----------------------------
drop table if exists sys_job_log;
create table sys_job_log (
  job_log_id          bigint(20)     not null auto_increment    comment '任务日志ID',
  job_name            varchar(64)    not null                   comment '任务名称',
  job_group           varchar(64)    not null                   comment '任务组名',
  invoke_target       varchar(500)   not null                   comment '调用目标字符串',
  job_message         varchar(500)                              comment '日志信息',
  status              char(1)        default '0'                comment '执行状态（0正常 1失败）',
  exception_info      varchar(2000)  default ''                 comment '异常信息',
  create_time         datetime                                  comment '创建时间',
  primary key (job_log_id)
) engine=innodb comment = '定时任务调度日志表';


-- ----------------------------
-- 17、通知公告表
-- ----------------------------
drop table if exists sys_notice;
create table sys_notice (
  notice_id         int(4)          not null auto_increment    comment '公告ID',
  notice_title      varchar(50)     not null                   comment '公告标题',
  notice_type       char(1)         not null                   comment '公告类型（1通知 2公告）',
  notice_content    longblob        default null               comment '公告内容',
  status            char(1)         default '0'                comment '公告状态（0正常 1关闭）',
  notice_scope      char(1)         default '0'                comment '公告范围（0全员 1部门）',
  dept_id           bigint(20)      default null               comment '部门ID',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time       datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(255)    default null               comment '备注',
  primary key (notice_id)
) engine=innodb auto_increment=10 comment = '通知公告表';

-- ----------------------------
-- 初始化-公告信息表数据
-- ----------------------------
insert into sys_notice values('1', '温馨提醒：新版本发布啦', '2', '新版本内容', '0', '0', null, 'admin', sysdate(), '', null, '管理员');
insert into sys_notice values('2', '维护通知：系统凌晨维护', '1', '维护内容',   '0', '0', null, 'admin', sysdate(), '', null, '管理员');


-- ----------------------------
-- 18、代码生成业务表
-- ----------------------------
drop table if exists gen_table;
create table gen_table (
  table_id          bigint(20)      not null auto_increment    comment '编号',
  table_name        varchar(200)    default ''                 comment '表名称',
  table_comment     varchar(500)    default ''                 comment '表描述',
  sub_table_name    varchar(64)     default null               comment '关联子表的表名',
  sub_table_fk_name varchar(64)     default null               comment '子表关联的外键名',
  class_name        varchar(100)    default ''                 comment '实体类名称',
  tpl_category      varchar(200)    default 'crud'             comment '使用的模板（crud单表操作 tree树表操作）',
  tpl_web_type      varchar(30)     default ''                 comment '前端模板类型（element-ui模版 element-plus模版）',
  package_name      varchar(100)                               comment '生成包路径',
  module_name       varchar(30)                                comment '生成模块名',
  business_name     varchar(30)                                comment '生成业务名',
  function_name     varchar(50)                                comment '生成功能名',
  function_author   varchar(50)                                comment '生成功能作者',
  gen_type          char(1)         default '0'                comment '生成代码方式（0zip压缩包 1自定义路径）',
  gen_path          varchar(200)    default '/'                comment '生成路径（不填默认项目路径）',
  options           varchar(1000)                              comment '其它生成选项',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time 	    datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  remark            varchar(500)    default null               comment '备注',
  primary key (table_id)
) engine=innodb auto_increment=1 comment = '代码生成业务表';


-- ----------------------------
-- 19、代码生成业务表字段
-- ----------------------------
drop table if exists gen_table_column;
create table gen_table_column (
  column_id         bigint(20)      not null auto_increment    comment '编号',
  table_id          bigint(20)                                 comment '归属表编号',
  column_name       varchar(200)                               comment '列名称',
  column_comment    varchar(500)                               comment '列描述',
  column_type       varchar(100)                               comment '列类型',
  java_type         varchar(500)                               comment 'JAVA类型',
  java_field        varchar(200)                               comment 'JAVA字段名',
  is_pk             char(1)                                    comment '是否主键（1是）',
  is_increment      char(1)                                    comment '是否自增（1是）',
  is_required       char(1)                                    comment '是否必填（1是）',
  is_insert         char(1)                                    comment '是否为插入字段（1是）',
  is_edit           char(1)                                    comment '是否编辑字段（1是）',
  is_list           char(1)                                    comment '是否列表字段（1是）',
  is_query          char(1)                                    comment '是否查询字段（1是）',
  query_type        varchar(200)    default 'EQ'               comment '查询方式（等于、不等于、大于、小于、范围）',
  html_type         varchar(200)                               comment '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  dict_type         varchar(200)    default ''                 comment '字典类型',
  sort              int                                        comment '排序',
  create_by         varchar(64)     default ''                 comment '创建者',
  create_time 	    datetime                                   comment '创建时间',
  update_by         varchar(64)     default ''                 comment '更新者',
  update_time       datetime                                   comment '更新时间',
  primary key (column_id)
) engine=innodb auto_increment=1 comment = '代码生成业务表字段';

-- ------------------------------------------------------
-- Task management tables
-- ------------------------------------------------------

drop table if exists biz_task_review;
drop table if exists biz_task_progress;
drop table if exists biz_task;

create table biz_task (
                          task_id         bigint(20)    not null auto_increment comment '任务ID',
                          task_name       varchar(100)  not null               comment '任务名称',
                          task_content    text                                  comment '任务描述',
                          task_type       varchar(20)   default ''              comment '任务类型',
                          priority        varchar(20)   default ''              comment '优先级',
                          status          char(1)       default '0'             comment '状态（0待开始 1进行中 2待审核 3已完成 4驳回 5已取消）',
                          progress        int(3)        default 0               comment '进度(0-100)',
                          executor_id     bigint(20)    default null            comment '执行人ID',
                          executor_name   varchar(64)   default ''              comment '执行人名称',
                          dept_id         bigint(20)    default null            comment '执行人部门ID',
                          due_time        datetime      default null            comment '截止时间',
                          submit_time     datetime      default null            comment '提交审核时间',
                          finish_time     datetime      default null            comment '完成时间',
                          score           int(3)        default null            comment '评分',
                          review_comment  varchar(500)  default null            comment '审核评语',
                          review_by       varchar(64)   default ''              comment '审核人',
                          del_flag        char(1)       default '0'             comment '删除标志(0存在 2删除)',
                          create_by       varchar(64)   default ''              comment '创建者',
                          create_time     datetime                               comment '创建时间',
                          update_by       varchar(64)   default ''              comment '更新者',
                          update_time     datetime                               comment '更新时间',
                          remark          varchar(500)  default null            comment '备注',
                          primary key (task_id),
                          key idx_executor_id (executor_id),
                          key idx_status (status),
                          key idx_due_time (due_time)
) engine=innodb auto_increment=100 comment = '任务表';

create table biz_task_progress (
                                   progress_id     bigint(20)    not null auto_increment comment '进度ID',
                                   task_id         bigint(20)    not null               comment '任务ID',
                                   progress        int(3)        default 0              comment '进度',
                                   status          char(1)       default '0'            comment '状态',
                                   content         varchar(500)  default ''             comment '进度说明',
                                   create_by       varchar(64)   default ''             comment '更新人',
                                   create_time     datetime                              comment '更新时间',
                                   primary key (progress_id),
                                   key idx_task_id (task_id)
) engine=innodb comment = '任务进度记录表';

create table biz_task_review (
                                 review_id       bigint(20)    not null auto_increment comment '审核ID',
                                 task_id         bigint(20)    not null               comment '任务ID',
                                 score           int(3)        default null            comment '评分',
                                 result          char(1)       default '1'             comment '审核结果(1通过 2驳回)',
                                 comment         varchar(500)  default ''              comment '审核评语',
                                 review_by       varchar(64)   default ''              comment '审核人',
                                 review_time     datetime                               comment '审核时间',
                                 primary key (review_id),
                                 key idx_task_id (task_id)
) engine=innodb comment = '任务审核记录表';

-- ------------------------------------------------------
-- Dict types
-- ------------------------------------------------------
insert into sys_dict_type values(20, '任务类型', 'biz_task_type', '0', 'admin', sysdate(), '', null, '任务类型列表');
insert into sys_dict_type values(21, '任务优先级', 'biz_task_priority', '0', 'admin', sysdate(), '', null, '任务优先级列表');
insert into sys_dict_type values(22, '任务状态', 'biz_task_status', '0', 'admin', sysdate(), '', null, '任务状态列表');
insert into sys_dict_type values(23, '审核结果', 'biz_review_result', '0', 'admin', sysdate(), '', null, '审核结果列表');

insert into sys_dict_data values(200, 1, '研发类', '1', 'biz_task_type', '', 'primary', 'Y', '0', 'admin', sysdate(), '', null, '研发类');
insert into sys_dict_data values(201, 2, '行政事务类', '2', 'biz_task_type', '', 'success', 'N', '0', 'admin', sysdate(), '', null, '行政事务类');
insert into sys_dict_data values(202, 3, '紧急运维类', '3', 'biz_task_type', '', 'danger', 'N', '0', 'admin', sysdate(), '', null, '紧急运维类');

insert into sys_dict_data values(210, 1, '低', '1', 'biz_task_priority', '', 'info', 'Y', '0', 'admin', sysdate(), '', null, '低优先级');
insert into sys_dict_data values(211, 2, '中', '2', 'biz_task_priority', '', 'warning', 'N', '0', 'admin', sysdate(), '', null, '中优先级');
insert into sys_dict_data values(212, 3, '高', '3', 'biz_task_priority', '', 'danger', 'N', '0', 'admin', sysdate(), '', null, '高优先级');

insert into sys_dict_data values(220, 1, '待开始', '0', 'biz_task_status', '', 'info', 'Y', '0', 'admin', sysdate(), '', null, '待开始');
insert into sys_dict_data values(221, 2, '进行中', '1', 'biz_task_status', '', 'primary', 'N', '0', 'admin', sysdate(), '', null, '进行中');
insert into sys_dict_data values(222, 3, '待审核', '2', 'biz_task_status', '', 'warning', 'N', '0', 'admin', sysdate(), '', null, '待审核');
insert into sys_dict_data values(223, 4, '已完成', '3', 'biz_task_status', '', 'success', 'N', '0', 'admin', sysdate(), '', null, '已完成');
insert into sys_dict_data values(224, 5, '驳回', '4', 'biz_task_status', '', 'danger', 'N', '0', 'admin', sysdate(), '', null, '驳回');
insert into sys_dict_data values(225, 6, '已取消', '5', 'biz_task_status', '', 'info', 'N', '0', 'admin', sysdate(), '', null, '已取消');

insert into sys_dict_data values(230, 1, '通过', '1', 'biz_review_result', '', 'success', 'Y', '0', 'admin', sysdate(), '', null, '审核通过');
insert into sys_dict_data values(231, 2, '驳回', '2', 'biz_review_result', '', 'danger', 'N', '0', 'admin', sysdate(), '', null, '审核驳回');

-- ------------------------------------------------------
-- Menus and permissions
-- ------------------------------------------------------
-- Top level
insert into sys_menu values('2000', '任务管理', '0', '4', 'task', null, '', '', 1, 0, 'M', '0', '0', '', 'clipboard', 'admin', sysdate(), '', null, '任务管理目录');

-- Second level
insert into sys_menu values('2001', '任务管理', '2000', '1', 'list', 'task/task/index', '', 'TaskList', 1, 0, 'C', '0', '0', 'task:task:list', 'edit', 'admin', sysdate(), '', null, '任务管理菜单');
insert into sys_menu values('2007', '任务发布', '2000', '2', 'publish', 'task/task/index', '', 'TaskPublish', 1, 0, 'C', '0', '0', 'task:task:list', 'message', 'admin', sysdate(), '', null, '任务发布菜单');
insert into sys_menu values('2008', '任务审核', '2000', '3', 'review', 'task/task/index', '{"status":"2"}', 'TaskReview', 1, 0, 'C', '0', '0', 'task:task:list', 'validCode', 'admin', sysdate(), '', null, '任务审核菜单');
insert into sys_menu values('2002', '执行人能力画像', '2000', '4', 'stats', 'task/stats/index', '', '', 1, 0, 'C', '0', '0', 'task:stats:list', 'chart', 'admin', sysdate(), '', null, '能力画像菜单');
insert into sys_menu values('2003', '任务看板', '2000', '5', 'board', 'task/board/index', '', '', 1, 0, 'C', '0', '0', 'task:board:view', 'dashboard', 'admin', sysdate(), '', null, '任务看板菜单');
insert into sys_menu values('2004', '未完成任务', '2000', '6', 'undone', 'task/undone/index', '', 'TaskUndone', 1, 0, 'C', '0', '0', 'task:task:undone', 'date', 'admin', sysdate(), '', null, '未完成任务菜单');
insert into sys_menu values('2005', '即将到期', '2000', '7', 'soon', 'task/task/index', '{"timeStatus":"soon"}', 'TaskDueSoon', 1, 0, 'C', '0', '0', 'task:task:list', 'time', 'admin', sysdate(), '', null, '即将到期任务菜单');
insert into sys_menu values('2006', '逾期任务', '2000', '8', 'overdue', 'task/task/index', '{"timeStatus":"overdue"}', 'TaskOverdue', 1, 0, 'C', '0', '0', 'task:task:list', 'date-range', 'admin', sysdate(), '', null, '逾期任务菜单');

-- Buttons for task list
insert into sys_menu values('2100', '任务查询', '2001', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2101', '任务新增', '2001', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:add', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2102', '任务修改', '2001', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:edit', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2103', '任务删除', '2001', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:remove', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2104', '任务导出', '2001', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:export', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2105', '进度更新', '2001', '6', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:progress', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2106', '提交审核', '2001', '7', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:submit', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2107', '任务审核', '2001', '8', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:task:review', '#', 'admin', sysdate(), '', null, '');

-- Buttons for stats
insert into sys_menu values('2110', '能力画像查询', '2002', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:stats:query', '#', 'admin', sysdate(), '', null, '');

-- Buttons for board
insert into sys_menu values('2120', '看板查看', '2003', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'task:board:view', '#', 'admin', sysdate(), '', null, '');

-- ------------------------------------------------------
-- Roles (manager / employee) and permissions
-- ------------------------------------------------------
insert into sys_role values('3', '部门主管', 'manager', 3, 3, 1, 1, '0', '0', 'admin', sysdate(), '', null, '部门主管');
insert into sys_role values('4', '普通员工', 'employee', 4, 5, 1, 1, '0', '0', 'admin', sysdate(), '', null, '普通员工');

-- 角色菜单权限（部门主管）
insert into sys_role_menu values('3', '2000');
insert into sys_role_menu values('3', '2001');
insert into sys_role_menu values('3', '2007');
insert into sys_role_menu values('3', '2008');
insert into sys_role_menu values('3', '2002');
insert into sys_role_menu values('3', '2003');
insert into sys_role_menu values('3', '2004');
insert into sys_role_menu values('3', '2005');
insert into sys_role_menu values('3', '2006');
insert into sys_role_menu values('3', '2100');
insert into sys_role_menu values('3', '2101');
insert into sys_role_menu values('3', '2102');
insert into sys_role_menu values('3', '2103');
insert into sys_role_menu values('3', '2104');
insert into sys_role_menu values('3', '2105');
insert into sys_role_menu values('3', '2106');
insert into sys_role_menu values('3', '2107');
insert into sys_role_menu values('3', '2110');
insert into sys_role_menu values('3', '2120');

-- 角色菜单权限（普通员工）
insert into sys_role_menu values('4', '2000');
insert into sys_role_menu values('4', '2001');
insert into sys_role_menu values('4', '2004');
insert into sys_role_menu values('4', '2005');
insert into sys_role_menu values('4', '2006');
insert into sys_role_menu values('4', '2100');
insert into sys_role_menu values('4', '2105');
insert into sys_role_menu values('4', '2106');


-- 1. 字典类型
insert into sys_dict_type (dict_name, dict_type, status, create_by, create_time, remark)
values ('关注方向', 'sys_user_focus', '0', 'admin', sysdate(), '用户个人中心关注方向');

-- 2. 字典数据
insert into sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark)
values (1, '紧急运维', 'emergency', 'sys_user_focus', '', 'primary', 'N', '0', 'admin', sysdate(), '紧急运维');
insert into sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark)
values (2, '执行效率', 'efficiency', 'sys_user_focus', '', 'success', 'N', '0', 'admin', sysdate(), '执行效率');
insert into sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark)
values (3, '团队协作', 'collaboration', 'sys_user_focus', '', 'info', 'N', '0', 'admin', sysdate(), '团队协作');
insert into sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time, remark)
values (4, '技术研发', 'research', 'sys_user_focus', '', 'warning', 'N', '0', 'admin', sysdate(), '技术研发');

-- 插入测试任务数据
-- 注意：executor_id 使用 1 (通常是 admin 用户的 ID)，如果你的管理员 ID 不同，请相应修改。

-- 1. 待办任务 (状态: 0 待开始)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('研发环境安全加固', '检查并更新服务器所有依赖项，配置防火墙规则', '1', '3', '0', 0, 1, '若依', 100, date_add(now(), interval 2 day), 'admin', now());

insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('行政月度报表汇总', '整理并核对本月所有部门的考勤与办公用品领用记录', '2', '2', '0', 0, 1, '若依', 100, date_add(now(), interval 5 day), 'admin', now());

-- 2. 进行中任务 (状态: 1 进行中)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('门禁摄像头巡检', '检查A区至C区所有监控摄像头的运行状态与录像完整性', '3', '3', '1', 80, 1, '若依', 100, date_add(now(), interval 1 day), 'admin', now());

insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('新员工工具柜配置', '为即将入职的技术部员工准备标准工具箱与储物柜分配', '2', '2', '1', 60, 1, '若依', 100, date_add(now(), interval 3 day), 'admin', now());

-- 3. 即将到期/已逾期任务
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('犬舍空调检修与记录归档', '定期维护犬舍空调系统，并记录能耗与维修情况', '3', '3', '1', 35, 1, '若依', 100, date_add(now(), interval -1 day), 'admin', now());

-- 4. 待审核任务 (状态: 2 待审核)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, submit_time, create_by, create_time)
values ('标准化流程更新', '已完成犬区巡检标准化流程的修订，请求审核发布', '1', '2', '2', 100, 1, '若依', 100, date_add(now(), interval -2 day), now(), 'admin', now());

-- 5. 历史已完成任务 (状态: 3 已完成)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, finish_time, score, remark, create_by, create_time)
values ('猫舍照明更换', '更换猫舍二楼所有故障的LED灯管', '3', '1', '3', 100, 1, '若依', 100, date_add(now(), interval -10 day), date_add(now(), interval -10 day), 95, '响应及时，细节完善', 'admin', date_add(now(), interval -15 day));

insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, finish_time, score, remark, create_by, create_time)
values ('员工储物柜调整', '重新分配研发部办公室的储物空间', '2', '2', '3', 100, 1, '若依', 100, date_add(now(), interval -20 day), date_add(now(), interval -21 day), 90, '执行规范，节奏稳定', 'admin', date_add(now(), interval -25 day));

-- 全量测试数据生成脚本
-- 涵盖各部门员工及多样化的任务数据

-- 1. 清理旧测试数据 (可选，根据需要决定是否注释掉)
-- delete from biz_task where create_by = 'test_gen';
-- delete from sys_user where create_by = 'test_gen';

-- 2. 为各部门生成测试员工
-- 密码统一为 admin123 (加密后: $2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2)

-- 研发部门 (103)
insert into sys_user (user_id, dept_id, user_name, nick_name, email, phonenumber, sex, password, status, focus, create_by, create_time)
values (201, 103, 'dev_li', '李研发', 'li@bishe.com', '13800000001', '0', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', 'research,efficiency', 'test_gen', now());
insert into sys_user (user_id, dept_id, user_name, nick_name, email, phonenumber, sex, password, status, focus, create_by, create_time)
values (202, 103, 'dev_wang', '王架构', 'wang@bishe.com', '13800000002', '0', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', 'research', 'test_gen', now());

-- 市场部门 (104)
insert into sys_user (user_id, dept_id, user_name, nick_name, email, phonenumber, sex, password, status, focus, create_by, create_time)
values (203, 104, 'mkt_zhang', '张市场', 'zhang@bishe.com', '13800000003', '1', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', 'collaboration', 'test_gen', now());

-- 测试部门 (105)
insert into sys_user (user_id, dept_id, user_name, nick_name, email, phonenumber, sex, password, status, focus, create_by, create_time)
values (204, 105, 'test_zhao', '赵测试', 'zhao@bishe.com', '13800000004', '1', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', 'efficiency', 'test_gen', now());

-- 财务部门 (106)
insert into sys_user (user_id, dept_id, user_name, nick_name, email, phonenumber, sex, password, status, focus, create_by, create_time)
values (205, 106, 'fin_sun', '孙财务', 'sun@bishe.com', '13800000005', '0', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', 'efficiency', 'test_gen', now());

-- 运维部门 (107)
insert into sys_user (user_id, dept_id, user_name, nick_name, email, phonenumber, sex, password, status, focus, create_by, create_time)
values (206, 107, 'ops_zhou', '周运维', 'zhou@bishe.com', '13800000006', '0', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', 'emergency,efficiency', 'test_gen', now());

-- 3. 为这些员工分配测试任务

-- 研发部任务 (多样化状态)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('核心算法优化', '优化推荐算法的响应速度', '1', '3', '1', 45, 201, '李研发', 103, date_add(now(), interval 1 day), 'test_gen', now());
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, finish_time, score, create_by, create_time)
values ('API文档编写', '编写新功能的Swagger接口文档', '1', '2', '3', 100, 201, '李研发', 103, date_add(now(), interval -2 day), date_add(now(), interval -2 day), 98, 'test_gen', date_add(now(), interval -5 day));
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('架构设计方案', '完成Q1季度技术架构演进方案', '1', '3', '0', 0, 202, '王架构', 103, date_add(now(), interval 7 day), 'test_gen', now());

-- 市场部任务
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('宠博会策划案', '制定2026年度宠物博览会参展方案', '2', '2', '1', 20, 203, '张市场', 104, date_add(now(), interval 10 day), 'test_gen', now());

-- 测试部任务 (含逾期)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('用户模块压力测试', '执行高并发场景下的接口压测', '1', '3', '1', 90, 204, '赵测试', 105, date_add(now(), interval -1 day), 'test_gen', now());

-- 财务部任务
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('年度预算审核', '各部门2026年Q1预算明细审核', '2', '3', '1', 10, 205, '孙财务', 106, date_add(now(), interval 3 day), 'test_gen', now());

-- 运维部任务 (紧急运维)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('数据库宕机紧急修复', '处理凌晨出现的从库同步延迟问题', '3', '3', '3', 100, 206, '周运维', 107, date_add(now(), interval -1 day), 'test_gen', date_add(now(), interval -1 day));
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('机房温控系统巡检', '例行检查机房空调与传感器状态', '3', '2', '1', 50, 206, '周运维', 107, date_add(now(), interval 4 hour), 'test_gen', now());

-- 4. 建立用户与角色的关系 (假设角色ID 2 为普通员工)
insert into sys_user_role (user_id, role_id) values (201, 2);
insert into sys_user_role (user_id, role_id) values (202, 2);
insert into sys_user_role (user_id, role_id) values (203, 2);
insert into sys_user_role (user_id, role_id) values (204, 2);
insert into sys_user_role (user_id, role_id) values (205, 2);
insert into sys_user_role (user_id, role_id) values (206, 2);


-- 部门层级任务初始化脚本
-- 确保顶级部门及子部门都有数据以测试汇总逻辑

-- 1. 为顶级部门【办公管理】分配一些直接任务
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('全公司年度安全自查', '对所有办公区域进行安全隐患排查', '2', '3', '1', 50, 1, '若依', 100, date_add(now(), interval 2 day), 'admin', now());

-- 2. 为【总公司】分配任务 (ID: 101)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('总公司Q1财务报表', '汇总各分公司及部门财务报表', '2', '3', '1', 30, 1, '若依', 101, date_add(now(), interval 5 day), 'admin', now());

-- 3. 为【研发部门】分配任务 (ID: 103)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('系统性能压测', '对核心业务接口进行并发压力测试', '1', '3', '1', 80, 1, '若依', 103, date_add(now(), interval -1 day), 'admin', now());
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, finish_time, score, create_by, create_time)
values ('新版UI开发', '完成管理后台的新版皮肤切换功能', '1', '2', '3', 100, 1, '若依', 103, date_add(now(), interval -3 day), date_add(now(), interval -2 day), 95, 'admin', date_add(now(), interval -7 day));

-- 4. 为【运维部门】分配任务 (ID: 107)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('服务器系统升级', '将核心服务器OS升级至最新安全补丁版本', '3', '3', '0', 0, 1, '若依', 107, date_add(now(), interval 10 day), 'admin', now());

-- 5. 为【市场部门】分配任务 (ID: 104)
insert into biz_task (task_name, task_content, task_type, priority, status, progress, executor_id, executor_name, dept_id, due_time, create_by, create_time)
values ('品牌形象升级方案', '设计新的品牌VI手册', '2', '1', '2', 100, 1, '若依', 104, date_add(now(), interval 1 day), 'admin', now());
