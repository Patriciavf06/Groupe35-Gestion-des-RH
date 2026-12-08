import { useState } from 'react'
import { useNavigate } from 'react-router-dom'
import { useAuth } from '../context.jsx'
import { MENUS } from '../data.js'
import { Btn, Logo } from '../components/ui.jsx'

// Page 1 – Connexion : envoie l'e-mail et le mot de passe à Django (POST /api/auth/login/)
export default function Login() {
  const [email, setEmail] = useState('')
  const [mdp, setMdp] = useState('')
  const [erreur, setErreur] = useState('')
  const { login } = useAuth()
  const navigate = useNavigate()

  const envoyer = async (e) => {
    e.preventDefault() // empêche le rechargement de la page
    setErreur('')
    try {
      const u = await login(email, mdp) // l'API renvoie le profil, dont le rôle
      navigate(MENUS[u.role]?.[0]?.[0] ?? '/') // accueil propre à chaque rôle
    } catch (err) {
      setErreur(err.message) // ex. « Adresse e-mail ou mot de passe invalide. »
    }
  }

  return (
    <div className="login">
      <section className="brand">
        <Logo size={160} />
        <h2>La gestion RH de votre PME, simplifiée.</h2>
        <p>Recrutement · Paie · Droit du travail · Pilotage</p>
      </section>
      <form onSubmit={envoyer}>
        <h1>Connexion</h1>
        <p className="muted">Accédez à votre espace Rh_management</p>
        <label className="field">Adresse e-mail
          <input type="email" placeholder="prenom.nom@entreprise.cm" value={email} onChange={(e) => setEmail(e.target.value)} />
        </label>
        <label className="field">Mot de passe
          <input type="password" placeholder="••••••••" value={mdp} onChange={(e) => setMdp(e.target.value)} />
        </label>
        {erreur && <small className="erreur">{erreur}</small>}
        <a href="#oubli">Mot de passe oublié ?</a>
        <Btn>Se connecter</Btn>
        <small className="muted">Démo (mot de passe demo1234) : aicha.ngono@horizon.cm (RH), joel.fouda@horizon.cm (chef), serge.nkoulou@horizon.cm (employé)</small>
      </form>
    </div>
  )
}
