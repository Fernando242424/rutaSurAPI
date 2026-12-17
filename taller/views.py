from django.db.models import ProtectedError
from rest_framework import status, viewsets
from rest_framework.response import Response
from .models import Cliente, CategoriaServicio, Vehiculo, OrdenTrabajo
from .serializers import (ClienteSerializer, CategoriaServicioSerializer,
                        VehiculoSerializer, OrdenTrabajoSerializer)

class ProtegidoMixin:
    def destroy(self, request, *args, **kwargs):
        try:
            return super().destroy(request, *args, **kwargs)
        except ProtectedError:
            return Response(
                {"detail": "No se puede eliminar: tiene órdenes de trabajo asociadas."},
                status=status.HTTP_400_BAD_REQUEST)


class ClienteViewSet(ProtegidoMixin, viewsets.ModelViewSet):
    queryset = Cliente.objects.all().order_by('id')
    serializer_class = ClienteSerializer


class CategoriaServicioViewSet(ProtegidoMixin, viewsets.ModelViewSet):
    serializer_class = CategoriaServicioSerializer

    def get_queryset(self):
        qs = CategoriaServicio.objects.all().order_by('id')
        activa = self.request.query_params.get('activa')
        if activa is not None:
            qs = qs.filter(activa=activa.lower() in ('true', '1', 'si', 'sí'))
        return qs


class VehiculoViewSet(ProtegidoMixin, viewsets.ModelViewSet):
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