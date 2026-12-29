{
  # Ryzen 5 5600X + Radeon RX 7900 XTX.
  flake.modules.nixos.amd = {
    hardware.enableRedistributableFirmware = true;
    hardware.cpu.amd.updateMicrocode = true;

    boot.initrd.kernelModules = [ "amdgpu" ];

    # Mesa (radeonsi + RADV Vulkan), with 32-bit drivers for Steam and Wine.
    hardware.graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
