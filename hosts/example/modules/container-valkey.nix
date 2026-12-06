{ ... }: {
  boot = {
    kernelParams = [
      # Disable Transparent Huge Pages (THP)
      "transparent_hugepage=never"
    ];
    kernel.sysctl = {
      # Memory overcommit
      "vm.overcommit_memory" = 1;

      # Reduce swap usage (in-memory databases should stay in RAM whenever possible)
      "vm.swappiness" = 1;

      # Optimize TCP connection queues for high-concurrency workloads
      "net.core.somaxconn" = 65535;
      "net.ipv4.tcp_max_syn_backlog" = 8192;

      # Enable TCP time-wait reuse and reduce the FIN timeout
      "net.ipv4.tcp_tw_reuse" = 1;
      "net.ipv4.tcp_fin_timeout" = 30;
    };
  };

  virtualisation.oci-containers.containers."valkey" = {
    image = "docker.io/valkey/valkey:latest";
    volumes = [
      "valkey:/data"
    ];
    ports = [
      "127.0.0.1:6379:6379"
    ];
  };
}
