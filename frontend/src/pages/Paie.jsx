import { useState } from 'react'
import { Link } from 'react-router-dom'
import { api, useApi } from '../api.js'
import { Badge, Btn, Etat, Formulaire, Modal, Table, corpsDe, fcfa } from '../components/ui.jsx'

// Éléments variables modifiables avant le calcul
const CHAMPS = [{ k: 'primes', label: 'Primes et indemnités (FCFA)', type: 'number' }, { k: 'heures_sup', label: 'Heures supplémentaires', type: 'number' }]

// Page 5 – Gestion de la paie (/api/paie/periodes/ et /api/paie/bulletins/)
export default function Paie() {
  const [pid, setPid] = useState('') // période choisie (id) ; '' = la plus récente
  const [service, setService] = useState('')
  const [edition, setEdition] = useState(null) // bulletin dont on modifie les éléments variables
  const [message, setMessage] = useState('')
  const periodes = useApi('/paie/periodes/')
  const services = useApi('/services/')
  const periode = periodes.data?.find((p) => String(p.id) === pid) ?? periodes.data?.[0]
  // Bulletins de la période et du service choisis (annee=0 : liste vide tant qu'aucune période n'existe)
  const bulletins = useApi(`/paie/bulletins/?annee=${periode?.annee ?? 0}&mois=${periode?.mois ?? 0}&service=${service}`)
  if (!periodes.data || !bulletins.data) return <Etat erreur={periodes.erreur || bulletins.erreur} />

  const notifier = (m) => { setMessage(m); setTimeout(() => setMessage(''), 3500) }
  const rafraichir = () => { periodes.recharger(); bulletins.recharger() }
  // Étape de paie sur la période : preparer | calculer | valider (les erreurs de Django s'affichent)
  const etape = (nom, ok) => async () => {
    try { await api.post(`/paie/periodes/${periode.id}/${nom}/`); rafraichir(); notifier(ok) } catch (e) { notifier(e.message) }
  }
  // Ouvre la période du mois en cours
  const ouvrir = async () => {
    const t = new Date()
    try { await api.post('/paie/periodes/', { annee: t.getFullYear(), mois: t.getMonth() + 1 }); rafraichir() } catch (e) { notifier(e.message) }
  }
  // Enregistre les éléments variables d'un bulletin (PATCH)
  const sauver = async () => {
    try { await api.patch(`/paie/bulletins/${edition.id}/`, corpsDe(CHAMPS, edition)); setEdition(null); rafraichir(); notifier('Éléments mis à jour') } catch (e) { notifier(e.message) }
  }

  const cols = [
    { h: 'Matricule', k: 'matricule' }, { h: 'Nom et prénom', k: 'employe_nom' }, { h: 'Service', k: 'service' },
    { h: 'Salaire de base', render: (b) => fcfa(b.salaire_base) }, { h: 'Primes et indemnités', render: (b) => fcfa(b.primes) },
    { h: 'Heures sup.', render: (b) => `${b.heures_sup} h` }, { h: 'Statut de paie', render: (b) => <Badge>{b.statut}</Badge> },
    { h: 'Actions', render: (b) => (
      <div className="actions">
        {b.statut !== 'VALIDE' && <button className="link" onClick={() => setEdition(b)}>Modifier</button>}
        {b.statut !== 'BROUILLON' && <Link to={`/bulletins/${b.id}`}>Bulletin</Link>}
      </div>) },
  ]

  return (
    <>
      {/* Choix de la période et du service */}
      <div className="row">
        <div className="row">
          <select value={periode?.id ?? ''} onChange={(e) => setPid(e.target.value)}>
            {periodes.data.map((p) => <option key={p.id} value={p.id}>{String(p.mois).padStart(2, '0')}/{p.annee}</option>)}
          </select>
          <select value={service} onChange={(e) => setService(e.target.value)}>
            <option value="">Tous les services</option>
            {services.data?.map((s) => <option key={s.id} value={s.id}>{s.nom}</option>)}
          </select>
          {periode && <Badge>{periode.statut}</Badge>}
        </div>
        <small className="muted">Paramètres de calcul configurables dans l’admin · aucun taux légal figé</small>
      </div>

      {/* Les trois étapes : vérifier, calculer et générer, valider */}
      <div className="row" style={{ justifyContent: 'flex-start' }}>
        {periode ? <>
          <Btn tone="blue" onClick={etape('preparer', 'Éléments variables vérifiés')}>Vérifier les éléments variables</Btn>
          <Btn onClick={etape('calculer', 'Rémunérations calculées, bulletins générés')}>Calculer et générer les bulletins</Btn>
          <Btn tone="ok" onClick={etape('valider', 'Bulletins validés')}>Valider les bulletins</Btn>
        </> : <Btn onClick={ouvrir}>Ouvrir la période du mois</Btn>}
      </div>

      <Table cols={cols} rows={bulletins.data} />

      {edition && <Modal titre={`Éléments variables · ${edition.employe_nom}`} onClose={() => setEdition(null)}>
        <Formulaire champs={CHAMPS} valeurs={edition} setValeurs={setEdition} onSubmit={sauver} />
      </Modal>}
      {message && <div className="toast">{message}</div>}
    </>
  )
}
