import { useState } from 'react'
import { Link } from 'react-router-dom'
import { api, useApi } from '../api.js'
import { Badge, Btn, Etat, Formulaire, Modal, Table, corpsDe, dateFr } from '../components/ui.jsx'
import { ETAPES, LIB } from '../data.js'

const FILTRES = { '': 'Toutes', PUBLIEE: 'Publiées', BROUILLON: 'Brouillons', CLOTUREE: 'Clôturées' }

// Page 3 – Offres et candidatures (GET/POST /api/offres/, GET /api/candidatures/)
export default function Recrutement() {
  const [vue, setVue] = useState('offres') // onglet actif : offres | cands
  const [filtre, setFiltre] = useState('') // filtre de statut des offres
  const [form, setForm] = useState(null) // offre en création / modification (null = fenêtre fermée)
  const [confirm, setConfirm] = useState(null) // { o, action } à confirmer
  const [message, setMessage] = useState('') // notification (succès ou erreur de l'API)
  const offres = useApi('/offres/')
  const cands = useApi('/candidatures/')
  const services = useApi('/services/')
  if (!offres.data || !cands.data) return <Etat erreur={offres.erreur || cands.erreur} />

  const notifier = (m) => { setMessage(m); setTimeout(() => setMessage(''), 3000) }
  // Exécute un appel API, recharge les listes et notifie ; l'erreur de Django est affichée telle quelle
  const executer = async (appel, ok) => {
    try { await appel(); offres.recharger(); cands.recharger(); notifier(ok); setForm(null); setConfirm(null) }
    catch (e) { notifier(e.message) }
  }

  const champs = [
    { k: 'titre', label: 'Intitulé' },
    { k: 'service', label: 'Service', type: 'select', options: (services.data ?? []).map((s) => [s.id, s.nom]) },
  ]
  // Création (POST) ou modification (PATCH) selon la présence d'un id
  const sauver = () => executer(
    () => (form.id ? api.patch(`/offres/${form.id}/`, corpsDe(champs, form)) : api.post('/offres/', corpsDe(champs, form))), 'Offre enregistrée')

  const liste = offres.data.filter((o) => !filtre || o.statut === filtre)
  const cols = [
    { h: 'Intitulé de l’offre', k: 'titre' }, { h: 'Service', k: 'service_nom' },
    { h: 'Publication', render: (o) => dateFr(o.date_publication) }, { h: 'Candidatures', k: 'nb_candidatures' },
    { h: 'Statut', render: (o) => <Badge>{o.statut}</Badge> },
    { h: 'Actions', render: (o) => (
      <div className="actions">
        <button className="link" onClick={() => setForm(o)}>Modifier</button>
        {o.statut === 'BROUILLON' && <button className="link" onClick={() => setConfirm({ o, action: 'publier' })}>Publier</button>}
        {o.statut === 'PUBLIEE' && <button className="link" onClick={() => setConfirm({ o, action: 'cloturer' })}>Clôturer</button>}
      </div>) },
  ]

  return (
    <>
      {/* Onglets Offres / Candidatures + création d'offre */}
      <div className="row">
        <div className="row">
          {[['offres', `Offres d’emploi (${offres.data.length})`], ['cands', `Candidatures (${cands.data.length})`]].map(([k, l]) => (
            <button key={k} className={'tab' + (vue === k ? ' on' : '')} onClick={() => setVue(k)}>{l}</button>))}
        </div>
        <Btn onClick={() => setForm({ titre: '', service: '' })}>+ Créer une offre</Btn>
      </div>

      {vue === 'offres' ? (
        <>
          <div className="row" style={{ justifyContent: 'flex-start' }}>
            {Object.entries(FILTRES).map(([f, l]) => (
              <button key={f} className={'tab chip' + (filtre === f ? ' on' : '')} onClick={() => setFiltre(f)}>{l}</button>))}
          </div>
          <Table cols={cols} rows={liste} />
        </>
      ) : (
        /* Candidatures classées par étape ; le menu déroulant change l'étape (POST …/statut/) */
        <div className="kanban">
          {ETAPES.map((e) => (
            <div className="col" key={e}>
              <div className="row"><b>{LIB[e]}</b><Badge tone="blue">{cands.data.filter((c) => c.etape === e).length}</Badge></div>
              {cands.data.filter((c) => c.etape === e).map((c) => (
                <div className="cand" key={c.id}>
                  <Link to={`/candidatures/${c.id}`}><b>{c.nom}</b></Link>
                  <small className="muted">{c.offre_titre}</small>
                  <small className="muted">Reçue le {dateFr(c.date_candidature)}</small>
                  <select value={c.etape} onChange={(ev) => executer(() => api.post(`/candidatures/${c.id}/statut/`, { etape: ev.target.value }), 'Étape mise à jour')}>
                    {ETAPES.map((x) => <option key={x} value={x}>{LIB[x]}</option>)}
                  </select>
                </div>))}
            </div>))}
        </div>
      )}

      {form && <Modal titre={form.id ? 'Modifier l’offre' : 'Créer une offre'} onClose={() => setForm(null)}>
        <Formulaire champs={champs} valeurs={form} setValeurs={setForm} onSubmit={sauver} />
      </Modal>}

      {confirm && <Modal titre="Confirmation" onClose={() => setConfirm(null)}>
        <p>{confirm.action === 'publier' ? 'Publier' : 'Clôturer'} l’offre « {confirm.o.titre} » ?</p>
        <div className="row">
          <Btn tone="muted" onClick={() => setConfirm(null)}>Annuler</Btn>
          <Btn tone="ok" onClick={() => executer(() => api.post(`/offres/${confirm.o.id}/${confirm.action}/`), 'Statut de l’offre modifié')}>Confirmer</Btn>
        </div>
      </Modal>}

      {message && <div className="toast">{message}</div>}
    </>
  )
}
