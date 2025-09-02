variable "CI_COMMIT_SHA" {}
variable "CI_COMMIT_BRANCH" { default = "master" }
variable "CI_PROJECT_NAME" { default = "docker" }
variable "CI_PROJECT_NAMESPACE" { default = "infrastructure" }
variable "BRANCH_TAG" { default = CI_COMMIT_BRANCH == "master" ? "" : format("z__%s_",  CI_COMMIT_BRANCH) }
variable "REGISTRY_IMAGE" { default = "" }
variable "NAME" { default = "dotfiles" }

target "_common" {
  platforms = [
    "linux/amd64",
    "linux/arm64",
  ]

  target = "default"

  args = {
    JJ_VERSION = "0.32.0"
    NODE_VERSION = "22.19.0"
    PYTHON_VERSION = "3.11.13"
  }
}

group "default" {
  targets = concat(
    CI_COMMIT_BRANCH == "master" ? ["latest"] : [],
    [
      "trixie",
    ],
  )
}

target "latest" {
  inherits = ["trixie"]

  tags = [
    "${REGISTRY_IMAGE}${NAME}:latest",
  ]
}

target "trixie" {
  inherits = ["_common"]

  args = {
    IMAGE = "debian"
    TAG = "trixie-slim"
  }

  tags = [
    "${REGISTRY_IMAGE}${NAME}:${BRANCH_TAG}debian",
    "${REGISTRY_IMAGE}${NAME}:${BRANCH_TAG}trixie",
    "${REGISTRY_IMAGE}${NAME}:${BRANCH_TAG}trixie_v${formatdate("YYMMDD_hhmmss", timestamp())}",
  ]
}

target "noble" {
  inherits = ["_common"]

  args = {
    IMAGE = "ubuntu"
    VERSION = "noble"
  }

  tags = [
    "${REGISTRY_IMAGE}${NAME}:${BRANCH_TAG}ubuntu",
    "${REGISTRY_IMAGE}${NAME}:${BRANCH_TAG}noble",
    "${REGISTRY_IMAGE}${NAME}:${BRANCH_TAG}noble_v${formatdate("YYMMDD_hhmmss", timestamp())}",
  ]
}
