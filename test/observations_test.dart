import 'package:test/test.dart';
import 'package:ujumbe/ujumbe.dart';

import 'helpers.dart';

void main() {
  final pack = ParserPack.fromYaml(testObservationPackYaml);
  final parser = SmsParser([pack]);
  final received = DateTime.utc(2026, 10, 26, 7);

  SmsMessage sms(String body) =>
      SmsMessage(sender: 'EXWALLET', body: body, receivedAt: received);

  List<String> problemsFor(String yaml) {
    try {
      ParserPack.fromYaml(yaml);
    } on PackFormatException catch (e) {
      return e.problems;
    }
    return const [];
  }

  group('the limit group', () {
    test('reads a credit limit apart from what is owed', () {
      final result =
          parser.parse(
                sms(
                  'EX0002 Credit Ksh407.00 used. Owed Ksh871.12. '
                  'Limit Ksh5,000.00.',
                ),
              )
              as ParsedTransaction;
      expect(result.amountMinor, 40700);
      expect(result.owedMinor, 87112);
      expect(result.limitMinor, 500000);
    });

    test('is absent from a rule that does not capture it', () {
      final result = parser.parse(sms(testSentBody)) as ParsedTransaction;
      expect(result.limitMinor, isNull);
    });

    test('needs min_engine 0.7.0', () {
      final yaml = testPackYaml.replaceFirst(
        r'Bal Ksh(?<balance>[\d,]+\.\d{2})',
        r'Limit Ksh(?<limit>[\d,]+\.\d{2})',
      );
      expect(problemsFor(yaml), [
        'rules[0]: the limit group needs engine 0.7.0, but min_engine is '
            '0.1.0; set min_engine: 0.7.0',
      ]);
    });

    test('an engine older than 0.7.0 refuses a pack that uses it', () {
      expect(
        () => ParserPack.fromYaml(testObservationPackYaml, engine: '0.6.1'),
        throwsA(
          isA<PackEngineException>().having(
            (e) => e.minEngine,
            'minEngine',
            '0.7.0',
          ),
        ),
      );
    });
  });

  group('observations', () {
    test('are read in order', () {
      expect(pack.observations.map((o) => o.id), [
        'balance_enquiry',
        'credit_enquiry',
      ]);
      expect(ParserPack.fromYaml(testPackYaml).observations, isEmpty);
    });

    test('a balance enquiry is a balance at the time it prints, with no '
        'transaction', () {
      final result = parser.parse(
        sms('Your balance on 26/10/2026 09:15 was Ksh2,028.88.'),
      );
      expect(result, isA<BalanceObservation>());
      final o = result as BalanceObservation;
      expect(o.observationId, 'balance_enquiry');
      expect(o.balanceMinor, 202888);
      expect(o.balanceType, BalanceType.available);
      expect(o.owedMinor, isNull);
      expect(o.limitMinor, isNull);
      expect(o.currency, 'KES');
      expect(o.time, DateTime.utc(2026, 10, 26, 6, 15));
      expect(o.timeFromMessage, isTrue);
      expect(
        o.rawHash,
        hashMessageBody('Your balance on 26/10/2026 09:15 was Ksh2,028.88.'),
      );
      expect(o.accountInstitution, 'example_wallet');
    });

    test('an owed and limit enquiry keeps the limit apart from what is '
        'owed, and takes the time it was received', () {
      final o =
          parser.parse(
                sms(
                  'Credit owed Ksh460.05, due 20/11/2026. '
                  'Limit Ksh5,000.00.',
                ),
              )
              as BalanceObservation;
      expect(o.observationId, 'credit_enquiry');
      expect(o.owedMinor, 46005);
      expect(o.limitMinor, 500000);
      expect(o.balanceMinor, isNull);
      expect(o.balanceType, isNull, reason: 'no balance, so no balance type');
      expect(o.due, DateTime.utc(2026, 11, 19, 21));
      expect(o.time, received);
      expect(o.timeFromMessage, isFalse);
    });

    test('owing nothing is a figure of 0, not a missing figure', () {
      final o =
          parser.parse(sms('Credit owed Ksh0.00. Limit Ksh5,000.00.'))
              as BalanceObservation;
      expect(o.owedMinor, 0);
      expect(o.due, isNull);
    });

    test('a figure that does not read sends the message to review, never '
        'reads as none', () {
      final wide = ParserPack.fromYaml(
        testObservationPackYaml.replaceFirst(
          r'Credit owed Ksh(?<owed>[\d,]+\.\d{2})',
          r'Credit owed Ksh(?<owed>[\d,.]+)',
        ),
      );
      final result = SmsParser([
        wide,
      ]).parse(sms('Credit owed Ksh1.2.3. Limit Ksh5,000.00.'));
      expect(result, isA<Unmatched>());
      expect(
        (result as Unmatched).reason,
        'example_wallet/credit_enquiry: unreadable owed',
      );
    });

    test('an observation whose figures all print empty is unmatched', () {
      final loose = ParserPack.fromYaml(
        testObservationPackYaml.replaceFirst(
          r'was Ksh(?<balance>[\d,]+\.\d{2})\.$',
          r'was Ksh(?<balance>[\d,.]*)\.$',
        ),
      );
      final result = SmsParser([
        loose,
      ]).parse(sms('Your balance on 26/10/2026 09:15 was Ksh.'));
      expect((result as Unmatched).reason, contains('no figure was printed'));
    });

    test('rules win over observations, so an observation never hides a '
        'transaction', () {
      final wide = ParserPack.fromYaml(
        testObservationPackYaml
            .replaceFirst(r"'^Your balance on (?<time>", r"'(?<time>")
            .replaceFirst(
              r" was Ksh(?<balance>[\d,]+\.\d{2})\.$'",
              r".*Bal Ksh(?<balance>[\d,]+\.\d{2})\.$'",
            ),
      );
      final result = SmsParser([wide]).parse(sms(testSentBody));
      expect(result, isA<ParsedTransaction>());
    });

    test('observations win over notices', () {
      final wide = ParserPack.fromYaml(
        testObservationPackYaml.replaceFirst("'^Win big'", "'balance'"),
      );
      final result = SmsParser([
        wide,
      ]).parse(sms('Your balance on 26/10/2026 09:15 was Ksh2,028.88.'));
      expect(result, isA<BalanceObservation>());
    });

    test('a message no rule, observation or notice reads goes to review', () {
      expect(parser.parse(sms('Something else.')), isA<Unmatched>());
    });

    test('need min_engine 0.7.0', () {
      final yaml = testObservationPackYaml
          .replaceFirst('min_engine: 0.7.0\n', 'min_engine: 0.4.0\n')
          .replaceFirst(RegExp(r'  - id: credit_draw\n.*\n.*\n.*\n'), '');
      expect(
        problemsFor(yaml),
        contains(
          'observations: observations needs engine 0.7.0, but min_engine is '
          '0.4.0; set min_engine: 0.7.0',
        ),
      );
    });

    final cases = {
      'an observation that is not a mapping': (
        '  - id: balance_enquiry\n',
        '  - x\n  - id: balance_enquiry\n',
      ),
      'a duplicate observation id': (
        'id: credit_enquiry',
        'id: balance_enquiry',
      ),
      'a bad observation id': ('id: credit_enquiry', 'id: Credit-Enquiry'),
      'an unknown field': (
        'id: credit_enquiry',
        'id: credit_enquiry\n    type: bank',
      ),
      'an amount group': (
        r'(?<owed>[\d,]+\.\d{2})',
        r'(?<amount>[\d,]+\.\d{2})',
      ),
      'a pattern that does not compile': ("'^Credit owed", "'^(Credit owed"),
      'no figure captured': (
        r'was Ksh(?<balance>[\d,]+\.\d{2})',
        r'was Ksh([\d,]+\.\d{2})',
      ),
      'a balance type with no balance group': (
        r'was Ksh(?<balance>[\d,]+\.\d{2})',
        r'was Ksh(?<owed>[\d,]+\.\d{2})',
      ),
      'a due group with no due format': ('    due_format: dd/MM/yyyy\n', ''),
      'an institution that is this pack': (
        'id: credit_enquiry',
        'id: credit_enquiry\n    institution: example_wallet',
      ),
    };
    for (final MapEntry(key: name, value: (from, to)) in cases.entries) {
      test('rejects $name', () {
        expect(testObservationPackYaml, contains(from));
        expect(
          problemsFor(testObservationPackYaml.replaceFirst(from, to)),
          isNotEmpty,
        );
      });
    }

    test('observations must be a list', () {
      final yaml = testObservationPackYaml.replaceFirst(
        RegExp(r'observations:\n(?:  .*\n|    .*\n)*'),
        'observations: {}\n',
      );
      expect(problemsFor(yaml), ['observations: must be a list']);
    });
  });

  group('fixtures', () {
    const fixtures = '''
pack: example_wallet
samples:
  - name: balance enquiry
    sender: EXWALLET
    body: Your balance on 26/10/2026 09:15 was Ksh2,028.88.
    expect:
      observation: balance_enquiry
      balance_minor: 202888
      balance_type: available
      time: "2026-10-26T09:15:00+03:00"
  - name: credit enquiry
    sender: EXWALLET
    received_at: "2026-10-26T07:00:00Z"
    body: Credit owed Ksh460.05. Limit Ksh5,000.00.
    expect:
      observation: credit_enquiry
      owed_minor: 46005
      limit_minor: 500000
      time: "2026-10-26T07:00:00Z"
  - name: credit draw
    sender: EXWALLET
    body: EX0002 Credit Ksh407.00 used. Owed Ksh871.12. Limit Ksh5,000.00.
    expect:
      rule: credit_draw
      type: fuliza
      direction: out
      amount_minor: 40700
      receipt: EX0002
      owed_minor: 87112
      limit_minor: 500000
      time: "2026-01-01T09:00:00Z"
  - name: sent
    sender: EXWALLET
    body: EX0001 sent Ksh1,500.00 to JANE DOE on 26/10/2026 09:15. Fee Ksh15.00. Bal Ksh3,250.00.
    expect:
      rule: sent
      type: sent
      direction: out
      amount_minor: 150000
      fee_minor: 1500
      balance_minor: 325000
      receipt: EX0001
      counterparty: JANE DOE
      time: "2026-10-26T09:15:00+03:00"
  - name: alert
    sender: EXWALLET
    body: Ksh10.00 credited.
    expect:
      rule: alert
      type: bank
      direction: in
      amount_minor: 1000
      time: "2026-01-01T09:00:00Z"
  - name: promo
    sender: EXWALLET
    body: Win big today
    expect: {notice: promo}
''';

    test('an observation sample passes when every field matches', () {
      final report = PackFixtures.fromYaml(fixtures).run(pack);
      expect(report.failures, isEmpty);
      expect(report.passed, isTrue);
    });

    test('a figure left out of an observation sample must read as absent', () {
      final report = PackFixtures.fromYaml(
        fixtures.replaceFirst(
          '      limit_minor: 500000\n      time: "2026-10-26T07',
          '      time: "2026-10-26T07',
        ),
      ).run(pack);
      expect(report.failures, [
        'credit enquiry: limit_minor: expected null, got 500000',
      ]);
    });

    test('a limit left out of a transaction sample must read as absent', () {
      final report = PackFixtures.fromYaml(
        fixtures.replaceFirst(
          '      owed_minor: 87112\n      limit_minor: 500000\n',
          '      owed_minor: 87112\n',
        ),
      ).run(pack);
      expect(report.failures, [
        'credit draw: limit_minor: expected null, got 500000',
      ]);
    });

    test('a message read as another kind fails its observation sample', () {
      final report = PackFixtures.fromYaml(
        fixtures.replaceFirst(
          'body: Credit owed Ksh460.05. Limit Ksh5,000.00.',
          'body: Win big now',
        ),
      ).run(pack);
      expect(
        report.failures,
        contains(
          'credit enquiry: expected observation "credit_enquiry", got '
          'notice "promo"',
        ),
      );
      expect(
        report.failures,
        contains('observation "credit_enquiry" has no passing sample'),
      );
    });

    test('an observation sample may hold only observation fields', () {
      expect(
        () => PackFixtures.fromYaml(
          fixtures.replaceFirst(
            '      observation: balance_enquiry\n',
            '      observation: balance_enquiry\n      amount_minor: 1\n',
          ),
        ),
        throwsA(
          isA<PackFormatException>().having(
            (e) => e.problems,
            'problems',
            contains(
              'samples[0].expect.amount_minor: not a field of an observation',
            ),
          ),
        ),
      );
    });
  });
}
