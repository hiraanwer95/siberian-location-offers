# LocationOffers – SiberianCMS Module (Sample Skeleton)

## 1. Overview

**LocationOffers** is a sample SiberianCMS module designed to demonstrate how a location-based offers or announcements feature could be architected within the SiberianCMS ecosystem.

The module concept allows mobile app owners to create offers or announcements and associate them with specific locations (such as city, country, or geographic area). Mobile app users would then receive content dynamically based on their location.

⚠️ **Important:** This module is intentionally provided as a **skeleton only**. It is not intended to be functional or runnable. The focus is on architecture, structure, naming conventions, and documentation in line with SiberianCMS best practices.

---

## 2. Conceptual Features

At a high level, the module is designed to support:

- Creation and management of offers or announcements by app owners
- Association of offers with different location types (city, country, GPS area)
- Exposure of offers to mobile applications via API endpoints
- Clean separation between admin logic and mobile-facing API logic

Actual UI rendering, GPS handling, and database implementation are intentionally omitted.

---

## 3. Module Structure

The module follows the **official SiberianCMS module skeleton** and conventions.

```
LocationOffers/
├── Controller/                # Legacy / base controllers (kept for compatibility)
├── controllers/
│   ├── Admin/
│   │   └── OfferController.php
│   └── Api/
│       └── OfferController.php
├── Model/
│   └── Offer.php
├── resources/
│   └── db/
│       └── install.sql
├── bootstrap.php
├── uninstall.php
├── module.xml
└── README.md
```

### Folder Responsibilities

- **controllers/Admin**  
  Handles requests from the SiberianCMS admin panel where app owners manage offers.

- **controllers/Api**  
  Exposes API endpoints consumed by the mobile application to retrieve location-based offers.

- **Model**  
  Contains data models representing module entities (e.g., offers).

- **resources/db**  
  Holds database-related resources such as installation scripts.

- **bootstrap.php**  
  Entry point for module initialization and lifecycle hooks.

- **Controller/**  
  Legacy or base controllers included in the official skeleton. These are intentionally left unchanged to remain aligned with SiberianCMS conventions and ensure forward compatibility.

---

## 4. Controllers Design

### Admin Controller

`LocationOffers_Admin_OfferController`

Responsibilities:
- Display list of offers for app owners
- Handle creation and updates of offers
- Validate admin-side inputs

Admin controllers are kept thin and are expected to delegate business logic to services in a real implementation.

### API Controller

`LocationOffers_Api_OfferController`

Responsibilities:
- Serve offers to mobile applications
- Filter offers based on user location
- Return structured API responses

This separation ensures that admin logic and mobile-facing logic remain decoupled.

---

## 5. Model Design

### Offer Model

`LocationOffers_Model_Offer`

Represents a location-based offer or announcement.

Conceptual fields include:
- `title`
- `description`
- `location_type` (city, country, GPS)
- `location_value`
- `start_date`
- `end_date`

The model extends SiberianCMS base model classes to stay consistent with the platform’s data layer.

---

## 6. Services & Business Logic (Conceptual)

Although this skeleton does not implement full services, the design anticipates a service layer responsible for:

- Applying business rules (date validity, visibility)
- Filtering offers by location
- Preparing data for API responses

Keeping business logic outside controllers improves testability, maintainability, and scalability.

---

## 7. Installation (Theoretical)

In a real SiberianCMS environment, installation would involve:

1. Placing the `LocationOffers` module in the modules directory
2. Executing the database installation script
3. Enabling the module from the admin interface

These steps are provided for conceptual completeness only.

---

## 8. Integration with SiberianCMS

This module is designed to integrate seamlessly with the SiberianCMS lifecycle:

- Admin controllers integrate with the back-office interface
- API controllers expose endpoints consumed by mobile applications
- Models follow SiberianCMS data conventions
- Bootstrap hooks into module initialization and routing

---

## 9. Design Decisions & Assumptions

- The official SiberianCMS module skeleton was used as the foundation
- Legacy skeleton files were intentionally preserved to remain aligned with framework conventions
- Controllers are separated by responsibility (Admin vs API)
- Business logic is conceptually isolated from controllers
- The module is designed to be easily extensible with additional filters, caching, or pagination

---

## 10. Scalability & Future Considerations

In a production-ready implementation, the following could be considered:

- Caching offers by location to reduce API load
- Database indexing on location fields
- Pagination and rate-limiting for API endpoints
- Permission-based access for admin operations

---

## 11. Notes

This module is provided strictly as a **sample architectural skeleton** for evaluation purposes, focusing on structure, clarity, and alignment with SiberianCMS development practices rather than full functionality.

