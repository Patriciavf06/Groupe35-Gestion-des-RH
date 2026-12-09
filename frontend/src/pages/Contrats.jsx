import { useState } from 'react'
import { api, useApi } from '../api.js'
import { Btn, Etat, Formulaire, Modal, Table, corpsDe, dateFr, fcfa } from '../components/ui.jsx'

// Page 7 – Contrats et affectations (/api/contrats/ et /api/affectations/)
export default function Contrats() {
  const contrats = useApi('/contrats/')
  const affectations = useApi('/affectations/')
  const employes = useApi('/employes/') // options des formulaires
  const services = useApi('/services/')
  const [edition, setEdition] = useState(null) // { cle: 'contrats' | 'affectations', valeurs }
  const [message, setMessage] = useState('')
  if (!contrats.data || !affectations.data) return <Etat erreur={contrats.erreur || affectations.erreur} />

  const opEmployes = (employes.data ?? []).map((e) => [e.id, `${e.nom_complet} (${e.matricule})`])
  // Un formulaire par section : champs, chemin de l'API et rechargement associé
  const CONFIG = {
    contrats: { titre: 'contrat', chemin: '/contrats/', rafraichir: contrats.recharger, champs: [
      { k: 'employe', label: 'Employé', type: 'select', options: opEmployes },
      { k: 'type', label: 'Type de contrat', type: 'select', options: [['CDI', 'CDI'], ['CDD', 'CDD'], ['STAGE', 'Stage']] },
      { k: 'reference', label: 'Référence' }, { k: 'date_debut', label: 'Date de début', type: 'date' },
      { k: 'date_fin', label: 'Date de fin', type: 'date' }, { k: 'salaire_base', label: 'Salaire de base (FCFA)', type: 'number' }] },
    affectations: { titre: 'affectation', chemin: '/affectations/', rafraichir: affectations.recharger, champs: [
      { k: 'employe', label: 'Employé', type: 'select', options: opEmployes },
      { k: 'service', label: 'Service', type: 'select', options: (services.data ?? []).map((s) => [s.id, s.nom]) },
      { k: 'date_affectation', label: 'Date d’affectation', type: 'date' }] },
  }
  const conf = edition && CONFIG[edition.cle]

  // Ajout (POST) ou modification (PATCH) selon la présence d'un id
  const sauver = async () => {
    const { valeurs } = edition
    const corps = corpsDe(conf.champs, valeurs)
    try {
      await (valeurs.id ? api.patch(`${conf.chemin}${valeurs.id}/`, corps) : api.post(conf.chemin, corps))
      conf.rafraichir(); setEdition(null); setMessage('Enregistré'); setTimeout(() => setMessage(''), 3000)
    } catch (e) { setMessage(e.message) }
  }
  const modifier = (cle) => ({ h: 'Actions', render: (l) => <button className="link" onClick={() => setEdition({ cle, valeurs: l })}>Consulter · Modifier</button> })

  return (
    <>
      {/* A. Contrats */}
      <div className="row"><h3 style={{ margin: 0 }}>A. Contrats</h3><Btn onClick={() => setEdition({ cle: 'contrats', valeurs: {} })}>+ Ajouter un contrat</Btn></div>
      <Table rows={contrats.data} cols={[
        { h: 'Employé', k: 'employe_nom' }, { h: 'Type', k: 'type' }, { h: 'Référence', k: 'reference' },
        { h: 'Début', render: (c) => dateFr(c.date_debut) }, { h: 'Fin', render: (c) => dateFr(c.date_fin) },
        { h: 'Salaire de base', render: (c) => fcfa(c.salaire_base) },
        { h: 'Document', render: (c) => (c.document ? <a href={c.document} target="_blank" rel="noreferrer">Ouvrir</a> : '—') },
        modifier('contrats')]} />

      {/* B. Affectations (V1 : services uniquement) */}
      <div className="row"><h3 style={{ margin: 0 }}>B. Affectations</h3><Btn onClick={() => setEdition({ cle: 'affectations', valeurs: {} })}>+ Nouvelle affectation</Btn></div>
      <Table rows={affectations.data} cols={[
        { h: 'Nom de l’employé', k: 'employe_nom' }, { h: 'Matricule', k: 'matricule' }, { h: 'Service actuel', k: 'service_nom' },
        { h: 'Date d’affectation', render: (a) => dateFr(a.date_affectation) }, modifier('affectations')]} />
      <small className="muted">Dans la V1, les affectations concernent uniquement les services, pas les postes de travail.</small>

      {edition && <Modal titre={edition.valeurs.id ? `Modifier le ${conf.titre}` : `Ajouter : ${conf.titre}`} onClose={() => setEdition(null)}>
        <Formulaire champs={conf.champs} valeurs={edition.valeurs} setValeurs={(v) => setEdition({ ...edition, valeurs: v })} onSubmit={sauver} />
      </Modal>}
      {message && <div className="toast">{message}</div>}
    </>
  )
}
