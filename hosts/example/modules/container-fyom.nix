{ ... }: {
  virtualisation.oci-containers.containers."fyom" = {
    pull = "newer";
    image = "ghcr.io/fyom-org/fyom:latest";
    volumes = [
      "fyom:/app/data:rw"
    ];
    ports = [
      "127.0.0.1:27402:27402"
    ];
  };
}
