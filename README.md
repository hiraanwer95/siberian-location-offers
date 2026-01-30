# LocationOffers – SiberianCMS Module (Using Sample Skeleton)

## Overview

LocationOffers is a siberianCMS module designed to display different content based on user location inside the mobile App.
This module allows admin to create announcements and offers and links them to different locations based on city, country or GPS area. Mobile app users would then receive content dynamically based on their location.

**Important:** This module is intentionally a skeleton only. It is not intended to be functional or runnable.

## Module Structure

The module follows the official SiberianCMS module skeleton.

```
LocationOffers/
    Controller/
    controllers/
        Admin/
          OfferController.php
        Api/
          OfferController.php
    Model/
        Offer.php
    resources/
        db/
          install.sql
    bootstrap.php
    uninstall.php
    module.xml
    README.md
```

- **controllers/Admin**  
  Handles requests from the SiberianCMS admin panel where app owners manage offers.

- **controllers/Api**  
  Exposes API endpoints consumed by the mobile application to retrieve location-based offers.

- **Model**  
  Contains data models representing module entities.

- **resources/db**  
  Holds database-related resources such as installation scripts.

- **bootstrap.php**  
  Entry point for module initialization and lifecycle hooks.

---

## Installation (Theoretical)

In a real SiberianCMS environment, installation would involve:

1. Placing the `LocationOffers` module in the modules directory
2. Executing the database installation script
3. Enabling the module from the admin interface

---

## Notes

This module is provided strictly as a sample architectural skeleton for evaluation purposes, focusing on structure, clarity, and alignment with SiberianCMS development practices rather than full functionality.
