import { createApp } from 'vue'
import ElementPlus from 'element-plus'
import 'element-plus/dist/index.css'
import * as ElementPlusIconsVue from '@element-plus/icons-vue'
import './style.css'
import App from './App.vue'
import router from './router'
import plugins from './plugins' // plugins
import { useDict } from '@/utils/dict'
import { selectDictLabel, selectDictLabels, handleTree } from '@/utils/ruoyi'
import { download } from '@/utils/request'

const app = createApp(App)

// 全局方法挂载
app.config.globalProperties.useDict = useDict
app.config.globalProperties.selectDictLabel = selectDictLabel
app.config.globalProperties.selectDictLabels = selectDictLabels
app.config.globalProperties.handleTree = handleTree
app.config.globalProperties.download = download

for (const [key, component] of Object.entries(ElementPlusIconsVue)) {
  app.component(key, component)
}

app.use(ElementPlus)
app.use(router)
app.use(plugins)
app.mount('#app')
