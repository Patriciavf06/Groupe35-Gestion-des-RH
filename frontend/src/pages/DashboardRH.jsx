import { useState } from 'react'
import { Bar, Line } from 'react-chartjs-2'
import { Chart as ChartJS, CategoryScale, LinearScale, BarElement, PointElement, LineElement, Tooltip, Filler } from 'chart.js'
import { useApi } from '../api.js'
import { Badge, Card, Etat, Kpi } from '../components/ui.jsx'
import { LIB } from '../data.js'

ChartJS.register(CategoryScale, LinearScale, BarElement, PointElement, LineElement, Tooltip, Filler) // composants Chart.js utilisés
const sansLegende = { plugins: { legend: { display: false } } }

// Carte « liste » : items = [titre, détail, statut, couleur facultative]
const Liste = ({ titre, items }) => (
  <Card titre={titre}>
    {items.length ? items.map((r, i) => (
      <div className="item" key={i}>
        <div><b>{r[0]}</b><br /><small className="muted">{r[1]}</small></div>
        <Badge tone={r[3]}>{r[2]}</Badge>
      </div>)) : <p className="muted">Aucun élément.</p>}
  </Card>
)

// Page 2 – Tableau de bord RH (GET /api/dashboard/rh/)
export default function DashboardRH() {
  const [service, setService] = useState('') // filtre service (id) ; '' = tous
  const [mois, setMois] = useState(12) // longueur de la courbe d'effectifs
  const { data: d, erreur } = useApi(`/dashboard/rh/?service=${service}&mois=${mois}`) // se relance quand un filtre change
  const { data: services } = useApi('/services/') // options du filtre
  if (!d) return <Etat erreur={erreur} />
  const k = d.kpis

  // Alertes calculées à partir des indicateurs
  const alertes = [
    ['Contrats à échéance', `${k.contrats_a_expirer} contrat(s) sous 60 jours`, 'Urgent', 'err'],
    ['Demandes en attente', `${k.demandes_a_traiter} demande(s) à traiter`, 'À traiter', 'warn'],
  ]

  return (
    <>
      {/* Filtres par service et par période */}
      <div className="row">
        <span className="muted">Vue d’ensemble</span>
        <div className="row">
          <select value={service} onChange={(e) => setService(e.target.value)}>
            <option value="">Tous les services</option>
            {services?.map((s) => <option key={s.id} value={s.id}>{s.nom}</option>)}
          </select>
          <select value={mois} onChange={(e) => setMois(+e.target.value)}>
            {[3, 6, 12].map((m) => <option key={m} value={m}>{m} derniers mois</option>)}
          </select>
        </div>
      </div>

      {/* Les 6 indicateurs essentiels */}
      <div className="kpis">
        <Kpi label="Effectif total" valeur={k.effectif} sous="Contrats en cours" tone="ok" />
        <Kpi label="Recrutements en cours" valeur={k.recrutements_en_cours} sous="Offres publiées" />
        <Kpi label="Candidatures reçues" valeur={k.candidatures} sous="Toutes offres" tone="ok" />
        <Kpi label="Demandes en attente" valeur={k.demandes_a_traiter} sous="À traiter" tone="warn" />
        <Kpi label="Contrats à expirer" valeur={k.contrats_a_expirer} sous="Sous 60 jours" tone="err" />
        <Kpi label="Masse salariale" valeur={(k.masse_salariale / 1e6).toFixed(2).replace('.', ',') + ' M'} sous="FCFA / mois" tone="muted" />
      </div>

      {/* Graphiques alimentés par l'API */}
      <div className="grid2">
        <Card titre="Répartition des employés par service">
          <Bar options={{ ...sansLegende, indexAxis: 'y' }}
            data={{ labels: d.repartition.map((r) => r.service), datasets: [{ data: d.repartition.map((r) => r.effectif), backgroundColor: '#2F6FDB', borderRadius: 6 }] }} />
        </Card>
        <Card titre="Évolution des effectifs">
          <Line options={sansLegende}
            data={{ labels: d.evolution.map((e) => e.mois), datasets: [{ data: d.evolution.map((e) => e.effectif), borderColor: '#0B1F4B', backgroundColor: 'rgba(47,111,219,.12)', fill: true, tension: 0.3 }] }} />
        </Card>
      </div>

      {/* Dernières candidatures, demandes et alertes */}
      <div className="grid2">
        <Liste titre="Dernières candidatures" items={d.dernieres_candidatures.map((c) => [c.nom, c.offre_titre, c.etape])} />
        <Liste titre="Dernières demandes en personnel" items={d.dernieres_demandes.map((x) => [`${x.service_nom} · ${x.nb_postes} poste(s)`, `Priorité ${LIB[x.priorite].toLowerCase()}`, x.statut])} />
        <Liste titre="Alertes importantes" items={alertes} />
      </div>
    </>
  )
}
