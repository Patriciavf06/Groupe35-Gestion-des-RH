import { Link } from 'react-router-dom'
import { useApi } from '../api.js'
import { Btn, Card, Etat, Kpi, Table } from '../components/ui.jsx'

// Colonnes de la liste de l'équipe (aucun salaire : l'API n'en renvoie pas au chef de service)
const COLS = [
  { h: 'Nom', k: 'nom' }, { h: 'Matricule', k: 'matricule' }, { h: 'Poste', k: 'poste' },
  { h: 'Heures sup. (mois)', render: (m) => `${m.heures_sup} h` },
]

// Page 9 – Tableau de bord du chef de service (GET /api/dashboard/chef/)
export default function DashboardChef() {
  const { data: d, erreur } = useApi('/dashboard/chef/')
  if (!d) return <Etat erreur={erreur} />
  return (
    <>
      <div className="row"><span className="muted">Service {d.service}</span><Link to="/demandes"><Btn>+ Nouvelle demande</Btn></Link></div>
      <div className="kpis">
        <Kpi label="Effectif du service" valeur={d.effectif} sous={d.service} />
        <Kpi label="Demandes en personnel" valeur={d.demandes} sous="Toutes" tone="muted" />
        <Kpi label="Demandes en attente" valeur={d.en_attente} sous="En cours d’examen" tone="warn" />
        <Kpi label="Demandes approuvées" valeur={d.approuvees} sous="Validées par la RH" tone="ok" />
        <Kpi label="Heures sup. transmises" valeur={`${d.heures_sup} h`} sous="Mois en cours" />
      </div>
      <h3 style={{ margin: 0 }}>Membres de l’équipe</h3>
      <Table cols={COLS} rows={d.equipe} />
      <Card titre="Accès restreint"><p className="muted">Les salaires individuels et les bulletins de paie ne sont pas accessibles au chef de service.</p></Card>
    </>
  )
}

// Menu « Mon équipe » (GET /api/equipe/)
export function Equipe() {
  const { data, erreur } = useApi('/equipe/')
  return data ? <Table cols={COLS} rows={data} /> : <Etat erreur={erreur} />
}
