# ДЗ 4. Облака

Щербаков Матвей Сергеевич, группа 2611

## Подготовка

Установить Terraform и Yandex Cloud CLI, выполнить `yc init`.

export TF_CLI_CONFIG_FILE="$PWD/terraform.tfrc"

export YC_CLOUD_ID="$(yc config get cloud-id)"

export YC_FOLDER_ID="$(yc config get folder-id)"

export YC_TOKEN="$(yc iam create-token)"

export TF_VAR_ssh_cidr="$(curl -4fsS https://api.ipify.org)/32"

Публичный SSH-ключ должен находиться в `~/.ssh/hw4.pub`.

## Создание инфраструктуры

terraform init

terraform plan

terraform apply

## Удаление инфраструктуры

terraform destroy
