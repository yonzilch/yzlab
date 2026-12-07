{ ... }: {
  services.elk = {
    enable = true;
    openFirewall = false;
    settings = {
      NUXT_PUBLIC_DEFAULT_SERVER = "social.example.com";
      NUXT_PUBLIC_TRANSLATE_API = "libretranslate.example.com";
      NUXT_PUBLIC_PRIVACY_POLICY_URL = "example.com";
      PORT = 5314;
      HOST = "127.0.0.1";
    };
  };
}
