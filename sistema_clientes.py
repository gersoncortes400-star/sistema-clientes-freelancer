# SISTEMA DE GESTION DE CLIENTES FREELANCER
# Creado por: Gerson Cortes

clientes = ["Taqueria El Guero", "Gym FitZone", "Dentista Sonrisa", "Farmacia San Jose", "Barberia El Estilo"]
servicios = ["chatbot", "pagina web", "automatizacion", "chatbot", "pagina web"]
presupuestos = [3500, 8000, 6000, 2000, 5000]
pagado = [True, True, False, False, True]

def evaluar_presupuesto(presupuesto):
    if presupuesto >= 6000:
        return "PREMIUM"
    elif presupuesto >= 3000:
        return "ESTANDAR"
    else:
        return "BAJO"

def mostrar_cliente(nombre, servicio, presupuesto, estado_pago):
    categoria = evaluar_presupuesto(presupuesto)
    if estado_pago:
        pago = "PAGADO"
    else:
        pago = "PENDIENTE"
    print("----------------------------")
    print("Cliente:", nombre)
    print("Servicio:", servicio)
    print("Presupuesto:", presupuesto, "pesos")
    print("Categoria:", categoria)
    print("Pago:", pago)

print("================================")
print("  SISTEMA DE CLIENTES v1.0")
print("================================")

total_cobrado = 0
total_pendiente = 0
clientes_premium = 0

for i in range(5):
    mostrar_cliente(clientes[i], servicios[i], presupuestos[i], pagado[i])
    if pagado[i]:
        total_cobrado = total_cobrado + presupuestos[i]
    else:
        total_pendiente = total_pendiente + presupuestos[i]
    if evaluar_presupuesto(presupuestos[i]) == "PREMIUM":
        clientes_premium = clientes_premium + 1

print("================================")
print("Total cobrado:", total_cobrado, "pesos")
print("Total pendiente:", total_pendiente, "pesos")
print("Clientes premium:", clientes_premium)
print("================================")