# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := postgres
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_14.25-alpine := sha256:e7d9e6aac7fe3232f7661da103aebc0ce38b04105b46af5e9edd5ef6bc343f20
BASE_IMAGE_DIGEST_15.20-alpine := sha256:d8b7ec839863b06e7767043b78fe457abac4a467d515669f33db72fa6a232f0d
BASE_IMAGE_DIGEST_16.16-alpine := sha256:38fc304aa5b136f221507ef048367b45c83eb46f171b72bb944de128966a79d6
BASE_IMAGE_DIGEST_17.12-alpine := sha256:69bacad2d537e24ac7f3e54cf875c3f0c2e8a985a40db3f63d27ab777748cd67
BASE_IMAGE_DIGEST_18.7-alpine := sha256:160c9d77c84f677c94b26bd4756374f9e5a482a2d225b727776e4d8ad864bf58
BASE_IMAGE_DIGEST_19.0-alpine := sha256:5ff02674c0b20dbb699e58729e56619dec69c9f3f691f303b629c0326f552c89

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
