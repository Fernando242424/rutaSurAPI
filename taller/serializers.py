import re
from decimal import Decimal
from rest_framework import serializers
from .models import Cliente, CategoriaServicio, Vehiculo, OrdenTrabajo


class ClienteSerializer(serializers.ModelSerializer):
    class Meta:
        model = Cliente
        fields = ["id", "rut", "nombre", "correo", "telefono"]

    def validate_rut(self, value):
        rut_limpio = value.strip().upper()
        if not rut_limpio or " " in rut_limpio or "-" not in rut_limpio:
            raise serializers.ValidationError(
                "El RUT debe tener formato válido sin espacios y con guion verificador (ej: 12345678-K)."
            )
        cuerpo, dv = rut_limpio.rsplit("-", 1)
        cuerpo_sin_puntos = cuerpo.replace(".", "")

        if not cuerpo_sin_puntos.isdigit() or not re.match(r"^[0-9K]$", dv):
            raise serializers.ValidationError(
                "El RUT contiene caracteres inválidos en el cuerpo o en el dígito verificador."
            )
        rut_normalizado = f"{cuerpo_sin_puntos}-{dv}"

        qs = Cliente.objects.filter(rut=rut_normalizado)
        if self.instance:
            qs = qs.exclude(pk=self.instance.pk)
        if qs.exists():
            raise serializers.ValidationError("Ya existe un cliente con este RUT.")
        return rut_normalizado


class CategoriaServicioSerializer(serializers.ModelSerializer):
    class Meta:
        model = CategoriaServicio
        fields = ["id", "nombre", "descripcion", "activa"]


class VehiculoSerializer(serializers.ModelSerializer):
    propietario_nombre = serializers.CharField(
        source="propietario.nombre", read_only=True
    )

    class Meta:
        model = Vehiculo
        fields = [
            "id",
            "patente",
            "marca",
            "modelo",
            "anio",
            "propietario",
            "propietario_nombre",
        ]

    def validate_anio(self, value):
        if value < 1960 or value > 2027:
            raise serializers.ValidationError(
                "El año del vehículo debe estar comprendido entre 1960 y 2027."
            )
        return value

    def validate_patente(self, value):
        patente_normalizada = value.strip().upper()
        if not patente_normalizada.isalnum() or len(patente_normalizada) < 6:
            raise serializers.ValidationError(
                "La patente debe contener al menos 6 caracteres alfanuméricos sin espacios ni símbolos."
            )
        qs = Vehiculo.objects.filter(patente=patente_normalizada)
        if self.instance:
            qs = qs.exclude(pk=self.instance.pk)
        if qs.exists():
            raise serializers.ValidationError("Ya existe un vehículo con esta patente.")
        return patente_normalizada


class OrdenTrabajoSerializer(serializers.ModelSerializer):
    vehiculo_patente = serializers.CharField(
        source="vehiculo.patente", read_only=True
    )
    categoria_nombre = serializers.CharField(
        source="categoria.nombre", read_only=True
    )

    class Meta:
        model = OrdenTrabajo
        fields = [
            "id",
            "folio",
            "vehiculo",
            "vehiculo_patente",
            "categoria",
            "categoria_nombre",
            "diagnostico",
            "costo_total",
            "estado",
            "fecha_creacion",
        ]
        read_only_fields = ["fecha_creacion"]

    def validate_costo_total(self, value):
        if value <= Decimal("0"):
            raise serializers.ValidationError(
                "El costo_total debe ser estrictamente mayor a 0."
            )
        return value

    def validate(self, attrs):
        categoria = attrs.get(
            "categoria", self.instance.categoria if self.instance else None)
        estado = attrs.get(
            "estado", self.instance.estado if self.instance else None)
        diagnostico = attrs.get(
            "diagnostico", self.instance.diagnostico if self.instance else "")

        if categoria is not None and not categoria.activa:
            raise serializers.ValidationError(
                {"categoria": "No se puede crear ni actualizar una orden asociada a una categoría inactiva."}
            )

        if estado == "FINALIZADA":
            diagnostico_limpio = (diagnostico or "").strip()
            if len(diagnostico_limpio) < 15:
                raise serializers.ValidationError(
                    {"diagnostico": "Para marcar la orden como FINALIZADA, el diagnóstico debe tener al menos 15 caracteres."}
                )

        return attrs