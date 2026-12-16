from rest_framework import viewsets

from .models import Cliente, CategoriaServicio, Vehiculo, OrdenTrabajo
from .serializers import (ClienteSerializer, CategoriaServicioSerializer,
                        VehiculoSerializer, OrdenTrabajoSerializer)

class ClienteViewSet(viewsets.ModelViewSet):
    queryset = Cliente.objects.all().order_by('id')
    serializer_class = ClienteSerializer

class CategoriaServicioViewSet(viewsets.ModelViewSet):
    serializer_class = CategoriaServicioSerializer
    def get_queryset(self):
        qs = CategoriaServicio.objects.all().order_by('id')
        activa = self.request.query_params.get('activa') 
        if activa is not None:
            qs = qs.filter(activa=activa.lower() in ('true', '1', 'si', 'sí'))
        return qs

class VehiculoViewSet(viewsets.ModelViewSet):
    queryset = Vehiculo.objects.select_related('propietario').order_by('id')
    serializer_class = VehiculoSerializer

class OrdenTrabajoViewSet(viewsets.ModelViewSet):
    serializer_class = OrdenTrabajoSerializer
    def get_queryset(self):
        qs = OrdenTrabajo.objects.select_related('vehiculo', 'categoria').order_by('id')
        estado = self.request.query_params.get('estado')
        if estado:
            qs = qs.filter(estado=estado.upper())
        return qs
