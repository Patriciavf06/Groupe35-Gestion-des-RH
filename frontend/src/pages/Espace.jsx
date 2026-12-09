import { Link } from 'react-router-dom'
import { useApi } from '../api.js'
import { Badge, Etat, Kpi, Table, fcfa } from '../components/ui.jsx'

// Page 10 – Espace employé : ses informations salariales et ses bulletins validés uniquement
export default function Espace() {
  const e = useApi('/me/espace/') // GET /api/me/espace/
  const b = useApi('/me/bulletins/') // GET /api/me/bulletins/
  if (!e.data || !b.data) return <Etat erreur={e.erreur || b.erreur} />

  const cols = [
    { h: 'Période', render: (x) => `${String(x.mois).padStart(2, '0')}/${x.annee}` },
    { h: 'Net à payer', render: (x) => fcfa(x.net) },
    { h: 'Statut', render: (x) => <Badge>{x.statut}</Badge> },
    { h: 'Bulletin', render: (x) => <Link to={`/bulletins/${x.id}`}>Consulter / télécharger</Link> },
  ]
  return (
    <>
      <p className="muted">{e.data.poste} · {e.data.service}. Vous ne voyez que vos propres informations.</p>
      <div className="kpis">
        <Kpi label="Salaire de base" valeur={fcfa(e.data.salaire_base)} sous={`Contrat ${e.data.contrat ?? '—'}`} tone="muted" />
        <Kpi label="Primes et indemnités" valeur={fcfa(e.data.primes)} sous="Dernier bulletin" tone="muted" />
        <Kpi label="Dernier net payé" valeur={fcfa(e.data.dernier_net)} sous="Dernier bulletin validé" tone="ok" />
      </div>
      <h3 style={{ margin: 0 }}>Mes bulletins de paie et historique des paiements</h3>
      <Table cols={cols} rows={b.data} />
    </>
  )
}
