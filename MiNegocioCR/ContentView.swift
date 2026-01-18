//
//  ContentView.swift
//  MiNegocioCR
//
//  Created by John Benjamín Castro Sanabria on 17/1/26.
//

import SwiftUI

// MARK: - Modelos
struct Client: Identifiable, Hashable {
    let id: UUID = UUID()
    var name: String
    var phone: String
    var email: String
    var address: String
}

struct Expense: Identifiable, Hashable {
    let id: UUID = UUID()
    var title: String
    var amount: Double
    var date: Date
    var category: String
}

enum SaleStatus: String, CaseIterable, Identifiable, Hashable {
    case pagada = "Pagada"
    case pendiente = "Pendiente"
    case anulada = "Anulada"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .pagada: return .green
        case .pendiente: return .orange
        case .anulada: return .red
        }
    }
}

struct Sale: Identifiable, Hashable {
    let id: UUID = UUID()
    var clientName: String
    var total: Double
    var date: Date
    var status: SaleStatus
}

struct MonthlyPoint: Identifiable, Hashable {
    let id: UUID = UUID()
    var label: String
    var value: Double
}

struct Product: Identifiable, Hashable {
    let id: UUID = UUID()
    var name: String
    var stock: Int
    var unitCost: Double
    var unitPrice: Double
    var category: String
}

// MARK: - Mock Data
enum MockData {
    static let clients: [Client] = [
        Client(name: "María López",   phone: "8888-1234", email: "maria@example.com",  address: "San José"),
        Client(name: "Carlos Jiménez", phone: "8877-5678", email: "carlos@example.com", address: "Heredia"),
        Client(name: "Ana Rodríguez",  phone: "8899-9012", email: "ana@example.com",    address: "Cartago"),
        Client(name: "Luis Fernández", phone: "8765-4321", email: "luis@example.com",   address: "Alajuela"),
        Client(name: "Sofía Gómez",    phone: "8855-6789", email: "sofia@example.com",  address: "Puntarenas")
    ]

    static let expenses: [Expense] = [
        Expense(title: "Renta del local", amount: 250_000, date: Date(), category: "Fijo"),
        Expense(title: "Servicios públicos", amount: 85_000, date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, category: "Servicios"),
        Expense(title: "Inventario", amount: 300_000, date: Calendar.current.date(byAdding: .day, value: -6, to: Date())!, category: "Operativo"),
        Expense(title: "Publicidad", amount: 45_000, date: Calendar.current.date(byAdding: .day, value: -10, to: Date())!, category: "Marketing")
    ]

    static let sales: [Sale] = [
        Sale(clientName: "María López", total: 350_000, date: Date(), status: .pagada),
        Sale(clientName: "Carlos Jiménez", total: 220_000, date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!, status: .pendiente),
        Sale(clientName: "Ana Rodríguez", total: 180_000, date: Calendar.current.date(byAdding: .day, value: -3, to: Date())!, status: .pagada),
        Sale(clientName: "Luis Fernández", total: 90_000, date: Calendar.current.date(byAdding: .day, value: -4, to: Date())!, status: .anulada),
        Sale(clientName: "Sofía Gómez", total: 150_000, date: Calendar.current.date(byAdding: .day, value: -6, to: Date())!, status: .pagada),
        Sale(clientName: "Juan Pérez", total: 120_000, date: Calendar.current.date(byAdding: .day, value: -8, to: Date())!, status: .pagada),
        Sale(clientName: "Empresa XYZ", total: 200_000, date: Calendar.current.date(byAdding: .day, value: -10, to: Date())!, status: .pendiente),
        Sale(clientName: "Oficina ABC", total: 140_000, date: Calendar.current.date(byAdding: .day, value: -12, to: Date())!, status: .pagada)
    ]

    static let products: [Product] = [
        Product(name: "Café 250g", stock: 12, unitCost: 2_500, unitPrice: 3_900, category: "Bebidas"),
        Product(name: "Té verde", stock: 4, unitCost: 1_200, unitPrice: 2_200, category: "Bebidas"),
        Product(name: "Azúcar 1kg", stock: 0, unitCost: 900, unitPrice: 1_500, category: "Abarrotes"),
        Product(name: "Galletas choco", stock: 8, unitCost: 700, unitPrice: 1_200, category: "Snacks"),
        Product(name: "Leche entera 1L", stock: 3, unitCost: 600, unitPrice: 950, category: "Lácteos")
    ]

    static var totalSales: Double { sales.reduce(0) { $0 + $1.total } }
    static var totalExpenses: Double { expenses.reduce(0) { $0 + $1.amount } }
    static var clientCount: Int { clients.count }

    static let salesTrend: [Double] = [140_000, 200_000, 120_000, 150_000, 90_000, 180_000, 220_000, 350_000]

    static let monthlySales: [MonthlyPoint] = [
        .init(label: "Jul", value: 820_000),
        .init(label: "Ago", value: 910_000),
        .init(label: "Sep", value: 760_000),
        .init(label: "Oct", value: 1_050_000),
        .init(label: "Nov", value: 990_000),
        .init(label: "Dic", value: 1_200_000)
    ]

    static var inventoryValue: Double { products.reduce(0) { $0 + Double($1.stock) * $1.unitCost } }
    static var productsCount: Int { products.count }
    static var lowStockCount: Int { products.filter { $0.stock > 0 && $0.stock <= 5 }.count }
    static var outOfStockCount: Int { products.filter { $0.stock == 0 }.count }
}

// MARK: - Estilo
extension Color {
    static let appPrimary = Color.blue
    static let appBackground = Color(.systemGroupedBackground)
}

// MARK: - Root
struct ContentView: View {
    var body: some View {
        NavigationStack {
            TabView {
                DashboardView()
                    .tabItem { Label("Inicio", systemImage: "house.fill") }

                SalesView(sales: MockData.sales)
                    .tabItem { Label("Ventas", systemImage: "cart.fill") }

                ClientsView(clients: MockData.clients)
                    .tabItem { Label("Clientes", systemImage: "person.2.fill") }

                ExpensesView(expenses: MockData.expenses)
                    .tabItem { Label("Gastos", systemImage: "creditcard.fill") }

                InventoryView(products: MockData.products)
                    .tabItem { Label("Inventario", systemImage: "shippingbox.fill") }
            }
            .tint(.blue)
            .preferredColorScheme(.dark)
        }
    }
}

// MARK: - Dashboard
struct DashboardView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Encabezado de bienvenida
                HStack(alignment: .center, spacing: 12) {
                    ZStack {
                        Circle()
                            .fill(Color.appPrimary.opacity(0.15))
                        Image(systemName: "bolt.fill")
                            .foregroundStyle(Color.appPrimary)
                            .font(.title3)
                    }
                    .frame(width: 44, height: 44)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("¡Bienvenido!")
                            .font(.title3).bold()
                        Text("Resumen de tu negocio hoy")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    // Acción rápida
                    NavigationLink(value: "ventas") {
                        Label("Nueva venta", systemImage: "plus.circle.fill")
                            .font(.subheadline)
                            .labelStyle(.titleAndIcon)
                            .foregroundStyle(Color.appPrimary)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(Capsule().fill(Color.appPrimary.opacity(0.12)))
                    }
                    .buttonStyle(.plain)
                }

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)], spacing: 16) {
                    MetricCard(title: "Ventas", value: MockData.totalSales.formatted(.currency(code: "CRC")), icon: "chart.bar.fill")
                    MetricCard(title: "Gastos", value: MockData.totalExpenses.formatted(.currency(code: "CRC")), icon: "arrow.down.circle.fill")
                    MetricCard(title: "Clientes", value: "\(MockData.clientCount)", icon: "person.3.fill")
                    MetricCard(title: "Inventario", value: MockData.inventoryValue.formatted(.currency(code: "CRC")), icon: "shippingbox.fill")
                }
                .padding(.top, 4)

                // Acciones rápidas
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        QuickActionButton(title: "Registrar gasto", systemImage: "creditcard.fill", color: .orange)
                        QuickActionButton(title: "Agregar cliente", systemImage: "person.badge.plus", color: .green)
                        QuickActionButton(title: "Agregar producto", systemImage: "shippingbox.fill", color: .purple)
                        QuickActionButton(title: "Ver ventas", systemImage: "cart.fill", color: .blue)
                    }
                    .padding(.vertical, 2)
                }

                TrendCard(title: "Tendencia de ventas", data: MockData.salesTrend)
                    .overlay(alignment: .topTrailing) {
                        // Resumen mini KPI
                        VStack(alignment: .trailing, spacing: 4) {
                            Text("Hoy")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                            Text(MockData.sales.last?.total ?? 0, format: .currency(code: "CRC"))
                                .font(.headline)
                                .foregroundStyle(Color.appPrimary)
                        }
                        .padding(12)
                    }

                BarChartCard(title: "Ventas por mes", points: MockData.monthlySales)

                HighlightsCard()

                VStack(alignment: .leading, spacing: 8) {
                    Text("Resumen rápido")
                        .font(.headline)
                    Text("Prototipo tipo mockup para MiNegocioCR. Datos simulados, sin persistencia.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 8)
            }
            .padding()
        }
        .background(Color.appBackground)
        .navigationTitle("MiNegocioCR")
        .navigationBarTitleDisplayMode(.large)
    }
}

struct MetricCard: View {
    var title: String
    var value: String
    var icon: String
    var accentColor: Color = .appPrimary

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                ZStack {
                    Circle()
                        .fill(accentColor)
                    Image(systemName: icon)
                        .foregroundStyle(.white)
                        .font(.headline)
                }
                .frame(width: 36, height: 36)
                Spacer()
            }

            Text(title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.title2).bold()
                .foregroundStyle(Color.appPrimary)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(accentColor.opacity(0.12), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
    }
}

struct TrendCard: View {
    var title: String
    var data: [Double]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Últimos movimientos")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            SparklineView(data: data)
                .frame(height: 80)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.appPrimary.opacity(0.12), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
    }
}

struct SparklineView: View {
    var data: [Double]
    var lineColor: Color = .appPrimary
    var fillColor: Color = .appPrimary

    var body: some View {
        GeometryReader { proxy in
            let size = proxy.size
            let values = normalized(data)
            let stepX: CGFloat = values.count > 1 ? size.width / CGFloat(values.count - 1) : 0
            let points: [CGPoint] = values.enumerated().map { index, value in
                CGPoint(x: CGFloat(index) * stepX, y: size.height * (1 - CGFloat(value)))
            }

            ZStack {
                // Área bajo la línea
                Path { path in
                    guard let first = points.first else { return }
                    path.move(to: first)
                    for p in points.dropFirst() { path.addLine(to: p) }
                    path.addLine(to: CGPoint(x: size.width, y: size.height))
                    path.addLine(to: CGPoint(x: 0, y: size.height))
                    path.closeSubpath()
                }
                .fill(
                    LinearGradient(colors: [fillColor.opacity(0.25), fillColor.opacity(0.05)], startPoint: .top, endPoint: .bottom)
                )

                // Línea principal
                Path { path in
                    guard let first = points.first else { return }
                    path.move(to: first)
                    for p in points.dropFirst() { path.addLine(to: p) }
                }
                .stroke(lineColor, style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))

                // Punto final
                if let last = points.last {
                    Circle()
                        .fill(lineColor)
                        .frame(width: 6, height: 6)
                        .position(last)
                }
            }
        }
    }

    private func normalized(_ data: [Double]) -> [Double] {
        guard let min = data.min(), let max = data.max(), max - min != 0 else {
            return data.map { _ in 0.5 }
        }
        return data.map { ($0 - min) / (max - min) }
    }
}

struct BarChartCard: View {
    var title: String
    var points: [MonthlyPoint]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
                Text("Últimos 6 meses")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            BarChartView(points: points)
                .frame(height: 160)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.appPrimary.opacity(0.12), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
    }
}

struct BarChartView: View {
    var points: [MonthlyPoint]
    var barColor: Color = .appPrimary

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            GeometryReader { proxy in
                let size = proxy.size
                let maxValue = max(points.map(\.value).max() ?? 1, 1)
                let spacing: CGFloat = 12
                let count = points.count
                let barWidth = max(8, (size.width - spacing * CGFloat(max(count - 1, 0))) / CGFloat(max(count, 1)))

                ZStack(alignment: .bottomLeading) {
                    // Línea base
                    Rectangle()
                        .fill(Color.secondary.opacity(0.15))
                        .frame(height: 1)
                        .offset(y: -1)
                        .frame(maxHeight: .infinity, alignment: .bottom)

                    HStack(alignment: .bottom, spacing: spacing) {
                        ForEach(points) { point in
                            let ratio = CGFloat(point.value / maxValue)
                            RoundedRectangle(cornerRadius: 6)
                                .fill(barColor)
                                .frame(width: barWidth, height: max(4, size.height * ratio))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 6)
                                        .stroke(barColor.opacity(0.15), lineWidth: 1)
                                )
                                .accessibilityLabel("\(point.label): \(point.value.formatted(.currency(code: "CRC")))")
                                .accessibilityHint(Text(verbatim: "Valor de la barra"))
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                }
            }
            .frame(height: 120)

            HStack {
                ForEach(points) { point in
                    Text(point.label)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity)
                }
            }
        }
    }
}

// MARK: - Clientes
struct ClientsView: View {
    let clients: [Client]
    @State private var searchText: String = ""

    private var filteredClients: [Client] {
        let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return clients }
        return clients.filter { client in
            client.name.lowercased().contains(q) ||
            client.phone.replacingOccurrences(of: "-", with: "").contains(q.replacingOccurrences(of: "-", with: ""))
        }
    }

    var body: some View {
        List {
            ForEach(filteredClients) { client in
                NavigationLink {
                    ClientDetailView(client: client)
                } label: {
                    HStack(spacing: 12) {
                        AvatarView(name: client.name)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(client.name)
                                .font(.headline)
                            Text(client.phone)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .navigationTitle("Clientes")
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Buscar cliente")
    }
}

struct ClientDetailView: View {
    let client: Client
    @State private var showEditAlert = false

    var body: some View {
        List {
            Section("Información básica") {
                InfoRow(icon: "person.fill", title: "Nombre", value: client.name)
                InfoRow(icon: "phone.fill", title: "Teléfono", value: client.phone)
                InfoRow(icon: "envelope.fill", title: "Email", value: client.email)
                InfoRow(icon: "mappin.and.ellipse", title: "Dirección", value: client.address)
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .navigationTitle("Cliente")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Editar") { showEditAlert = true }
            }
        }
        .alert("Edición no disponible", isPresented: $showEditAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Esta es una vista de mockup.")
        }
    }
}

struct InfoRow: View {
    var icon: String
    var title: String
    var value: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.tint)
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.body)
            }
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

struct AvatarView: View {
    var name: String

    private var initials: String {
        let parts = name.split(separator: " ")
        let first = parts.first?.first
        let second = parts.dropFirst().first?.first
        if let f = first, let s = second { return String([f, s]) }
        if let f = first { return String(f) }
        return "?"
    }

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.appPrimary.opacity(0.9))
            Text(initials.uppercased())
                .font(.subheadline).bold()
                .foregroundStyle(.white)
        }
        .frame(width: 36, height: 36)
    }
}

// MARK: - Gastos
struct ExpensesView: View {
    let expenses: [Expense]
    @State private var selectedCategory: String = "Todos"

    private var categories: [String] {
        let set = Set(expenses.map { $0.category })
        return ["Todos"] + set.sorted()
    }

    private var filteredExpenses: [Expense] {
        let base = selectedCategory == "Todos" ? expenses : expenses.filter { $0.category == selectedCategory }
        return base.sorted(by: { $0.date > $1.date })
    }

    private var totalFiltered: Double {
        filteredExpenses.reduce(0) { $0 + $1.amount }
    }

    var body: some View {
        List {
            Section {
                Picker("Categoría", selection: $selectedCategory) {
                    ForEach(categories, id: \.self) { cat in
                        Text(cat).tag(cat)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section {
                ForEach(filteredExpenses, id: \.id) { expense in
                    HStack(alignment: .center) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(expense.title)
                                .font(.headline)
                            Text(expense.date, format: .dateTime.day().month().year())
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        Text(expense.amount, format: .currency(code: "CRC"))
                            .font(.headline)
                            .foregroundStyle(Color.appPrimary)
                    }
                    .padding(.vertical, 4)
                }
            } header: {
                HStack {
                    Text("Total")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(totalFiltered, format: .currency(code: "CRC"))
                        .font(.subheadline).bold()
                        .foregroundStyle(Color.appPrimary)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .navigationTitle("Gastos")
    }
}

// MARK: - Ventas
enum SalesFilter: String, CaseIterable, Identifiable {
    case todas = "Todas"
    case pagada = "Pagada"
    case pendiente = "Pendiente"
    case anulada = "Anulada"

    var id: String { rawValue }

    var status: SaleStatus? {
        switch self {
        case .todas: return nil
        case .pagada: return .pagada
        case .pendiente: return .pendiente
        case .anulada: return .anulada
        }
    }
}

struct SalesView: View {
    let sales: [Sale]
    @State private var filter: SalesFilter = .todas
    @State private var showNewSaleAlert = false

    private var filteredSales: [Sale] {
        let base: [Sale]
        if let status = filter.status {
            base = sales.filter { $0.status == status }
        } else {
            base = sales
        }
        return base.sorted(by: { $0.date > $1.date })
    }

    private var totalFiltered: Double {
        filteredSales.reduce(0) { $0 + $1.total }
    }

    var body: some View {
        List {
            Section {
                Picker("Estado", selection: $filter) {
                    ForEach(SalesFilter.allCases) { f in
                        Text(f.rawValue).tag(f)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section {
                ForEach(filteredSales) { sale in
                    HStack(alignment: .center, spacing: 12) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(sale.clientName)
                                .font(.headline)
                            Text(sale.date, format: .dateTime.day().month().year())
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        Spacer()
                        VStack(alignment: .trailing, spacing: 6) {
                            Text(sale.total, format: .currency(code: "CRC"))
                                .font(.headline)
                                .foregroundStyle(Color.appPrimary)
                            StatusBadge(status: sale.status)
                        }
                    }
                    .padding(.vertical, 4)
                }
            } header: {
                HStack {
                    Text("Total")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(totalFiltered, format: .currency(code: "CRC"))
                        .font(.subheadline).bold()
                        .foregroundStyle(Color.appPrimary)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .navigationTitle("Ventas")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Nueva") { showNewSaleAlert = true }
            }
        }
        .alert("Función no disponible", isPresented: $showNewSaleAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Esta es una vista de mockup.")
        }
    }
}

struct StatusBadge: View {
    var status: SaleStatus

    var body: some View {
        Text(status.rawValue)
            .font(.caption2)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(
                Capsule().fill(status.color.opacity(0.15))
            )
            .foregroundStyle(status.color)
    }
}

// MARK: - Inventario
enum InventoryFilter: String, CaseIterable, Identifiable {
    case todos = "Todos"
    case bajoStock = "Bajo stock"
    case sinStock = "Sin stock"

    var id: String { rawValue }
}

struct InventoryView: View {
    let products: [Product]
    @State private var searchText: String = ""
    @State private var filter: InventoryFilter = .todos

    private var filteredProducts: [Product] {
        let base: [Product]
        switch filter {
        case .todos:
            base = products
        case .bajoStock:
            base = products.filter { $0.stock > 0 && $0.stock <= 5 }
        case .sinStock:
            base = products.filter { $0.stock == 0 }
        }
        let q = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return base }
        return base.filter { $0.name.lowercased().contains(q) || $0.category.lowercased().contains(q) }
    }

    private var totalFilteredValue: Double {
        filteredProducts.reduce(0) { $0 + Double($1.stock) * $1.unitCost }
    }

    var body: some View {
        List {
            Section {
                Picker("Filtro", selection: $filter) {
                    ForEach(InventoryFilter.allCases) { f in
                        Text(f.rawValue).tag(f)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section {
                ForEach(filteredProducts) { product in
                    NavigationLink {
                        ProductDetailView(product: product)
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "shippingbox.fill")
                                .foregroundStyle(Color.appPrimary)
                                .frame(width: 24)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(product.name)
                                    .font(.headline)
                                Text("Stock: \(product.stock) • Costo: \(product.unitCost, format: .currency(code: "CRC"))")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            VStack(alignment: .trailing, spacing: 6) {
                                Text(product.unitPrice, format: .currency(code: "CRC"))
                                    .font(.headline)
                                    .foregroundStyle(Color.appPrimary)
                                StockBadge(stock: product.stock)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            } header: {
                HStack {
                    Text("Valor inventario (filtrado)")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(totalFilteredValue, format: .currency(code: "CRC"))
                        .font(.subheadline).bold()
                        .foregroundStyle(Color.appPrimary)
                }
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .navigationTitle("Inventario")
        .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Buscar producto")
    }
}

struct ProductDetailView: View {
    let product: Product
    @State private var showEditAlert = false

    private var inventoryValue: Double { Double(product.stock) * product.unitCost }
    private var margin: Double { product.unitPrice - product.unitCost }

    var body: some View {
        List {
            Section("Información") {
                InfoRow(icon: "tag.fill", title: "Nombre", value: product.name)
                InfoRow(icon: "square.grid.2x2.fill", title: "Categoría", value: product.category)
            }

            Section("Precios") {
                InfoRow(icon: "coloncurrencysign.circle", title: "Costo unitario", value: product.unitCost.formatted(.currency(code: "CRC")))
                InfoRow(icon: "coloncurrencysign.circle.fill", title: "Precio unitario", value: product.unitPrice.formatted(.currency(code: "CRC")))
                InfoRow(icon: "arrow.up.right", title: "Margen", value: margin.formatted(.currency(code: "CRC")))
            }

            Section("Inventario") {
                InfoRow(icon: "cube.box.fill", title: "Stock", value: "\(product.stock)")
                InfoRow(icon: "shippingbox", title: "Valor en inventario", value: inventoryValue.formatted(.currency(code: "CRC")))
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .navigationTitle("Producto")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Editar") { showEditAlert = true }
            }
        }
        .alert("Edición no disponible", isPresented: $showEditAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text("Esta es una vista de mockup.")
        }
    }
}

struct StockBadge: View {
    var stock: Int

    private var text: String {
        if stock == 0 { return "Agotado" }
        if stock <= 5 { return "Bajo stock" }
        return "OK"
    }

    private var color: Color {
        if stock == 0 { return .red }
        if stock <= 5 { return .orange }
        return .green
    }

    var body: some View {
        Text(text)
            .font(.caption2)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(Capsule().fill(color.opacity(0.15)))
            .foregroundStyle(color)
    }
}

struct QuickActionButton: View {
    var title: String
    var systemImage: String
    var color: Color

    var body: some View {
        Button(action: {}) {
            HStack(spacing: 8) {
                Image(systemName: systemImage)
                    .foregroundStyle(.white)
                Text(title)
                    .foregroundStyle(.white)
                    .font(.subheadline).bold()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(
                Capsule().fill(color.gradient)
            )
        }
        .buttonStyle(.plain)
    }
}

struct HighlightsCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Destacados")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                Spacer()
            }
            VStack(spacing: 12) {
                HighlightRow(icon: "arrow.up.right.circle.fill", title: "Mejor venta reciente", value: MockData.sales.max(by: { $0.total < $1.total })?.total.formatted(.currency(code: "CRC")) ?? "—", tint: .green)
                HighlightRow(icon: "person.2.fill", title: "Clientes registrados", value: "\(MockData.clientCount)", tint: .blue)
                HighlightRow(icon: "shippingbox.fill", title: "Productos sin stock", value: "\(MockData.outOfStockCount)", tint: .red)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(.secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .stroke(Color.appPrimary.opacity(0.12), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.05), radius: 8, y: 4)
    }
}

struct HighlightRow: View {
    var icon: String
    var title: String
    var value: String
    var tint: Color

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle().fill(tint.opacity(0.15))
                Image(systemName: icon)
                    .foregroundStyle(tint)
            }
            .frame(width: 32, height: 32)

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.body).bold()
            }
            Spacer()
        }
    }
}

