# Terraform – Site Estático com S3 + CloudFront + ACM

Este projeto Terraform cria uma infraestrutura na AWS para hospedar um **site estático** utilizando:

- **Amazon S3** (armazenamento dos arquivos)
- **Amazon CloudFront** (CDN + HTTPS)
- **AWS Certificate Manager (ACM)** para SSL
- **DNS externo** (o domínio não precisa estar no Route53)

> ⚠️ Pré-requisito importante:  
> O certificado ACM **já deve existir e estar validado**, obrigatoriamente na região **us-east-1**.

---

## 📦 O que este Terraform cria

- 1 Bucket S3 **privado**
- 1 CloudFront Distribution
- 1 Origin Access Control (OAC)
- Policy no S3 permitindo acesso **somente pelo CloudFront**
- HTTPS com certificado ACM
- Redirecionamento automático HTTP → HTTPS

---

## 📁 Estrutura do projeto

```text
site-estatico/
├── main.tf            # Recursos AWS (S3, CloudFront, policies)
├── variables.tf       # Definição das variáveis
├── outputs.tf         # Outputs (CloudFront, bucket)
└── terraform.tfvars   # Valores reais por ambiente
````

---

## 🔧 Pré-requisitos

* Terraform >= 1.3
* AWS CLI configurado (`aws configure`)
* Certificado ACM **validado** no `us-east-1`
* Domínio registrado em qualquer provedor de DNS

---

## 🧩 Variáveis utilizadas

| Variável              | Descrição                       |
| --------------------- | ------------------------------- |
| `project_name`        | Nome do projeto                 |
| `environment`         | Ambiente (ex: staging, prod)    |
| `bucket_name`         | Nome do bucket S3               |
| `domain_name`         | Domínio principal               |
| `alternative_domains` | Domínios alternativos (ex: www) |
| `acm_certificate_arn` | ARN do certificado ACM          |

---

## 📝 Exemplo de `terraform.tfvars`

```hcl
project_name = "meu-site"
environment  = "staging"

bucket_name = "meu-site-staging-123456"

domain_name = "site.com.br"
alternative_domains = ["www.site.com.br"]

acm_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/xxxx"
```

---

## 🚀 Como usar

### 1️⃣ Inicializar o Terraform

```bash
terraform init
```

### 2️⃣ Validar o plano

```bash
terraform plan
```

### 3️⃣ Criar a infraestrutura

```bash
terraform apply
```

---

## 🌐 DNS (domínio fora da AWS)

Após o `terraform apply`, será exibido um output:

```text
cloudfront_domain = dxxxxx.cloudfront.net
```

No seu provedor de DNS:

* Crie um **CNAME** (ou A/ALIAS se suportado)
* Apontando seu domínio para:

  ```
  dxxxxx.cloudfront.net
  ```

⏳ A propagação pode levar alguns minutos.

---

## 🔒 Segurança

* O bucket S3 **não é público**
* O acesso é feito **exclusivamente pelo CloudFront**
* Comunicação HTTPS com TLS 1.2+
* Origin Access Control (padrão atual da AWS)

---

## 📌 Observações importantes

* O certificado **precisa estar no us-east-1**
* O CloudFront pode levar até **20 minutos** para ficar ativo
* Mudanças no CloudFront demoram alguns minutos para propagar





