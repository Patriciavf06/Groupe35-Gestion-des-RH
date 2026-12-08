from rest_framework.permissions import BasePermission

class RolePermission(BasePermission):
    """Autorisation métier appliquée côté serveur, indépendamment de l'interface."""
    def has_permission(self, request, view):
        user = request.user
        if not getattr(user, "is_authenticated", False):
            return False
        if request.method in ("GET", "HEAD", "OPTIONS"):
            return True
        role = getattr(user, "role", "")
        resource = getattr(view, "resource", "")
        action = getattr(view, "action", "")
        if role in {"Administrateur", "Responsable RH"}:
            return True
        # Un chef de service exprime les besoins de son service et traite les demandes de son équipe.
        if role == "Chef de service":
            return (resource == "besoins" and action in {"create", "update", "partial_update"}) or (resource in {"permissions", "heures-sup"} and action == "decide")
        # Un employé peut déposer ses demandes et déclarer ses heures supplémentaires.
        if role == "Employé":
            return (resource == "permissions" and action == "create") or (resource == "heures-sup" and action == "create")
        # Un candidat peut déposer une candidature.
        if role == "Candidat":
            return resource == "candidatures" and action == "create"
        return False
