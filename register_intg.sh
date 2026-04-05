curl -X POST 'http://localhost:8082/api/intg/drivers' \
  --user "web-configurator:1234" \
  --header 'Content-Type: application/json' \
  --data '{
    "driver_id": "denonavr-dev",
    "name": { "en": "Denon and Marantz AVR Network Receivers (docker-host-2)" },
    "driver_type": "EXTERNAL",
    "driver_url": "ws://integration-denonavr:8092",
    "version": "0.13.9",
    "icon": "uc:tv-music",
    "enabled": true,
    "device_discovery": false,
    "setup_data_schema": {
      "title": { "en": "Denon AVR Setup" },
      "settings": [
        {
          "id": "device",
          "label": { "en": "Select or add AVR" },
          "field": { "text": {} }
        }
      ]
    },
    "release_date": "2026-01-23"
  }'
