# ai-devops-demo

Repozytorium pokazowe do artykulu **AI dla DevOpsow** na blogu JSystems.

Infrastruktura opisana deklaratywnie w Terraformie (`infra/`) i zarzadzana w modelu
**GitOps**: kazda zmiana stanu klastra Proxmox wchodzi przez Pull Request, a potok CI
sprawdza formatowanie i poprawnosc konfiguracji, zanim cokolwiek trafi na infrastrukture.

## Struktura

- `infra/main.tf` - definicja kontenera LXC na klastrze Proxmox (provider `bpg/proxmox`).
- `.github/workflows/ci.yml` - potok CI uruchamiany na kazdy push i Pull Request.

## Jak uruchomic

```bash
cd infra
terraform init
terraform plan
terraform apply
```

Poswiadczenia do Proxmoksa czytamy ze zmiennych srodowiskowych `PROXMOX_VE_*`,
nigdy z repozytorium.
