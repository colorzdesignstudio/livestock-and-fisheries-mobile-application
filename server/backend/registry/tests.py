from django.test import TestCase
from django.urls import reverse
from django.contrib.auth import get_user_model
from rest_framework.test import APIClient
from .models import Farmer

class ContractSmokeTests(TestCase):
    def setUp(self):
        self.user=get_user_model().objects.create_user(username="test",password="test-pass-123")
        self.client=APIClient(); self.client.force_authenticate(self.user)
    def test_device_signin_is_pending(self):
        response=self.client.post("/api/farmers/auth/device/sign-in/",{},format="json")
        self.assertEqual(response.status_code,501)
        self.assertEqual(response.data["error"]["code"],"auth_pending")
    def test_lookup_requires_nrc_first(self):
        response=self.client.get("/api/farmers/lookup/?phone=0970000000")
        self.assertEqual(response.status_code,400)
        self.assertEqual(response.data["error"]["code"],"nrc_first")
