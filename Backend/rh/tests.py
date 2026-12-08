from django.test import SimpleTestCase
from django.urls import reverse, resolve
from .views import HealthView, DashboardView

class ApiRoutingTests(SimpleTestCase):
    def test_health_route_resolves(self):
        self.assertEqual(resolve("/api/health/").func.view_class, HealthView)
    def test_dashboard_route_resolves(self):
        self.assertEqual(resolve("/api/dashboard/").func.view_class, DashboardView)
