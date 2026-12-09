import { useParams } from 'react-router-dom'
import { useApi } from '../api.js'
import { useAuth } from '../context.jsx'
import { Btn, Card, Etat, Table, fcfa } from '../components/ui.jsx'

// Page 6 – Bulletin de paie, partagé entre la RH et l'espace employé
export default function BulletinPage() {
  const { id } = useParams()
  const { user } = useAuth()
  // La RH lit tout bulletin ; l'employé uniquement les siens (Django le garantit côté serveur)
  const base = user.role === 'RH' ? '/paie/bulletins/' : '/me/bulletins/'
  const { data: b, erreur } = useApi(`${base}${id}/`)
  if (!b) return <Etat erreur={erreur} />

  // Totaux des colonnes Gains et Retenues
  const gains = b.lignes.reduce((s, l) => s + Number(l.gain), 0)
  const retenues = b.lignes.reduce((s, l) => s + Number(l.retenue), 0)
  const cols = [
    { h: 'Libellé', k: 'libelle' },
    { h: 'Gains', render: (l) => (Number(l.gain) ? fcfa(l.gain) : '—') },
    { h: 'Retenues', render: (l) => (Number(l.retenue) ? fcfa(l.retenue) : '—') },
  ]

  return (
    <>
      <div className="row noprint">
        <h2 style={{ margin: 0 }}>Bulletin de paie · {b.employe_nom}</h2>
        {/* Le navigateur propose « Enregistrer en PDF » dans la fenêtre d'impression */}
        <Btn onClick={() => window.print()}>Télécharger en PDF</Btn>
      </div>
      <Card>
        <div className="row">
          <div><b>{b.entreprise.nom}</b><br /><small className="muted">{b.entreprise.adresse}</small></div>
          <div><b>BULLETIN DE PAIE</b><br /><small className="muted">Période : {String(b.mois).padStart(2, '0')}/{b.annee}</small></div>
        </div>
        <hr />
        <div className="grid2">
          {[['Employé', b.employe_nom], ['Matricule', b.matricule], ['Service', b.service], ['Poste', b.poste]].map(([l, v]) => (
            <div key={l}><small className="muted">{l}</small><br /><b>{v}</b></div>))}
        </div>
      </Card>
      <Table cols={cols} rows={[...b.lignes, { libelle: 'Totaux', gain: gains, retenue: retenues }]} />
      <div className="net"><span>Net à payer</span><strong>{fcfa(b.net)}</strong></div>
    </>
  )
}
