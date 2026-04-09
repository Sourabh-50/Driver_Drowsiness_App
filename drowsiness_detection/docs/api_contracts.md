# DrowsyGuard API Contracts

## Overview

This document defines the API contracts between:
- **Hardware Device ↔ Mobile App** (BLE communication)
- **Mobile App ↔ Backend** (Firestore + Cloud Functions)
- **Web Dashboard ↔ Backend** (Firestore + REST APIs)

---

## 1. Device ↔ App Protocol (BLE)

### Service UUID
```
0000FFF0-0000-1000-8000-00805F9B34FB
```

### Characteristics

| UUID | Name | Properties | Description |
|------|------|------------|-------------|
| `FFF1` | Command | Write | App → Device commands |
| `FFF2` | Event | Notify | Device → App events |
| `FFF3` | Status | Notify/Read | Device status updates |

---

### Commands (App → Device)

#### Start Drive
```json
{ "command": "START_DRIVE" }
```

#### Stop Drive
```json
{ "command": "STOP_DRIVE" }
```

#### Set Volume
```json
{ "command": "SET_VOLUME", "value": 80 }
```
- `value`: 0-100 (percentage)

#### Set Language
```json
{ "command": "SET_LANGUAGE", "value": "hi" }
```
- `value`: ISO 639-1 language code (en, hi, ta, te, kn)

#### Get Device Info
```json
{ "command": "GET_INFO" }
```

---

### Events (Device → App)

#### Alert Event
```json
{
  "type": "ALERT",
  "data": {
    "alert_type": "DROWSY",
    "severity": "HIGH",
    "timestamp": 1705567200,
    "confidence": 0.92
  }
}
```

| alert_type | Description |
|------------|-------------|
| `DROWSY` | Drowsiness detected |
| `YAWN` | Yawning detected |
| `DISTRACTED` | Looking away from road |
| `PHONE_USE` | Using phone |
| `EYES_CLOSED` | Eyes closed too long |
| `HEAD_DOWN` | Head drooping |

| severity | Description |
|----------|-------------|
| `LOW` | Informational |
| `MEDIUM` | Attention needed |
| `HIGH` | Immediate action |
| `CRITICAL` | Emergency |

#### Status Update
```json
{
  "type": "STATUS",
  "data": {
    "state": "SAFE",
    "drive_active": true,
    "uptime_seconds": 3600
  }
}
```

| state | Description |
|-------|-------------|
| `SAFE` | Normal driving |
| `WARNING` | Slight drowsiness |
| `DROWSY` | Dangerous level |

#### Trip Start
```json
{
  "type": "TRIP_START",
  "data": {
    "trip_id": "uuid-here",
    "timestamp": 1705567200
  }
}
```

#### Trip End
```json
{
  "type": "TRIP_END",
  "data": {
    "trip_id": "uuid-here",
    "timestamp": 1705574400,
    "duration_seconds": 7200,
    "alert_count": 3
  }
}
```

---

## 2. Firestore Data Models

### Users Collection
```
/users/{userId}
```
```json
{
  "id": "user123",
  "email": "driver@example.com",
  "name": "Rahul Sharma",
  "phone": "+91-9876543210",
  "role": "driver",
  "avatarUrl": "https://...",
  "assignedManagerId": "manager456",
  "createdAt": "2024-01-01T00:00:00Z",
  "lastLoginAt": "2024-01-18T10:00:00Z"
}
```

### Devices Collection
```
/devices/{deviceId}
```
```json
{
  "id": "device001",
  "serialNumber": "DG-2024-0001",
  "pairedUserId": "user123",
  "firmwareVersion": "1.2.3",
  "status": "online",
  "lastSeenAt": "2024-01-18T10:00:00Z",
  "registeredAt": "2024-01-01T00:00:00Z"
}
```

### Trips Collection
```
/trips/{tripId}
```
```json
{
  "id": "trip789",
  "driverId": "user123",
  "deviceId": "device001",
  "startTime": "2024-01-18T08:00:00Z",
  "endTime": "2024-01-18T10:15:00Z",
  "status": "completed",
  "alertCount": 3,
  "drowsyAlerts": 1,
  "distractionAlerts": 2,
  "distanceKm": 45.5,
  "safetyScore": 92
}
```

### Alerts Collection
```
/alerts/{alertId}
```
```json
{
  "id": "alert001",
  "tripId": "trip789",
  "driverId": "user123",
  "deviceId": "device001",
  "type": "drowsy",
  "severity": "high",
  "confidence": 0.92,
  "timestamp": "2024-01-18T09:45:00Z",
  "acknowledged": false,
  "latitude": 19.076090,
  "longitude": 72.877426
}
```

### Subscriptions Collection
```
/subscriptions/{subscriptionId}
```
```json
{
  "id": "sub001",
  "userId": "user123",
  "tier": "premium",
  "status": "active",
  "startDate": "2024-01-01T00:00:00Z",
  "endDate": "2025-01-01T00:00:00Z",
  "autoRenew": true,
  "featureFlags": {
    "liveView": true,
    "cloudAnalytics": true
  }
}
```

---

## 3. Cloud Functions

### `onAlertCreated`
Triggered when new alert is written. Aggregates daily stats.

### `generateDailyReport`
Scheduled function (daily). Creates trip reports.

### `syncDeviceStatus`
Triggered by device heartbeat. Updates device status.

### `checkSubscriptionExpiry`
Scheduled function (daily). Updates expired subscriptions.

---

## 4. Error Codes

| Code | Description |
|------|-------------|
| `auth/unauthorized` | Not authenticated |
| `auth/forbidden` | Not authorized for this action |
| `device/not-found` | Device not registered |
| `device/not-paired` | Device not paired to user |
| `subscription/expired` | Premium feature, subscription expired |
| `rate-limit/exceeded` | Too many requests |
