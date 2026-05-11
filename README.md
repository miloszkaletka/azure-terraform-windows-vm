# Azure Terraform Windows VM

Ten projekt sluzy do automatycznego provisioningu podstawowej infrastruktury w Azure przy uzyciu Terraform.

Tworzone elementy:

- grupa zasobow
- siec wirtualna z dwiema podsieciami
- publiczny adres IP i interfejs sieciowy
- Network Security Group z regula RDP
- maszyna wirtualna Windows
- Azure Key Vault oraz sekret z haslem do maszyny
- Custom Script Extension instalujace IIS

## Struktura plikow

- `terraform.tf` konfiguruje providera AzureRM
- `variables.tf` definiuje zmienne wejsciowe
- `terraform.tfvars.example` pokazuje przykladowe wartosci dla srodowiska
- `locals.tf` przechowuje wspolne wartosci lokalne
- `main.tf` zawiera glowne zasoby sieciowe i maszyne wirtualna
- `security.tf` definiuje Key Vault oraz polityke dostepu do sekretow
- `customscript.tf` odpowiada za upload i uruchomienie skryptu na VM
- `IIS.ps1` instaluje IIS na maszynie Windows

## Uwierzytelnianie

Repozytorium nie przechowuje danych dostepowych do Azure. Przed uruchomieniem Terraform nalezy uwierzytelnic sie w jeden z ponizszych sposobow:

- przez `az login`
- przez zmienne srodowiskowe takie jak `ARM_CLIENT_ID`, `ARM_CLIENT_SECRET`, `ARM_TENANT_ID` oraz `ARM_SUBSCRIPTION_ID`

## Uruchomienie

```powershell
terraform init
terraform plan -var="adminpassword=TwojeBezpieczneHaslo123!" -var-file="terraform.tfvars"
terraform apply -var="adminpassword=TwojeBezpieczneHaslo123!" -var-file="terraform.tfvars"
```

## Uwagi

- `terraform.tfstate` oraz lokalne binarki sa wykluczone z kontroli wersji
- nazwa Key Vault jest wyliczana na podstawie identyfikatora subskrypcji, zeby zmniejszyc ryzyko konfliktu nazw
- projekt ma charakter edukacyjny i demonstracyjny, z naciskiem na automatyzacje infrastruktury w Azure
