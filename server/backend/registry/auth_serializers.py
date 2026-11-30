from rest_framework_simplejwt.serializers import (
    TokenObtainPairSerializer
)

from .auth_profile import build_user_profile


class CustomTokenObtainPairSerializer(TokenObtainPairSerializer):

    def validate(self, attrs):
        data = super().validate(attrs)

        data["user"] = build_user_profile(self.user)

        return data