{ ... }: 
{
  hardware.amdgpu.overdrive.enable = true;

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  programs.gamemode.enable = true;
  programs.steam.enable = true;

  services.lact.enable = true;
}
