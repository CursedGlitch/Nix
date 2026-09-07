{ pkgs, ... }:

{
  # ==========================
  # PACKAGES 
  # ==========================
  home.packages = with pkgs; [
    davinci-resolve
    ocl-icd
  ];
}
