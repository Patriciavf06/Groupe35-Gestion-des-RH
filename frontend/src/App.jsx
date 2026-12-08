import { useEffect, useMemo, useState } from 'react'
import './App.css'

const navigation = [
  { section: 'PRINCIPAL', items: [{ id: 'dashboard', label: 'Tableau de bord', icon: '▦' }] },
  { section: 'GESTION RH', items: [
    { id: 'employees', label: 'Employés', icon: '♙', badge: '128' },
    { id: 'recruitment', label: 'Recrutement', icon: '◎' },
    { id: 'payroll', label: 'Paie & rémunération', icon: '▤' },
    { id: 'contracts', label: 'Contrats & affectations', icon: '▧' },
    { id: 'permissions', label: 'Permissions', icon: '◷' },
    { id: 'staffing', label: 'Besoins en personnel', icon: '＋' },
  ] },
  { section: 'CONFIGURATION', items: [
    { id: 'accounts', label: 'Utilisateurs & accès', icon: '⚙' },
  ] },
]

const applications = [
  { name: 'Développeur Python', candidate: 'Nadine Moukoko', date: '08 déc. 2026', status: 'À examiner', tone: 'warning', initials: 'NM' },
  { name: 'Assistant comptable', candidate: 'Junior Tchana', date: '07 déc. 2026', status: 'Présélectionné', tone: 'success', initials: 'JT' },
  { name: 'Chargé clientèle', candidate: 'Sarah Mbarga', date: '06 déc. 2026', status: 'Entretien prévu', tone: 'info', initials: 'SM' },
  { name: 'Développeur Python', candidate: 'Eric Nguemo', date: '05 déc. 2026', status: 'À examiner', tone: 'warning', initials: 'EN' },
]

const records = {
  employees: { title: 'Gestion des employés', subtitle: 'Consultez et gérez les dossiers du personnel.', columns: ['Employé', 'Matricule', 'Service', 'Statut'], rows: [['Marie Ngo', 'EMP-001', 'Ressources humaines', 'Actif'], ['Paul Tchoumi', 'EMP-002', 'Informatique', 'Actif'], ['Sarah Mbarga', 'EMP-003', 'Comptabilité', 'Actif']] },
  recruitment: { title: 'Recrutement', subtitle: 'Suivez les offres d’emploi et les candidatures reçues.', columns: ['Offre', 'Candidat', 'Date', 'Étape'], rows: applications.map(a => [a.name, a.candidate, a.date, a.status]) },
  payroll: { title: 'Paie & rémunération', subtitle: 'Gérez les périodes de paie et les bulletins des employés.', columns: ['Période', 'Effectif', 'Masse salariale', 'Statut'], rows: [['Novembre 2026', '128', '24 850 000 FCFA', 'Clôturée'], ['Décembre 2026', '128', '—', 'Ouverte']] },
  contracts: { title: 'Contrats & affectations', subtitle: 'Consultez les contrats et les affectations du personnel.', columns: ['Employé', 'Type de contrat', 'Service', 'Échéance'], rows: [['Marie Ngo', 'CDI', 'Ressources humaines', 'Indéterminée'], ['Paul Tchoumi', 'CDD', 'Informatique', '31/03/2027']] },
  permissions: { title: 'Demandes de permission', subtitle: 'Examinez les demandes et leur statut de traitement.', columns: ['Employé', 'Type', 'Période', 'Statut'], rows: [['Paul Tchoumi', 'Permission exceptionnelle', '10–11 déc. 2026', 'En attente'], ['Sarah Mbarga', 'Permission personnelle', '14 déc. 2026', 'Validée']] },
  staffing: { title: 'Besoins en personnel', subtitle: 'Analysez les demandes de recrutement des services.', columns: ['Service', 'Poste demandé', 'Effectif', 'Statut'], rows: [['Informatique', 'Développeur web', '2', 'En analyse'], ['Comptabilité', 'Assistant comptable', '1', 'Soumis']] },
  accounts: { title: 'Utilisateurs & accès', subtitle: 'Gérez les comptes, les rôles et les droits d’accès.', columns: ['Utilisateur', 'Adresse e-mail', 'Rôle', 'Statut'], rows: [['Administrateur', 'admin@entreprise.cm', 'Administrateur', 'Actif'], ['Responsable RH', 'rh@entreprise.cm', 'Responsable RH', 'Actif']] },
}

function Icon({ children }) { return <span className="nav-icon" aria-hidden="true">{children}</span> }

function Sidebar({ active, onNavigate }) {
  return <aside className="sidebar">
    <div className="brand"><div className="brand-mark">RH</div><div><strong>RH<span>Management</span></strong><small>PLATEFORME RH</small></div></div>
    <div className="workspace"><span className="workspace-dot" /> <span>Entreprise Démo</span><span className="chevron">⌄</span></div>
    <nav>{navigation.map(group => <div className="nav-group" key={group.section}><p>{group.section}</p>{group.items.map(item => <button key={item.id} className={`nav-link ${active === item.id ? 'active' : ''}`} onClick={() => onNavigate(item.id)}><Icon>{item.icon}</Icon><span>{item.label}</span>{item.badge && <small>{item.badge}</small>}</button>)}</div>)}</nav>
    <div className="sidebar-bottom"><div className="help-card"><div className="help-icon">?</div><strong>Besoin d'aide ?</strong><p>Consultez le guide d’utilisation de la plateforme.</p><button onClick={() => alert('Le guide sera disponible dans une prochaine version.')}>Consulter le guide ↗</button></div><div className="profile-mini"><div className="avatar avatar-blue">AR</div><div><strong>Administrateur RH</strong><small>Administrateur</small></div><button aria-label="Options du profil">•••</button></div></div>
  </aside>
}

function Header({ title, subtitle }) {
  return <header className="topbar"><div className="breadcrumb">RH Management <span>/</span> <b>{title}</b></div><div className="top-actions"><button className="icon-button" aria-label="Notifications">♧<i /></button><div className="top-profile"><div className="avatar avatar-blue">AR</div><div><strong>Administrateur RH</strong><small>Administrateur</small></div><span>⌄</span></div></div></header>
}

function StatCard({ label, value, note, icon, trend, tone }) {
  return <article className="stat-card"><div className="stat-top"><span>{label}</span><span className={`stat-icon ${tone}`}>{icon}</span></div><strong className="stat-value">{value}</strong><div className="stat-foot"><span className="trend">{trend}</span><span>{note}</span></div></article>
}

function Dashboard() {
  return <>
    <div className="page-heading"><div><p className="eyebrow">LUNDI 08 DÉCEMBRE 2026</p><h1>Tableau de bord</h1><p className="muted">Voici un aperçu de l’activité de vos ressources humaines.</p></div><button className="button button-outline" onClick={() => window.print()}>⇩ <span>Exporter le rapport</span></button></div>
    <div className="stats-grid">
      <StatCard label="Effectif total" value="128" trend="+8,2 %" note="vs. mois dernier" icon="♙" tone="blue"/>
      <StatCard label="Candidatures reçues" value="42" trend="+12,5 %" note="ce mois-ci" icon="◎" tone="violet"/>
      <StatCard label="Masse salariale" value="24,8 M" trend="FCFA" note="novembre 2026" icon="▤" tone="gold"/>
      <StatCard label="Permissions en attente" value="06" trend="À traiter" note="demandes en cours" icon="◷" tone="orange"/>
    </div>
    <div className="dashboard-grid">
      <section className="panel chart-panel"><div className="panel-heading"><div><h2>Évolution des effectifs</h2><p>Répartition des employés sur les 6 derniers mois</p></div><select aria-label="Période"><option>6 derniers mois</option><option>Cette année</option></select></div><div className="chart-legend"><span><i className="legend-dot" /> Effectif</span><b>128 employés</b></div><div className="chart"><div className="y-labels"><span>150</span><span>100</span><span>50</span><span>0</span></div><div className="chart-area"><div className="grid-lines"><i/><i/><i/><i/></div><svg viewBox="0 0 620 190" preserveAspectRatio="none" role="img" aria-label="Courbe d'évolution des effectifs"><defs><linearGradient id="fill" x1="0" x2="0" y1="0" y2="1"><stop offset="0" stopColor="#4776e6" stopOpacity=".2"/><stop offset="1" stopColor="#4776e6" stopOpacity="0"/></linearGradient></defs><path d="M0 142 C55 136 65 128 124 125 S205 112 248 105 S330 99 372 81 S450 75 496 57 S565 43 620 26 L620 190 L0 190Z" fill="url(#fill)"/><path d="M0 142 C55 136 65 128 124 125 S205 112 248 105 S330 99 372 81 S450 75 496 57 S565 43 620 26" fill="none" stroke="#4776e6" strokeWidth="3" vectorEffect="non-scaling-stroke"/><circle cx="620" cy="26" r="5" fill="#4776e6"/></svg><div className="x-labels"><span>Juil.</span><span>Août</span><span>Sept.</span><span>Oct.</span><span>Nov.</span><span>Déc.</span></div></div></div></section>
      <section className="panel distribution"><div className="panel-heading"><div><h2>Répartition par service</h2><p>Effectif par département</p></div><button className="more-button" aria-label="Plus d'options">•••</button></div><div className="donut-wrap"><div className="donut"><div><strong>128</strong><small>Employés</small></div></div></div><div className="legend-list"><div><i className="legend-dot blue-dot"/> Informatique <b>42</b></div><div><i className="legend-dot violet-dot"/> Comptabilité <b>28</b></div><div><i className="legend-dot gold-dot"/> Ressources humaines <b>18</b></div><div><i className="legend-dot grey-dot"/> Autres services <b>40</b></div></div></section>
    </div>
    <section className="panel applications-panel"><div className="panel-heading"><div><h2>Candidatures récentes</h2><p>Suivi des dernières candidatures reçues</p></div><button className="text-button" onClick={() => document.dispatchEvent(new CustomEvent('navigate-module', {detail:'recruitment'}))}>Voir tout <span>→</span></button></div><div className="table-wrap"><table><thead><tr><th>OFFRE D’EMPLOI</th><th>CANDIDAT</th><th>DATE DE CANDIDATURE</th><th>STATUT</th><th></th></tr></thead><tbody>{applications.slice(0,4).map((a,i)=><tr key={i}><td><strong>{a.name}</strong></td><td><div className="candidate"><span className="avatar avatar-soft">{a.initials}</span>{a.candidate}</div></td><td>{a.date}</td><td><span className={`status ${a.tone}`}>{a.status}</span></td><td><button className="row-menu" aria-label="Actions">•••</button></td></tr>)}</tbody></table></div></section>
    <p className="demo-note">Aperçu de démonstration — les indicateurs seront alimentés par la base PostgreSQL après connexion aux API.</p>
  </>
}

function ModulePage({ module }) {
  const data = records[module]
  const [query, setQuery] = useState('')
  const rows = useMemo(() => data.rows.filter(row => row.join(' ').toLowerCase().includes(query.toLowerCase())), [data, query])
  return <><div className="page-heading"><div><p className="eyebrow">ESPACE DE GESTION</p><h1>{data.title}</h1><p className="muted">{data.subtitle}</p></div><button className="button button-primary" onClick={() => alert('Le formulaire de création sera activé avec les API du module.')}>＋ Nouvelle entrée</button></div><section className="panel module-panel"><div className="module-toolbar"><div className="search-box"><span>⌕</span><input value={query} onChange={e=>setQuery(e.target.value)} placeholder="Rechercher..." /></div><button className="button button-outline">☷ Filtres</button></div><div className="table-wrap"><table><thead><tr>{data.columns.map(c=><th key={c}>{c.toUpperCase()}</th>)}<th /></tr></thead><tbody>{rows.map((row,i)=><tr key={i}>{row.map((cell,j)=><td key={j}>{j===row.length-1?<span className={`status ${/actif|validée|clôturée|présélectionné/i.test(cell)?'success':/attente|soumis|examiner|analyse|ouverte/i.test(cell)?'warning':'info'}`}>{cell}</span>:j===0?<strong>{cell}</strong>:cell}</td>)}<td><button className="row-menu" aria-label="Actions">•••</button></td></tr>)}</tbody></table>{rows.length===0&&<div className="empty-state">Aucun résultat pour « {query} ».</div>}</div><div className="table-footer">Affichage de {rows.length} élément(s) <span>Page 1 sur 1</span></div></section><p className="demo-note">Données fictives de démonstration. Les opérations de création, modification et suppression seront raccordées aux API du backend.</p></>
}

function App() {
  const [active, setActive] = useState('dashboard')
  const title = active === 'dashboard' ? 'Tableau de bord' : records[active]?.title || 'Tableau de bord'
  const navigate = id => { if (id === 'dashboard' || records[id]) setActive(id) }
  useEffect(() => {
    const handler = event => navigate(event.detail)
    document.addEventListener('navigate-module', handler)
    return () => document.removeEventListener('navigate-module', handler)
  }, [])
  return <div className="app-shell"><Sidebar active={active} onNavigate={navigate}/><main className="main-area"><Header title={title}/><div className="content">{active === 'dashboard' ? <Dashboard/> : <ModulePage key={active} module={active}/>}</div><footer className="footer"><span>© 2026 RH Management</span><span>Version 1.0 · Interface de démonstration</span></footer></main></div>
}
export default App
