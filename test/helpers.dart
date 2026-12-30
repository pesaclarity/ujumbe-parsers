/// A minimal valid pack used across tests. Synthetic sender and wording.
const testPackYaml = r'''
schema: 1
id: example_wallet
name: Example Wallet
version: 1.0.0
currency: KES
utc_offset: "+03:00"
senders: [EXWALLET]
time_format: "dd/MM/yyyy HH:mm"
rules:
  - id: sent
    type: sent
    direction: out
    pattern: '^(?<receipt>EX\d{4}) sent Ksh(?<amount>[\d,]+\.\d{2}) to (?<counterparty>.+?) on (?<time>\d{2}/\d{2}/\d{4} \d{2}:\d{2})\. Fee Ksh(?<fee>[\d,]+\.\d{2})\. Bal Ksh(?<balance>[\d,]+\.\d{2})\.$'
  - id: alert
    type: bank
    direction_values: {debited: out, credited: in}
    pattern: '^Ksh(?<amount>[\d,]+\.\d{2}) (?<direction>\w+)\.$'
''';

/// A message [testPackYaml]'s `sent` rule matches.
const testSentBody =
    'EX0001 sent Ksh1,500.00 to JANE DOE on 26/10/2026 09:15. '
    'Fee Ksh15.00. Bal Ksh3,250.00.';

/// [testPackYaml] with two notices, for engine 0.4.0. Synthetic wording.
final testNoticePackYaml =
    '${testPackYaml.replaceFirst('currency:', 'min_engine: 0.4.0\ncurrency:')}'
    r'''
notices:
  - id: declined
    pattern: '^Ksh[\d,]+\.\d{2} payment to .+ was declined\.'
  - id: pin_changed
    ignore_case: true
    pattern: '^Your PIN was changed\.$'
''';

/// [testPackYaml] for engine 0.7.0, with a credit line whose messages print
/// a limit, and two observations. Synthetic sender and wording.
final testObservationPackYaml =
    '${testPackYaml.replaceFirst('currency:', 'min_engine: 0.7.0\ncurrency:')}'
    r'''
  - id: credit_draw
    type: fuliza
    direction: out
    pattern: '^(?<receipt>EX\d{4}) Credit Ksh(?<amount>[\d,]+\.\d{2}) used\. Owed Ksh(?<owed>[\d,]+\.\d{2})\. Limit Ksh(?<limit>[\d,]+\.\d{2})\.$'
observations:
  - id: balance_enquiry
    balance_type: available
    pattern: '^Your balance on (?<time>\d{2}/\d{2}/\d{4} \d{2}:\d{2}) was Ksh(?<balance>[\d,]+\.\d{2})\.$'
  - id: credit_enquiry
    pattern: '^Credit owed Ksh(?<owed>[\d,]+\.\d{2})(?:, due (?<due>\d{2}/\d{2}/\d{4}))?\. Limit Ksh(?<limit>[\d,]+\.\d{2})\.$'
    due_format: dd/MM/yyyy
notices:
  - id: promo
    pattern: '^Win big'
''';
