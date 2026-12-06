{ ... }:
{
  virtualisation.oci-containers.containers."excalidraw-frontend" = {
    image = "docker.io/alswl/excalidraw:v0.18.1-fork-b2";
    environment = {
      "VITE_APP_BACKEND_V2_GET_URL" = "https://excalidraw-storage.example.com/api/v2/scenes/";
      "VITE_APP_BACKEND_V2_POST_URL" = "https://excalidraw-storage.example.com/api/v2/scenes/";
      "VITE_APP_WS_SERVER_URL" = "https://excalidraw-room.example.com";
      "VITE_APP_FIREBASE_CONFIG" = "{}";
      # alswl's fork specific environment variables
      "VITE_APP_HTTP_STORAGE_BACKEND_URL" = "https://excalidraw-storage.example.com/api/v2";
      "VITE_APP_STORAGE_BACKEND" = "http";
      "PUBLIC_URL" = "https://draw.example.com";
    };
    ports = [
      "127.0.0.1:9013:80/tcp"
    ];
    dependsOn = [
      "excalidraw-storage"
      "excalidraw-room"
    ];
    extraOptions = [
      "--no-healthcheck"
    ];
  };

  virtualisation.oci-containers.containers."excalidraw-storage" = {
    image = "docker.io/alswl/excalidraw-storage-backend:v2023.11.11";
    environment = {
      "PORT" = "8080";
      "GLOBAL_PREFIX" = "/api/v2";
      "STORAGE_URI" = "redis://valkey:6379";
      "LOG_LEVEL" = "warn";
      "BODY_LIMIT" = "50mb";
    };
    ports = [
      "127.0.0.1:9014:8080/tcp"
    ];
  };

  virtualisation.oci-containers.containers."excalidraw-room" = {
    image = "docker.io/alswl/excalidraw-room-go:v0.1.0";
    environment = {
      "PORT" = "8080";
    };
    ports = [
      "127.0.0.1:9015:8080/tcp"
    ];
  };
}
