// 封面按 assignment(2026).pdf 第 5 页重排；坐标单位为 pt。
#import "template.typ": asset-zju-banner
#let assignment-cover(
  course: "B/S 体系软件设计",
  name: "", college: "", department: "", major: "", student-id: "", teacher: "",
  date: [2026 年 11 月 12 日],
) = {
  set page(paper: "a4", margin: 0pt, header: none, footer: none, numbering: none)
  set text(font: sys.inputs.at("serif", default: "Songti SC"), size: 14pt, fill: black)
  set par(first-line-indent: 0pt, spacing: 0pt)
  place(top + left, dx: 200pt, dy: 55pt, scale(x: 113%, y: 100%, box(width: 194pt, asset-zju-banner)))
  place(top + left, dx: 0pt, dy: 162pt, block(width: 100%, align(center, text(size: 16pt, weight: "bold", stroke: 0.12pt, [本科实验报告]))))
  let rows = (
    ([课程名称], course),
    ([姓#h(28pt)名], name),
    ([学#h(28pt)院], college),
    ([#h(42pt)系], department),
    ([专#h(28pt)业], major),
    ([学#h(28pt)号], student-id),
    ([指导教师], teacher),
  )
  for (i, row) in rows.enumerate() {
    let y = 272.5pt + i * 39pt
    place(top + left, dx: 139pt, dy: y, [#row.at(0)：])
    place(top + left, dx: 214pt, dy: y + 21pt, line(length: 262pt, stroke: 0.55pt))
    place(top + left, dx: 220pt, dy: y - 1pt, box(width: 250pt, align(center, row.at(1))))
  }
  place(top + left, dx: 180pt, dy: 585pt, block(width: 235pt, align(center, date)))
  pagebreak()
}

// assignment 第 6 页：实验报告信息页。
#let assignment-info-page(
  course: "B/S 体系软件设计", experiment-type: "课程设计",
  project-name: "企业审批系统设计文档",
  name: "", major: "", student-id: "", group-members: "无（独立完成）",
  teacher: "", location: "本机电脑", year: "2026", month: "11", day: "12",
) = {
  set page(paper: "a4", margin: 0pt, header: none, footer: none, numbering: none)
  set text(font: sys.inputs.at("serif", default: "Songti SC"), size: 12pt, fill: black)
  set par(first-line-indent: 0pt, spacing: 0pt)
  place(top + left, dx: 0pt, dy: 68pt,
    block(width: 100%, align(center, text(size: 15pt, weight: "bold", stroke: 0.1pt, [浙江大学实验报告]))))
  let label(x, y, body) = place(top + left, dx: x, dy: y, body)
  let field(x, y, w, value) = {
    place(top + left, dx: x, dy: y + 12pt, line(length: w, stroke: 0.5pt))
    place(top + left, dx: x, dy: y - 2pt, box(width: w, align(center, value)))
  }
  label(48pt, 132pt, [课程名称：])
  field(108pt, 132pt, 193pt, course)
  label(302pt, 132pt, [实验类型：])
  field(361pt, 132pt, 109pt, experiment-type)
  label(48pt, 163.2pt, [实验项目名称：])
  field(132pt, 163.2pt, 336pt, project-name)
  label(48pt, 194.4pt, [学生姓名：])
  field(108pt, 194.4pt, 72pt, name)
  label(186pt, 194.4pt, [专业：])
  field(222pt, 194.4pt, 90pt, major)
  label(312pt, 194.4pt, [学号：])
  field(348pt, 194.4pt, 126pt, student-id)
  label(48pt, 225.6pt, [同组学生姓名：])
  field(132pt, 225.6pt, 180pt, group-members)
  label(312pt, 225.6pt, [指导老师：])
  field(372pt, 225.6pt, 84pt, teacher)
  label(48pt, 256.8pt, [实验地点：])
  field(114pt, 256.8pt, 168pt, location)
  label(282pt, 256.8pt, [实验日期：])
  field(342pt, 256.8pt, 24pt, year)
  label(366pt, 256.8pt, [年])
  field(384pt, 256.8pt, 24pt, month)
  label(408pt, 256.8pt, [月])
  field(420pt, 256.8pt, 30pt, day)
  label(452pt, 256.8pt, [日])
  pagebreak()
}
