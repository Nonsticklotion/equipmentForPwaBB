import { Link, useSearchParams } from 'react-router-dom'
import { CHANGELOG, CHANGE_TYPES } from '../changelog'

const PER_PAGE = 5   // จำนวนรอบอัปเดตต่อหน้า

const fmtDate = d =>
  new Date(d + 'T00:00:00').toLocaleDateString('th-TH', { day: 'numeric', month: 'long', year: 'numeric' })

export default function Changelog() {
  const [params] = useSearchParams()
  const pages = Math.max(1, Math.ceil(CHANGELOG.length / PER_PAGE))
  const page = Math.min(pages, Math.max(1, parseInt(params.get('page'), 10) || 1))
  const slice = CHANGELOG.slice((page - 1) * PER_PAGE, page * PER_PAGE)

  // รวมรายการที่วันเดียวกันไว้ด้วยกัน (เรียงตามลำดับในไฟล์)
  const days = []
  for (const e of slice) {
    const last = days[days.length - 1]
    if (last && last.date === e.date) last.entries.push(e)
    else days.push({ date: e.date, entries: [e] })
  }

  const pager = pages > 1 && (
    <nav className="pager">
      {page > 1
        ? <Link className="btn ghost" to={`?page=${page - 1}`}>‹ ใหม่กว่า</Link>
        : <span className="btn ghost disabled">‹ ใหม่กว่า</span>}
      {Array.from({ length: pages }, (_, i) => i + 1).map(n =>
        <Link key={n} to={`?page=${n}`} className={`btn ${n === page ? '' : 'ghost'}`}>{n}</Link>)}
      {page < pages
        ? <Link className="btn ghost" to={`?page=${page + 1}`}>เก่ากว่า ›</Link>
        : <span className="btn ghost disabled">เก่ากว่า ›</span>}
    </nav>
  )

  return (
    <>
      <h1>📝 มีอะไรใหม่</h1>
      <p className="muted">บันทึกการอัปเดตของเว็บ เรียงจากล่าสุด{pages > 1 && ` · หน้า ${page} / ${pages}`}</p>
      <div className="changelog">
        {days.map(day => (
          <section key={day.date} className="cl-day">
            <h2 className="cl-date">{fmtDate(day.date)}</h2>
            {day.entries.map((e, i) => (
              <div key={i} className="card cl-entry">
                <div className="card-title">{e.title}</div>
                <ul className="cl-items">
                  {e.items.map((it, j) => {
                    const t = CHANGE_TYPES[it.type] || CHANGE_TYPES.improve
                    return (
                      <li key={j}>
                        <span className={`badge ${t.cls}`}>{t.label}</span> {it.text}
                      </li>
                    )
                  })}
                </ul>
              </div>
            ))}
          </section>
        ))}
        {pager}
      </div>
    </>
  )
}
