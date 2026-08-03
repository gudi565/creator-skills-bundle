# Publish Checklist — Creator Skills Toolkit (bundle)

## 1. 本地打包
```bash
./publish.sh
```
问 handle / 名字 / checkout,自动填 + git init + 提交。没执行权限先 `chmod +x publish.sh`。

## 2. 校验 plugin 结构
```bash
claude plugin validate .
```
0 error 才继续。重点确认 marketplace.json 的 `plugins[]` 里有具名 plugin `creator-skills-toolkit`,且其 `skills` 数组指向两个真实存在的 skill 目录。

## 3. 推 GitHub
**推荐:** `gh repo create creator-skills-bundle --public --source=. --push`
**手动:** github.com 建空仓 → `git remote add origin git@github.com:<handle>/creator-skills-bundle.git` → `git push -u origin main`

## 4. 自装验证
```
/plugin marketplace add <handle>/creator-skills-bundle
/plugin install creator-skills-toolkit@creator-skills-marketplace
```
确认**两个 skill 都装上了**:cold-outreach-engine 和 academic-research-assistant。

## 5. 开卖
- Gumroad / Lemon Squeezy / Stripe 建产品页,用 `sales-page.md` 文案。
- **定价:$49–$99 一次买断**(bundle 折扣 vs 单买两个 $18–58)。
- checkout link 填回 `sales-page.md`(或重跑 `./publish.sh`)。

## 6. 引流(三路并行)
- **官方社区市场**:提交到 [clau.de/plugin-directory-submission](https://github.com/anthropics/claude-plugins-community)。
- **第三方聚合站**:上架 [skills.sh](https://skills.sh)、[claudemarketplaces.com](https://claudemarketplaces.com)。
- **社媒**:r/ClaudeAI、r/ClaudeCode、X。bundle 的钩子:**"两个会拒绝的 skill,一次买"**——这是区别免费库的核心卖点。

## 7. 合规自检(发布前最后一遍)
- [ ] 品牌名不是 "Claude Code"(用 "Creator Skills Toolkit")
- [ ] 没代理/转售 Claude 订阅凭证(只 BYO API key)
- [ ] 销售页有 "independent skills, not affiliated with Anthropic" 声明
- [ ] 没把模式押在订阅上

## 发布后维护
某个 skill 改了 → 在**对应单 skill 仓库**改 + bump version → 同步进 bundle(复制 skills/<name>/ 进 bundle)→ bump bundle version → push。
