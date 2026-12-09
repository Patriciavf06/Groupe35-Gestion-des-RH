import { useState } from 'react'
import { api, useApi } from '../api.js'
import { useAuth } from '../context.jsx'
import { Badge, Btn, Card, Etat, Formulaire, Modal, corpsDe, dateFr } from '../components/ui.jsx'
import { LIB } from '../data.js'

// Formulaire de demande (le service et le demandeur sont fixés par Django)
const CHAMPS = [
  { k: 'nb_postes', label: 'Nombre de personnes souhaitées', type: 'number' }, { k: 'motif', label: 'Motif' },
  { k: 'competences', label: 'Compétences recherchées', type: 'textarea' }, { k: 'qualifications', label: 'Qualifications souhaitées', type: 'textarea' },
  { k: 'priorite', label: 'Priorité', type: 'select', options: [['BASSE', 'Basse'], ['NORMALE', 'Normale'], ['HAUTE', 'Haute']] },
  { k: 'date_souhaitee', label: 'Date souhaitée', type: 'date' },
]

// Page 8 – Demandes en personnel (GET/POST /api/demandes/) : vue RH ou vue chef de service
export default function Demandes() {
  const { user } = useAuth()
  const estRH = user.role === 'RH'
  const { data: liste, erreur, recharger } = useApi('/demandes/') // le serveur filtre déjà selon le rôle
  const [form, setForm] = useState(null) // nouvelle demande (chef de service)
  const [decision, setDecision] = useState(null) // { d, action, commentaire } (RH)
  const [message, setMessage] = useState('')
  if (!liste) return <Etat erreur={erreur} />

  // Appel API puis rechargement ; les refus de Django (permissions, validation) s'affichent
  const executer = async (appel, ok) => {
    try { await appel(); recharger(); setForm(null); setDecision(null); setMessage(ok) } catch (e) { setMessage(e.message) }
  }

  return (
    <>
      <div className="row">
        <h3 style={{ margin: 0 }}>{estRH ? 'Demandes reçues des chefs de service' : `Les demandes du service ${user.service}`}</h3>
        {!estRH && <Btn onClick={() => setForm({ priorite: 'NORMALE' })}>+ Nouvelle demande</Btn>}
      </div>
      {message && <small className="muted">{message}</small>}

      {liste.length === 0 && <p className="muted">Aucune demande pour le moment.</p>}
      {liste.map((d) => (
        <Card key={d.id}>
          <div className="row"><b>{d.service_nom} · {d.nb_postes} poste(s)</b><Badge>{d.statut}</Badge></div>
          <div className="grid2">
            {[['Motif', d.motif], ['Compétences', d.competences], ['Priorité', LIB[d.priorite]], ['Date souhaitée', dateFr(d.date_souhaitee)]].map(([l, v]) => (
              <div key={l}><small className="muted">{l}</small><br /><b>{v}</b></div>))}
          </div>
          {d.commentaire_rh && <p className="muted">Commentaire RH : {d.commentaire_rh}</p>}
          {/* Actions réservées à la RH, uniquement tant que la demande n'est pas tranchée */}
          {estRH && ['EN_ATTENTE', 'COMPLEMENT'].includes(d.statut) && (
            <div className="row" style={{ justifyContent: 'flex-start', marginTop: 12 }}>
              <Btn tone="ok" onClick={() => setDecision({ d, action: 'approuver', commentaire: '' })}>Approuver</Btn>
              <Btn tone="err" onClick={() => setDecision({ d, action: 'refuser', commentaire: '' })}>Refuser</Btn>
              <Btn tone="blue" onClick={() => setDecision({ d, action: 'complements', commentaire: '' })}>Demander des compléments</Btn>
            </div>)}
        </Card>
      ))}

      {form && <Modal titre="Nouvelle demande de personnel" onClose={() => setForm(null)}>
        <Formulaire champs={CHAMPS} valeurs={form} setValeurs={setForm} bouton="Soumettre la demande"
          onSubmit={() => executer(() => api.post('/demandes/', corpsDe(CHAMPS, form)), 'Demande envoyée à la RH')} />
      </Modal>}

      {decision && <Modal titre={`Demande ${decision.d.service_nom}`} onClose={() => setDecision(null)}>
        <Formulaire champs={[{ k: 'commentaire', label: 'Commentaire pour le chef de service', type: 'textarea' }]}
          valeurs={decision} setValeurs={setDecision} bouton="Confirmer"
          onSubmit={() => executer(() => api.post(`/demandes/${decision.d.id}/${decision.action}/`, { commentaire: decision.commentaire }), 'Décision enregistrée')} />
      </Modal>}
    </>
  )
}
