from rest_framework.routers import DefaultRouter
from . import views

router = DefaultRouter()
router.register('clientes', views.ClienteViewSet, basename='cliente')
router.register('categorias', views.CategoriaServicioViewSet, basename='categoria')
router.register('vehiculos', views.VehiculoViewSet, basename='vehiculo')
router.register('ordenes', views.OrdenTrabajoViewSet, basename='orden')

urlpatterns = router.urls
