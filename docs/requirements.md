# Product Requirements Document
## Multi-Vendor Food Delivery App - Janakpur MVP

### Target Market
- **City**: Janakpur (single city MVP)
- **Launch Date**: Q2 2026 (10-week development timeline)
- **Target Users**: Local residents, restaurant owners, delivery partners

---

## Applications

### 1. Customer App (Android/iOS)
**Purpose**: Browse restaurants, order food, track delivery

**Key Features**:
- Phone-based authentication (OTP)
- Restaurant browsing with filters
- Menu viewing and cart management
- Order placement and tracking
- Order history and reordering
- Profile management

### 2. Vendor App (Android/iOS)
**Purpose**: Manage restaurant operations and orders

**Key Features**:
- Vendor registration and approval
- Menu management (CRUD operations)
- Order acceptance/rejection
- Real-time order notifications
- Earnings dashboard
- Availability toggle

### 3. Delivery Partner App (Android/iOS)
**Purpose**: Accept and fulfill delivery orders

**Key Features**:
- Partner registration
- Order assignment (auto + manual)
- Navigation and route optimization
- Live location tracking
- Earnings tracking
- Delivery history

### 4. Admin Panel (Web)
**Purpose**: Platform management and monitoring

**Key Features**:
- Vendor approval workflow
- Order monitoring dashboard
- Manual driver assignment
- Banner and offer management
- Reports and analytics
- Commission management

---

## Business Model

### Monetization
- **Commission-based**: Platform takes percentage from each order
- **Default Commission Rate**: 15% (configurable per vendor)
- **Delivery Fee**: Charged to customer, split between platform and rider

### Payment Methods
- **Phase 1 (MVP)**: Cash on Delivery (COD) only
- **Phase 2**: eSewa and Khalti integration

---

## MVP Feature Scope

### ✅ Included Features
- User authentication (OTP-based)
- Restaurant listing and search
- Menu browsing and cart
- Order placement and tracking
- Real-time order status updates
- Live delivery tracking
- Push notifications
- Commission calculation
- Weekly vendor payouts
- Basic analytics and reports

### ❌ Excluded Features (Post-MVP)
- Subscription plans
- Multi-city support
- AI-powered recommendations
- Advanced analytics
- Loyalty programs
- In-app chat
- Restaurant ratings (reviews only)
- Scheduled orders
- Group orders

---

## User Roles & Permissions

| Role | Permissions |
|------|-------------|
| **Customer** | Browse, order, track, review |
| **Vendor** | Manage menu, accept orders, view earnings |
| **Delivery Partner** | Accept deliveries, update status, navigate |
| **Admin** | Full platform access, vendor approval, manual assignment |

---

## Order Status Flow

```
PLACED → ACCEPTED → PREPARING → PICKED → ON_THE_WAY → DELIVERED
                                    ↓
                              CANCELLED
```

**Timeouts**:
- Vendor must accept within 5 minutes (auto-cancel if not)
- Driver must accept within 2 minutes (reassign if not)

---

## Technical Constraints

- Minimum Android version: 5.0 (API 21)
- Minimum iOS version: 12.0
- Location permissions required for delivery tracking
- Internet connection required (no offline mode in MVP)

---

## Success Metrics

### Launch Targets (First Month)
- 20+ active restaurants
- 50+ delivery partners
- 500+ orders
- 4.0+ average rating

### Performance Targets
- App load time < 3 seconds
- Order placement < 2 seconds
- 99% uptime
- < 1% failed deliveries

---

## Acceptance Criteria

### Customer App
- [ ] User can register with phone number
- [ ] User can browse restaurants by category
- [ ] User can search restaurants by name
- [ ] User can add items to cart
- [ ] User can place order with COD
- [ ] User can track order in real-time
- [ ] User can view order history
- [ ] User can reorder from history
- [ ] User receives push notifications for order updates

### Vendor App
- [ ] Vendor can register with business details
- [ ] Vendor receives notification when order is placed
- [ ] Vendor can accept/reject orders
- [ ] Vendor can mark order as preparing/ready
- [ ] Vendor can add/edit/delete menu items
- [ ] Vendor can toggle restaurant availability
- [ ] Vendor can view daily/weekly earnings

### Delivery Partner App
- [ ] Partner can register with vehicle details
- [ ] Partner receives order assignment notifications
- [ ] Partner can accept/reject assignments
- [ ] Partner can view pickup and delivery locations
- [ ] Partner can navigate to locations
- [ ] Partner location updates every 10 seconds
- [ ] Partner can mark order as picked/delivered
- [ ] Partner can view earnings

### Admin Panel
- [ ] Admin can approve/reject vendor registrations
- [ ] Admin can view all orders in real-time
- [ ] Admin can manually assign drivers
- [ ] Admin can create banners and offers
- [ ] Admin can generate revenue reports
- [ ] Admin can export data to CSV

---

## Risk Assessment

| Risk | Impact | Mitigation |
|------|--------|------------|
| Low driver availability | High | Manual assignment fallback, incentives |
| Payment gateway delays | Medium | Start verification early, COD as fallback |
| GPS accuracy issues | Medium | Manual location correction option |
| Firebase costs | Medium | Implement pagination, optimize queries |
| Restaurant onboarding | High | Dedicated onboarding team, incentives |

---

## Next Steps

1. ✅ Requirements approved
2. → Create user flow diagrams
3. → Define detailed acceptance criteria
4. → Begin UI design and development
