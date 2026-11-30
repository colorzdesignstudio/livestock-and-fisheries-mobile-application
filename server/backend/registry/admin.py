from django.contrib import admin
from .models import *
for model in [Province,District,AgriculturalBlock,AgriculturalCamp,Constituency,Ward,VeterinaryCamp,Chief,
              FieldAttribute,ReferenceCategory,ReferenceValue,OfficerProfile,OfficerRole,OfficerAssignment,
              RoleRequest,Farmer,Farm,Livestock,FarmerConsent,StatusEvent,FieldChange,DuplicateCase,
              OtpChallenge,SyncBatch,SyncResult,AuditLog]:
    admin.site.register(model)
