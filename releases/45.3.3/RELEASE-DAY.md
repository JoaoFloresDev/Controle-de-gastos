# 45.3.3 (build 44) — release day

The version is set to MANUAL release on purpose: the store intro offers must be
deleted at the exact moment the build without trial copy goes live.

State on 03/12/2026: build 44 (commit b3f35c1, tag release/45.3.3) submitted for
review; appStoreVersion 61e6fb32-27fc-41d2-aa6f-4cdb75e19a99, releaseType MANUAL.
Intro offers still live: 175 FREE_TRIAL (THREE_DAYS) territories on each of
monthly.pro (subscription 6736405049) and yearly.pro (subscription 6736345302).

## When Apple approves (state PENDING_DEVELOPER_RELEASE)

1. Delete every FREE_TRIAL intro offer of both subscriptions (public ASC API):
   - list: `GET /v1/subscriptions/6736405049/introductoryOffers?limit=200`
     and `GET /v1/subscriptions/6736345302/introductoryOffers?limit=200` (follow `links.next`)
   - for each offer with `offerMode == FREE_TRIAL`: `DELETE /v1/subscriptionIntroductoryOffers/{id}`
   - confirm: `python3 ~/Documents/GambitStudio/_GambitStudio/scripts/asc/intro_offers.py`
     must print `monthly.pro=sem teste · yearly.pro=sem teste` for Meus Gastos.
2. Then release the version:
   `POST /v1/appStoreVersionReleaseRequests` with
   `{"data":{"type":"appStoreVersionReleaseRequests","relationships":{"appStoreVersion":{"data":{"type":"appStoreVersions","id":"61e6fb32-27fc-41d2-aa6f-4cdb75e19a99"}}}}}`
3. Confirm `appStoreState == READY_FOR_SALE` on GET /v1/appStoreVersions/61e6fb32-27fc-41d2-aa6f-4cdb75e19a99.

Order matters: offers first, release second (never the other way round, or the
store sells a trial the app no longer mentions).
