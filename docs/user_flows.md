# User Flow Diagrams
## Multi-Vendor Food Delivery App

---

## 1. Customer Flow - Order Journey

```mermaid
flowchart TD
    Start([Customer Opens App]) --> Auth{Authenticated?}
    Auth -->|No| Login[Enter Phone Number]
    Login --> OTP[Enter OTP]
    OTP --> Home[Home Screen]
    Auth -->|Yes| Home
    
    Home --> Browse[Browse Restaurants]
    Browse --> Search{Search or Browse?}
    Search -->|Search| SearchBar[Enter Search Query]
    Search -->|Browse| Categories[Select Category]
    SearchBar --> RestaurantList[Restaurant List]
    Categories --> RestaurantList
    
    RestaurantList --> SelectRestaurant[Select Restaurant]
    SelectRestaurant --> MenuView[View Menu]
    MenuView --> AddToCart[Add Items to Cart]
    AddToCart --> MoreItems{Add More Items?}
    MoreItems -->|Yes| MenuView
    MoreItems -->|No| ViewCart[View Cart]
    
    ViewCart --> Checkout[Proceed to Checkout]
    Checkout --> Address[Select/Add Delivery Address]
    Address --> Payment[Select Payment Method - COD]
    Payment --> Review[Review Order]
    Review --> PlaceOrder[Place Order]
    
    PlaceOrder --> OrderPlaced[Order Placed]
    OrderPlaced --> Track[Track Order]
    Track --> Status{Order Status}
    Status -->|Accepted| Preparing[Restaurant Preparing]
    Status -->|Preparing| Ready[Order Ready]
    Status -->|Picked| OnTheWay[Driver On The Way]
    Status -->|Delivered| Complete[Order Complete]
    Status -->|Cancelled| Cancelled[Order Cancelled]
    
    Complete --> Rate[Rate Order]
    Rate --> End([End])
    Cancelled --> End
```

---

## 2. Vendor Flow - Order Management

```mermaid
flowchart TD
    Start([Vendor Opens App]) --> Auth{Approved?}
    Auth -->|No| Pending[Registration Pending]
    Pending --> Wait[Wait for Admin Approval]
    Wait --> End1([End])
    
    Auth -->|Yes| Dashboard[Dashboard]
    Dashboard --> Toggle{Restaurant Open?}
    Toggle -->|No| OpenShop[Toggle Availability ON]
    Toggle -->|Yes| WaitOrder[Wait for Orders]
    OpenShop --> WaitOrder
    
    WaitOrder --> Notification[New Order Notification]
    Notification --> ViewOrder[View Order Details]
    ViewOrder --> Decision{Accept Order?}
    
    Decision -->|No| Reject[Reject Order]
    Reject --> RejectReason[Enter Reason]
    RejectReason --> NotifyCustomer1[Notify Customer]
    NotifyCustomer1 --> WaitOrder
    
    Decision -->|Yes| Accept[Accept Order]
    Accept --> Prepare[Mark as Preparing]
    Prepare --> Cook[Prepare Food]
    Cook --> Ready[Mark as Ready]
    Ready --> WaitDriver[Wait for Driver Pickup]
    WaitDriver --> Picked[Driver Picked Up]
    Picked --> Complete[Order Delivered]
    Complete --> Earnings[Update Earnings]
    Earnings --> WaitOrder
    
    Dashboard --> ManageMenu[Manage Menu]
    ManageMenu --> MenuAction{Action?}
    MenuAction -->|Add| AddItem[Add New Item]
    MenuAction -->|Edit| EditItem[Edit Existing Item]
    MenuAction -->|Delete| DeleteItem[Delete Item]
    MenuAction -->|Toggle| ToggleItem[Toggle Availability]
    AddItem --> SaveMenu[Save Changes]
    EditItem --> SaveMenu
    DeleteItem --> SaveMenu
    ToggleItem --> SaveMenu
    SaveMenu --> Dashboard
```

---

## 3. Delivery Partner Flow

```mermaid
flowchart TD
    Start([Driver Opens App]) --> Auth{Logged In?}
    Auth -->|No| Login[Login with Phone]
    Login --> OTP[Enter OTP]
    OTP --> Dashboard
    Auth -->|Yes| Dashboard[Dashboard]
    
    Dashboard --> ToggleStatus{Available?}
    ToggleStatus -->|No| GoOnline[Toggle Online]
    ToggleStatus -->|Yes| WaitAssignment[Wait for Assignment]
    GoOnline --> WaitAssignment
    
    WaitAssignment --> Assignment[Order Assignment Notification]
    Assignment --> ViewDetails[View Order Details]
    ViewDetails --> CheckDistance{Distance OK?}
    
    CheckDistance -->|No| Reject[Reject Assignment]
    Reject --> WaitAssignment
    
    CheckDistance -->|Yes| Accept[Accept Assignment]
    Accept --> Navigate1[Navigate to Restaurant]
    Navigate1 --> Arrive1[Arrive at Restaurant]
    Arrive1 --> PickupOrder[Pick Up Order]
    PickupOrder --> MarkPicked[Mark as Picked]
    
    MarkPicked --> Navigate2[Navigate to Customer]
    Navigate2 --> UpdateLocation[Update Location Every 10s]
    UpdateLocation --> Arrive2{Arrived?}
    Arrive2 -->|No| UpdateLocation
    Arrive2 -->|Yes| ContactCustomer[Contact Customer]
    
    ContactCustomer --> Deliver[Deliver Order]
    Deliver --> PaymentMethod{Payment Method?}
    PaymentMethod -->|COD| CollectCash[Collect Cash]
    PaymentMethod -->|Online| SkipPayment[Skip - Already Paid]
    
    CollectCash --> MarkDelivered[Mark as Delivered]
    SkipPayment --> MarkDelivered
    MarkDelivered --> UpdateEarnings[Update Earnings]
    UpdateEarnings --> WaitAssignment
    
    Dashboard --> ViewEarnings[View Earnings]
    ViewEarnings --> EarningsDetail[Daily/Weekly Stats]
    EarningsDetail --> Dashboard
```

---

## 4. Admin Flow - Vendor Approval

```mermaid
flowchart TD
    Start([Admin Opens Panel]) --> Login[Admin Login]
    Login --> Dashboard[Admin Dashboard]
    
    Dashboard --> PendingVendors[View Pending Vendors]
    PendingVendors --> SelectVendor[Select Vendor]
    SelectVendor --> ReviewDetails[Review Details]
    ReviewDetails --> VerifyDocs[Verify Documents]
    
    VerifyDocs --> Decision{Approve?}
    Decision -->|No| Reject[Reject Application]
    Reject --> RejectReason[Enter Rejection Reason]
    RejectReason --> NotifyVendor1[Notify Vendor]
    NotifyVendor1 --> PendingVendors
    
    Decision -->|Yes| Approve[Approve Vendor]
    Approve --> SetCommission[Set Commission Rate]
    SetCommission --> NotifyVendor2[Notify Vendor]
    NotifyVendor2 --> PendingVendors
    
    Dashboard --> MonitorOrders[Monitor Orders]
    MonitorOrders --> OrderList[View All Orders]
    OrderList --> FilterOrders{Filter?}
    FilterOrders -->|Status| FilterByStatus[Filter by Status]
    FilterOrders -->|Vendor| FilterByVendor[Filter by Vendor]
    FilterOrders -->|Time| FilterByTime[Filter by Time]
    
    FilterByStatus --> OrderDetails[View Order Details]
    FilterByVendor --> OrderDetails
    FilterByTime --> OrderDetails
    
    OrderDetails --> NeedAssignment{Driver Assigned?}
    NeedAssignment -->|No| ManualAssign[Manual Assignment]
    ManualAssign --> SelectDriver[Select Available Driver]
    SelectDriver --> AssignDriver[Assign Driver]
    AssignDriver --> NotifyDriver[Notify Driver]
    NotifyDriver --> MonitorOrders
    
    NeedAssignment -->|Yes| MonitorOrders
    
    Dashboard --> Reports[Generate Reports]
    Reports --> ReportType{Report Type?}
    ReportType -->|Revenue| RevenueReport[Revenue Report]
    ReportType -->|Orders| OrderReport[Order Report]
    ReportType -->|Vendors| VendorReport[Vendor Performance]
    ReportType -->|Riders| RiderReport[Rider Performance]
    
    RevenueReport --> Export[Export to CSV]
    OrderReport --> Export
    VendorReport --> Export
    RiderReport --> Export
    Export --> Dashboard
```

---

## 5. Order Lifecycle - System Flow

```mermaid
sequenceDiagram
    participant C as Customer
    participant A as App
    participant F as Firebase
    participant V as Vendor
    participant D as Driver
    participant Admin as Admin

    C->>A: Place Order
    A->>F: Create Order (PLACED)
    F->>V: Push Notification
    
    alt Vendor Accepts (within 5 min)
        V->>F: Update Status (ACCEPTED)
        F->>C: Notification: Order Accepted
        F->>F: Find Nearest Driver
        F->>D: Assignment Notification
        
        alt Driver Accepts (within 2 min)
            D->>F: Accept Assignment
            F->>C: Notification: Driver Assigned
            V->>F: Update Status (PREPARING)
            V->>F: Update Status (READY)
            D->>F: Update Status (PICKED)
            D->>F: Update Location (every 10s)
            F->>C: Live Location Updates
            D->>F: Update Status (DELIVERED)
            F->>C: Notification: Order Delivered
            F->>F: Calculate Commission
        else Driver Rejects/Timeout
            F->>F: Find Next Driver
            alt No Driver Available
                F->>Admin: Manual Assignment Alert
                Admin->>F: Assign Driver Manually
            end
        end
        
    else Vendor Rejects/Timeout
        F->>F: Auto-Cancel Order
        F->>C: Notification: Order Cancelled
        F->>C: Refund (if prepaid)
    end
```

---

## Key Decision Points

### Customer Journey
1. **Authentication**: Phone-based OTP
2. **Restaurant Selection**: Search or browse by category
3. **Cart Review**: Modify quantities or proceed
4. **Order Placement**: Confirm address and payment method

### Vendor Journey
1. **Order Acceptance**: Accept within 5 minutes or auto-cancel
2. **Menu Management**: Add/edit/delete items anytime
3. **Availability Toggle**: Open/close restaurant

### Delivery Partner Journey
1. **Assignment Acceptance**: Accept within 2 minutes or reassign
2. **Distance Check**: Reject if too far
3. **Payment Collection**: COD vs online payment

### Admin Journey
1. **Vendor Approval**: Verify documents before approval
2. **Manual Assignment**: When auto-assignment fails
3. **Report Generation**: Daily/weekly/monthly analytics

---

## Error Handling

### Timeout Scenarios
- **Vendor doesn't accept (5 min)**: Auto-cancel, notify customer
- **Driver doesn't accept (2 min)**: Reassign to next nearest driver
- **No drivers available**: Alert admin for manual assignment

### Failure Scenarios
- **Payment failure**: Show error, allow retry
- **GPS unavailable**: Allow manual location entry
- **Network error**: Queue actions, sync when online
- **Order cancellation**: Notify all parties, process refund if needed
