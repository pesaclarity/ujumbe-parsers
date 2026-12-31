# Changelog

All notable changes to this package are listed here. Versions follow [semantic versioning](https://semver.org); until 1.0 a minor version may break the pack format or the API.

## [0.7.0](https://github.com/pesaclarity/ujumbe-parsers/compare/v0.6.1...v0.7.0) (2026-12-31)


### ⚠ BREAKING CHANGES

* BalanceObservation is a new ParseResult subtype, so an exhaustive switch over ParseResult must handle it.

### Features

* read credit limits and balance enquiries without a transaction ([43feb8c](https://github.com/pesaclarity/ujumbe-parsers/commit/43feb8c85cb9a87605f261797181564ab7dad372))


### Fixes

* **mpesa:** read Fuliza messages with a line break after the receipt and no Ksh before the balance ([4cb6752](https://github.com/pesaclarity/ujumbe-parsers/commit/4cb6752aa0b975dadcdf77a2fef30626bd1f0747))

## [0.6.1](https://github.com/pesaclarity/ujumbe-parsers/compare/v0.6.0...v0.6.1) (2026-12-22)


### Fixes

* **statements:** the first rows sharing a second start from the right opening ([bb17d98](https://github.com/pesaclarity/ujumbe-parsers/commit/bb17d983235dcd6167e1a858039a051c3db6b131))
* **statements:** the first rows sharing a second start from the right opening ([8be5d0d](https://github.com/pesaclarity/ujumbe-parsers/commit/8be5d0dce432639bc847ec84d9d61a668b2a5eb9))

## [0.6.0](https://github.com/pesaclarity/ujumbe-parsers/compare/v0.3.0...v0.6.0) (2026-12-19)


### Features

* drop known notices such as KCB's declined card payments ([80fe7b2](https://github.com/pesaclarity/ujumbe-parsers/commit/80fe7b28c8f30158d95656cc80b594d798fb9162))
* **kcb:** keep the M-Pesa ref of a send to a mobile wallet ([f2a9916](https://github.com/pesaclarity/ujumbe-parsers/commit/f2a99162d21eb1de3e564d5effe8b694ba47a958))
* **kcb:** read KCB account statements ([d5d1987](https://github.com/pesaclarity/ujumbe-parsers/commit/d5d198704af18b9dc9110a638be75c7199e4b27c))
* **kcb:** read KCB account statements ([34f6237](https://github.com/pesaclarity/ujumbe-parsers/commit/34f6237158d612eaaf4a0fc7918eec77348d3be6))
* **mpesa:** a full Fuliza repayment says nothing is owed after it ([#70](https://github.com/pesaclarity/ujumbe-parsers/issues/70)) ([4481e08](https://github.com/pesaclarity/ujumbe-parsers/commit/4481e081db5b477a325c24273336895ce6758b1c))
* **ncba:** add NCBA Bank pack ([#72](https://github.com/pesaclarity/ujumbe-parsers/issues/72)) ([01cbc0b](https://github.com/pesaclarity/ujumbe-parsers/commit/01cbc0bf54040dee631629fc4beec625387e8d72))
* **parsers:** promote statement and message parsing updates from dev ([46975cd](https://github.com/pesaclarity/ujumbe-parsers/commit/46975cd64e05c5bb465f20f45f17e54d1891bb62))
* read approved KCB card payments ([31f740b](https://github.com/pesaclarity/ujumbe-parsers/commit/31f740b0f7b4e5844f6958283f26daf71ca401b4))
* read KCB loan repayments, Mobi credits and KCB's M-Pesa confirmations ([dca151e](https://github.com/pesaclarity/ujumbe-parsers/commit/dca151e24288784e13c968cbaa85170de9bba2c8))
* read KCB PesaLink transfers and every account debit and credit channel ([51c8396](https://github.com/pesaclarity/ujumbe-parsers/commit/51c83961c3fe92dc2ba6c5632cec7b74a886b9d4))
* read Ziidi, M-Shwari, Pochi, Etica, Airtel Money and cross-wallet codes ([70e5832](https://github.com/pesaclarity/ujumbe-parsers/commit/70e5832b1b0d3c8e659239d49ec51fc1327e91e4))
* read Ziidi, Pochi, Airtel Money, Etica and cross-wallet transfer codes ([f987df4](https://github.com/pesaclarity/ujumbe-parsers/commit/f987df4b72e73b6c6647bed8f4acd317a1d3ece7))
* say whether a reported balance is available or ledger ([#71](https://github.com/pesaclarity/ujumbe-parsers/issues/71)) ([cd6c49c](https://github.com/pesaclarity/ujumbe-parsers/commit/cd6c49cff97d71b8598395438a3085445c07e474))


### Fixes

* **engine:** enforce min_engine and per-feature engine gates ([4990983](https://github.com/pesaclarity/ujumbe-parsers/commit/4990983a3caafe5b544b77d50554caa8c645aebd))
* **etica:** read messages from ETICALTD, the real sender ID ([14ded93](https://github.com/pesaclarity/ujumbe-parsers/commit/14ded93d4dcf21b3dce74240da518664de527c24))
* match the real Ziidi, Etica and Airtel Money wording ([c29eef1](https://github.com/pesaclarity/ujumbe-parsers/commit/c29eef1dd294350ee8a009ac8b567002a377379a))
* **packs:** mark Loop and Airtel Money as needing engine 0.2.0 ([3fd9299](https://github.com/pesaclarity/ujumbe-parsers/commit/3fd92993c574fdbf48dbf76c992dda325641c64d))

## [0.3.0](https://github.com/pesaclarity/ujumbe-parsers/compare/v0.1.0...v0.3.0) (2026-11-17)


### Features

* add Airtel Money as a review-only pack ([#23](https://github.com/pesaclarity/ujumbe-parsers/issues/23)) ([cc36266](https://github.com/pesaclarity/ujumbe-parsers/commit/cc36266ee8d3f8129324330a82389ad1b87a8242))
* add an Equity Bank pack ([#19](https://github.com/pesaclarity/ujumbe-parsers/issues/19)) ([ae48f0e](https://github.com/pesaclarity/ujumbe-parsers/commit/ae48f0e52da655a25c501a1bb431a916a803dd2b))
* add Co-operative Bank pack to message examples and tests ([f142bfd](https://github.com/pesaclarity/ujumbe-parsers/commit/f142bfd9f8c7e1d01d0da42e6dbce1ceb2476e01))
* add Co-operative Bank pack with transaction rules and sample fixtures ([72652c4](https://github.com/pesaclarity/ujumbe-parsers/commit/72652c4606a599d62c49032fb2f197891b9e4470))
* add Loop as a review-only pack and list every sample message ([#21](https://github.com/pesaclarity/ujumbe-parsers/issues/21)) ([15dbbd2](https://github.com/pesaclarity/ujumbe-parsers/commit/15dbbd2088038ba2baab7cd5b3c8002d3d5774a4))
* Co-operative Bank pack ([dfe5d79](https://github.com/pesaclarity/ujumbe-parsers/commit/dfe5d797f325eac11d7f382cd30ee921a93912df))
* promote dev to main (currency and own account from each message) ([79b08ed](https://github.com/pesaclarity/ujumbe-parsers/commit/79b08ed02bb29c7faa54c0a8e99dd7cee65cfc85))
* read more M-PESA and KCB message shapes ([#17](https://github.com/pesaclarity/ujumbe-parsers/issues/17)) ([b7dacf4](https://github.com/pesaclarity/ujumbe-parsers/commit/b7dacf4ca57b2a41769d1f220239811af731b2de))
* read the currency and own account from each message ([#34](https://github.com/pesaclarity/ujumbe-parsers/issues/34)) ([acf3dfd](https://github.com/pesaclarity/ujumbe-parsers/commit/acf3dfdd3dc798c9a1f80901b1f63f5b7da8a5b4))
* read the total Fuliza owed and its due date ([#42](https://github.com/pesaclarity/ujumbe-parsers/issues/42)) ([492ee2f](https://github.com/pesaclarity/ujumbe-parsers/commit/492ee2f621b82af67be9ca7b139be04652efa060))
* standard chartered card payments ([#38](https://github.com/pesaclarity/ujumbe-parsers/issues/38)) ([e744805](https://github.com/pesaclarity/ujumbe-parsers/commit/e74480501a73af012f6c7b6dc0857f959aba5165))
* standard chartered deposit alerts ([#37](https://github.com/pesaclarity/ujumbe-parsers/issues/37)) ([98bf68e](https://github.com/pesaclarity/ujumbe-parsers/commit/98bf68ec67f73c87ff6ed46ae6182f84db824f74))


### Fixes

* Co-op pack test lists, start at 0.1.0, accept Co-opBank sender ([011fb98](https://github.com/pesaclarity/ujumbe-parsers/commit/011fb986673c17f1fa4aa74a45d1f887bf6708ca))
* leave Co-op's M-Pesa alert to M-Pesa, drop Co-opBank sender ([#51](https://github.com/pesaclarity/ujumbe-parsers/issues/51)) ([c832a15](https://github.com/pesaclarity/ujumbe-parsers/commit/c832a15b5f0d1b329e072914d3ef407834bfdb9d))
* read mixed-case and partial Fuliza repayment wordings ([#47](https://github.com/pesaclarity/ujumbe-parsers/issues/47)) ([e73cce8](https://github.com/pesaclarity/ujumbe-parsers/commit/e73cce8bf80ff2e4b49fa0822df2e3699939e217))

## 0.1.0

First release, for the Pesa Clarity app to depend on by git tag.

- Pack format (schema 1) with JSON Schema for `pack.yaml` and `fixtures.yaml`.
- Parsing engine: sender filter, first-match rules, amounts in integer cents, locale-free message times, SHA-256 of the raw text, and a dedupe key shared with statement imports.
- Fixture runner; a pack is valid only when all its synthetic samples pass.
- Ed25519 pack signing and verification for downloaded packs.
- Starter packs for M-Pesa, I&M Bank and KCB.
- Packs ship inside the package: `loadBundledPack`, `loadBundledPacks` and `bundledPackSources`, generated from `packs/` by `tool/bundle_packs.dart`.
- Statement packs (`packs/<id>/statement.yaml`, schema 1, with JSON Schema): read statement PDFs from positioned words. `readTable` rebuilds the table from the header row (multi-word headers, right-aligned amounts, wrapped cells, rows across page breaks, skipped page chrome); `StatementReader` turns rows into transactions with the SMS dedupe key, folds fee rows into their payment, and checks every balance; `detectStatementPack` picks the layout.
- The M-Pesa statement as the first statement pack, with rules for the wording of the real statement (transfers, Pochi la Biashara, bank transfers in and out, unit trusts, M-Shwari, bundles, Fuliza).
- Column boundaries follow the gutters in the table body, so headers centred over their columns work; a column can carry a value `pattern`, and lines far below a row are not taken as its continuation, so page footers stay out.
- Rows that share a second are put in the order their balances follow, since statements print them in no reliable order.
- Removed `MpesaStatementParser`, the text-only reader the statement packs replace.
- Statement fixtures typeset synthetic rows into pages (`typesetPage`), run by `tool/check_packs.dart`; statement packs are bundled as `bundledStatementPackSources`.
- `MessageTimeFormat(..., dateOnly: true)` for dates without a time, such as a statement period.
- Signed pack releases for over-the-air updates: a signed `index.json` (with JSON Schema) lists each pack's version, minimum engine version, SHA-256 and signature file.
- `PackUpdateVerifier` accepts only packs that are correctly signed, match the index, suit this engine and are newer than the installed copy, and gives a typed `PackRejectionReason` for the rest.
- Optional `min_engine` field in `pack.yaml`; `engineVersion` and `compareVersions`.
- `tool/build_release.dart` and a release workflow that signs with the `UJUMBE_SIGNING_KEY` secret and uploads the assets on `v*` tags.
- Signing tools no longer echo a malformed key in their error output.
