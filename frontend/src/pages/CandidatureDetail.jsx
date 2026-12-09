import { useState } from 'react'
import { useParams } from 'react-router-dom'
import { api, useApi } from '../api.js'
import { Badge, Btn, Card, Etat, Formulaire, corpsDe, dateFr } from '../components/ui.jsx'

// Champs du formulaire d'entretien (date, heure, lieu ou lien visio)
const CHAMPS = [
  { k: 'date_heure', label: 'Date et heure', type: 'datetime-local' },
  { k: 'lieu_ou_lien', label: 'Lieu ou lien de visioconférence' },
]

// Page 4 – Détail d'une candidature (GET /api/candidatures/{id}/)
export default function CandidatureDetail() {
  const { id } = useParams() // id lu dans l'adresse /candidatures/:id
  const { data: c, erreur, recharger } = useApi(`/candidatures/${id}/`)
  const [entretien, setEntretien] = useState({ date_heure: '', lieu_ou_lien: '' })
  const [message, setMessage] = useState('')
  if (!c) return <Etat erreur={erreur} />

  // Lance une action sur la candidature puis recharge le dossier (historique inclus)
  const agir = async (appel, ok) => {
    try { await appel(); recharger(); setMessage(ok) } catch (e) { setMessage(e.message) }
  }
  const statut = (etape, ok) => agir(() => api.post(`/candidatures/${id}/statut/`, { etape }), ok)

  return (
    <>
      {/* En-tête : identité, statut actuel et actions de traitement */}
      <div className="row">
        <div><h2 style={{ margin: 0 }}>{c.nom}</h2><span className="muted">Candidature pour : {c.offre_titre} · {c.service}</span></div>
        <div className="row">
          <Badge>{c.etape}</Badge>
          <Btn tone="blue" onClick={() => statut('PRESELECTIONNEE', 'Candidat présélectionné')}>Présélectionner</Btn>
          <Btn tone="err" onClick={() => statut('REJETEE', 'Candidature rejetée')}>Rejeter</Btn>
          <Btn tone="ok" onClick={() => statut('RETENUE', 'Candidat retenu')}>Retenir le candidat</Btn>
        </div>
      </div>
      {message && <small className="muted">{message}</small>}

      <div className="grid2">
        <div className="stack">
          <Card titre="Dossier du candidat">
            <div className="grid2">
              {[['Adresse e-mail', c.email], ['Téléphone', c.telephone || '—'], ['Ville', c.ville || '—'], ['Date de candidature', dateFr(c.date_candidature)]].map(([l, v]) => (
                <div key={l}><small className="muted">{l}</small><br /><b>{v}</b></div>))}
            </div>
          </Card>
          <Card titre="Documents">
            {/* Le CV est servi par Django (champ FileField) */}
            {c.cv ? <a className="btn t-blue" href={c.cv} target="_blank" rel="noreferrer">Télécharger le CV</a> : <p className="muted">Aucun CV déposé.</p>}
            <h4>Lettre de motivation</h4>
            <p className="muted">{c.lettre_motivation || 'Aucune lettre.'}</p>
          </Card>
        </div>

        <div className="stack">
          <Card titre="Programmer un entretien">
            {c.entretien && <p className="muted">Prévu le {new Date(c.entretien.date_heure).toLocaleString('fr-FR')} · {c.entretien.lieu_ou_lien}</p>}
            <Formulaire champs={CHAMPS} valeurs={entretien} setValeurs={setEntretien} bouton="Programmer l’entretien"
              onSubmit={() => agir(() => api.post(`/candidatures/${id}/entretien/`, corpsDe(CHAMPS, entretien)), 'Entretien programmé')} />
          </Card>
          <Card titre="Historique du traitement">
            {c.historique.map((h, i) => (
              <div className="item" key={i}><span>{new Date(h.date).toLocaleDateString('fr-FR')} · {h.auteur_nom || 'Système'}</span><Badge>{h.etape}</Badge></div>))}
          </Card>
        </div>
      </div>
    </>
  )
}
