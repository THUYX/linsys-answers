# 线性系统理论 · 习题详解（在线版）

本仓库是《线性系统理论（新编·研究方向融合版）》配套习题解答的**纯静态**站点：
`index.html` 是目录，`ch01.html`—`ch06.html` 依次为前六章的题目与详解，
共 57 道 A 类习题与 24 道 B 类习题。页面公式已预先渲染为 SVG，无需后端、无需 JavaScript。

## 发布到 GitHub Pages（推荐）

1. 在 GitHub 新建一个公开仓库，例如 `linsys-answers`。
2. 把本文件夹（`_deploy/linsys-answers/`）里的**全部文件**（含 `.nojekyll`）
   上传到仓库根目录。
   - 网页上传：仓库页 → Add file → Upload files → 拖入所有文件 → Commit。
   - 或用 Git：
     ```bash
     cd _deploy/linsys-answers
     git init
     git add .
     git commit -m "answers site"
     git branch -M main
     git remote add origin https://github.com/<你的用户名>/linsys-answers.git
     git push -u origin main
     ```
3. 仓库 → Settings → Pages → Source 选 `Deploy from a branch`，
   Branch 选 `main`、目录选 `/ (root)`，保存。
4. 等 1—2 分钟，访问地址形如：

   ```
   https://<你的用户名>.github.io/linsys-answers/
   ```

   能打开目录页、点进任意一章能看到"题目 + 详解"，即发布成功。

## 发布到 Gitee Pages（国内访问更快）

1. 在 Gitee 新建公开仓库（如 `linsys-answers`），上传同样的一批文件。
2. 仓库 → 服务 → Gitee Pages → 选择分支 `master`/`main`、部署目录 `/`，
   勾选"强制使用 HTTPS"，点击"启动"。
3. 地址形如：

   ```
   https://<你的用户名>.gitee.io/linsys-answers/
   ```

## 发布之后：把二维码换成正式地址

回到教材文件夹，运行一条命令（把地址换成你实际得到的）：

```powershell
python _tools\set_url.py https://<你的用户名>.github.io/linsys-answers
```

脚本会自动：改写 `_tools/config.py` → 重新生成各章二维码 → 重新生成教材与答案册。
之后打开教材任一章习题末页扫码，即可看到线上详解。

## 目录结构

- `ch01.html`—`ch06.html`：各章 A 类与 B 类习题详解（B 类含 MATLAB 代码与结果曲线）；
- `figs/ex/`：B 类习题的运行结果图；
- `matlab/`：24 个可运行的 MATLAB 脚本（`ch01_b1.m`—`ch06_b4.m`）；
- `demo/`：8 个交互式演示页（`index.html` 为总入口）与 `anim.html`（10 段参数扫描动画）；
- `anim/`：参数扫描动画 GIF 文件。

## 说明

- 公式已做成内嵌 SVG，手机打开无需联网加载脚本。
- 每章页后的“上一章/下一章”只在前六章内跳转。
- 若要更新答案：修改 `_book/qa/chXX.md` 后运行 `python _tools\build_site.py`，
  再把新的 HTML 覆盖到本仓库即可。
- `.nojekyll` 文件用于告诉 GitHub Pages 不要用 Jekyll 处理这些页面，请保留。

## MATLAB 源码

`matlab/` 目录下为 24 个 B 类习题的完整脚本（`ch01_b1.m`—`ch06_b4.m`），
在 MATLAB R2022b 中直接运行即可复现页面中的结果曲线。
