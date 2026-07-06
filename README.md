# Infrastructure as Code sur AWS avec Terraform

> Déploiement d'une infrastructure cloud complète et modulaire sur AWS — Labs NovaStream

**Salaheddine ABBAR**

---

## Prérequis

| Outil | Version minimale |
|-------|-----------------|
| Terraform | >= 1.5 |
| Provider hashicorp/aws | ~> 5.0 |
| AWS CLI | toute version récente |
| Python | 3.x |
| ReportLab | `pip install reportlab` |

Configurer les credentials AWS :

```bash
aws configure
# AWS Access Key ID, Secret Access Key, région : eu-west-3
```

Générer la clé SSH avant le premier `apply` :

```bash
ssh-keygen -t ed25519 -f ~/.ssh/novastream
```

---

## Structure du projet

```
aws/
├── lab1/
│   └── novastream-jour1/      # Lab 1 : infrastructure AWS de base
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── versions.tf
├── lab2/
│   └── novastream-jour2/      # Lab 2 : modules, multi-env, IAM, state S3
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── versions.tf
│       ├── backend.s3.tf.example   # À activer après création du bucket S3
│       └── modules/
│           └── web-stack/          # Module réutilisable (VPC + EC2 + SG)
├── captures/                  # Captures d'écran console AWS et pages web
├── rapport/
│   ├── generate_final_report.py
│   └── rapport_lab1_lab2_novastream.pdf
├── commandes_A_Z.txt          # Référence complète des commandes Terraform
└── README.md
```

---

## Lab 1 — Première infrastructure AWS

Déploiement d'une infrastructure complète depuis zéro :

- VPC `10.0.0.0/16` avec sous-réseau public `10.0.1.0/24` et Internet Gateway
- Security Group : port 80 ouvert, SSH restreint à l'IP du formateur (`my_ip`)
- Instance EC2 t3.micro sur Amazon Linux 2023, Apache installé via `user_data`
- AMI résolue dynamiquement (toujours la dernière Amazon Linux 2023 disponible)
- Outputs : IP publique + URL du serveur

```bash
cd lab1/novastream-jour1
terraform init
terraform apply -var="my_ip=X.X.X.X/32"
# Tester : http://<ip_publique>
terraform destroy -var="my_ip=X.X.X.X/32"
```

---

## Lab 2 — Modules, multi-environnements, IAM & Multicloud

Industrialisation du Lab 1 avec les patterns professionnels :

- Module `web-stack` encapsulant VPC + SG + EC2, paramétrable par environnement
- `dev` (t3.micro) et `staging` (t3.small) créés via `for_each` — VPCs complètement isolés
- State distant : bucket S3 `novastream-tfstate-abbar-203433203390` + locking natif (`use_lockfile`)
- IAM as code : groupe `novastream-developers` avec politique EC2 read-only, utilisateur `novastream-alice`
- Flag `enable_azure` (défaut `false`) pour activation multicloud sans modifier l'architecture

```bash
cd lab2/novastream-jour2
terraform init
terraform apply -var="my_ip=X.X.X.X/32"
```

**Activer le state S3** (après `terraform apply` initial) :

```bash
cp backend.s3.tf.example backend.s3.tf
terraform init -migrate-state
```

**Activer Azure** (après `az login`) :

```bash
terraform apply -var="my_ip=X.X.X.X/32" -var="enable_azure=true"
```

---

## Rapport PDF

```bash
pip install reportlab
python rapport/generate_final_report.py
# Résultat : rapport/rapport_lab1_lab2_novastream.pdf
```

---

## Variables importantes

| Variable | Description | Obligatoire |
|----------|-------------|-------------|
| `my_ip` | IP publique en CIDR `/32` pour SSH | Oui |
| `public_key_path` | Chemin clé publique SSH ed25519 | Non (défaut `~/.ssh/novastream.pub`) |
| `environments` | Map des environnements et types EC2 | Non (défaut dev + staging) |
| `enable_azure` | Active la stack Azure | Non (défaut `false`) |
