# windows_explorer_context_tweaks

Win11 改来改去攒下的几个资源管理器和右键菜单小调整，都是注册表和 cmd，导入或者运行完一般要重启一下 explorer 才生效。

## 里面有啥

- `Windows11新旧版资源管理器切换.cmd`：菜单选 1 换回旧版资源管理器，选 2 换回新版。脚本是落尘之木写的
- `ExplorerClassic.reg`：和上面选 1 一个效果，直接往 `Shell Extensions\Blocked` 里写一个 CLSID，不想跑 cmd 的话导这个
- `rightTerm.reg`：在文件夹、文件夹空白处、磁盘和库的右键菜单里加一个 “Open terminal”，点了就在当前位置开 cmd
- `ie.reg`：把 `Policies\Ext\CLSID` 里的 `{1FD49718-1D00-4B19-AF5F-070AF6D5D54C}` 设成 0，关掉 IE 跳 Edge 的那个加载项
- `右键添加安装cab.reg`：给 `.cab` 文件右键加一项“安装Cab更新”，用 `pkgmgr /ip` 静默装

## 怎么用

`.reg` 双击确认合并，cmd 右键管理员运行。改完没反应的话，任务管理器里找到“Windows 资源管理器”重新启动一次。
