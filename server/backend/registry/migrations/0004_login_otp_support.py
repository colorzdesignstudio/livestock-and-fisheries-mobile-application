# Generated for login OTP support.
from django.conf import settings
from django.db import migrations, models
import django.db.models.deletion


class Migration(migrations.Migration):

    dependencies = [
        migrations.swappable_dependency(settings.AUTH_USER_MODEL),
        ("registry", "0003_alter_farmer_phone"),
    ]

    operations = [
        migrations.AddField(
            model_name="otpchallenge",
            name="user",
            field=models.ForeignKey(
                blank=True,
                null=True,
                on_delete=django.db.models.deletion.CASCADE,
                related_name="otp_challenges",
                to=settings.AUTH_USER_MODEL,
            ),
        ),
        migrations.AddField(
            model_name="otpchallenge",
            name="purpose",
            field=models.CharField(
                choices=[("login", "Login")],
                default="login",
                max_length=20,
            ),
        ),
        migrations.AddField(
            model_name="otpchallenge",
            name="login_mode",
            field=models.CharField(
                choices=[("session", "Session"), ("jwt", "JWT")],
                default="session",
                max_length=20,
            ),
        ),
        migrations.AddField(
            model_name="otpchallenge",
            name="verified_at",
            field=models.DateTimeField(blank=True, null=True),
        ),
    ]
