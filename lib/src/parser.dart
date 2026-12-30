import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'money.dart';
import 'pack.dart';

/// An SMS as read from the phone's inbox.
class SmsMessage {
  /// Creates a message from [sender] with [body], received at [receivedAt].
  const SmsMessage({
    required this.sender,
    required this.body,
    required this.receivedAt,
  });

  /// The sender ID or number, e.g. `MPESA`.
  final String sender;

  /// The full message text.
  final String body;

  /// When the phone received the message. Used as the transaction time
  /// when the message itself prints none (Fuliza notices, for example).
  final DateTime receivedAt;
}

/// The outcome of parsing one message.
sealed class ParseResult {
  const ParseResult();
}

/// The message must be dropped without being stored: the sender is not one
/// of the user's selected accounts, or (as a [KnownNotice]) the pack knows
/// the message is not a transaction.
final class Ignored extends ParseResult {
  /// Creates an ignored result.
  const Ignored();
}

/// The sender is selected and no rule matched, but one of the pack's
/// [ParserPack.notices] did: the message is known not to be a transaction,
/// such as a declined card payment. Drop it without storing it or sending
/// it to the review inbox. Holds no raw text.
///
/// It is an [Ignored], so code written before notices existed drops it as
/// it drops other senders' messages. Match it before [Ignored] to tell the
/// two apart, for example to take a message that an older pack left in the
/// review inbox back out of it by [rawHash].
final class KnownNotice extends Ignored {
  /// Creates a known-notice result.
  const KnownNotice({
    required this.packId,
    required this.packVersion,
    required this.noticeId,
    required this.rawHash,
  });

  /// The pack that owns the sender.
  final String packId;

  /// The version of that pack.
  final String packVersion;

  /// The [PackNotice.id] that matched, e.g. `declined_card_payment`.
  final String noticeId;

  /// [hashMessageBody] of the body.
  final String rawHash;
}

/// The sender is selected, but no rule matched. The message goes to the
/// review inbox so the user can tag its fields once.
final class Unmatched extends ParseResult {
  /// Creates an unmatched result.
  const Unmatched({
    required this.packId,
    required this.message,
    required this.rawHash,
    required this.reason,
  });

  /// The pack that owns the sender.
  final String packId;

  /// The original message, kept only until the user reviews it.
  final SmsMessage message;

  /// [hashMessageBody] of the body.
  final String rawHash;

  /// Why no transaction was produced, for the review inbox and debugging.
  final String reason;
}

/// A message that reports figures on an account without money moving, such
/// as a balance or Fuliza enquiry, read by one of the pack's
/// [ParserPack.observations]. It is not a transaction: store it as what the
/// account showed at [time], never as money in or out. Holds no raw text.
final class BalanceObservation extends ParseResult {
  /// Creates an observation result.
  const BalanceObservation({
    required this.packId,
    required this.packVersion,
    required this.observationId,
    required this.currency,
    required this.time,
    required this.timeFromMessage,
    required this.rawHash,
    this.balanceMinor,
    this.balanceType,
    this.owedMinor,
    this.limitMinor,
    this.due,
    this.receipt,
    this.account,
    this.ownAccount,
    this.institution,
  });

  /// The pack and version that produced this result.
  final String packId;

  /// See [packId].
  final String packVersion;

  /// The [PackObservation.id] that matched, e.g. `fuliza_enquiry`.
  final String observationId;

  /// ISO 4217 code: the one printed with the figures, else the pack's.
  final String currency;

  /// When the account showed these figures, in UTC.
  final DateTime time;

  /// Whether [time] came from the message text rather than the time the
  /// phone received it.
  final bool timeFromMessage;

  /// [hashMessageBody] of the body.
  final String rawHash;

  /// The account's balance in minor units, if stated.
  final int? balanceMinor;

  /// What [balanceMinor] is. Null exactly when [balanceMinor] is.
  final BalanceType? balanceType;

  /// A debt's total owed in minor units, if stated.
  final int? owedMinor;

  /// A credit limit in minor units, if stated: what may be borrowed, never
  /// what is owed.
  final int? limitMinor;

  /// When [owedMinor] is due, as the start of that day in the pack's offset.
  final DateTime? due;

  /// The institution's reference for the enquiry, if printed.
  final String? receipt;

  /// An account number or reference, as printed.
  final String? account;

  /// The account holder's own account number, as printed.
  final String? ownAccount;

  /// The pack id of the institution whose account this is, when it is not
  /// [packId]'s own. Null for the pack's own accounts.
  final String? institution;

  /// The institution whose account showed these figures: [institution], or
  /// else [packId].
  String get accountInstitution => institution ?? packId;
}

/// A message parsed into a transaction. Holds no raw text.
final class ParsedTransaction extends ParseResult {
  /// Creates a parsed transaction.
  const ParsedTransaction({
    required this.packId,
    required this.packVersion,
    required this.ruleId,
    required this.type,
    required this.direction,
    required this.amountMinor,
    required this.currency,
    required this.time,
    required this.timeFromMessage,
    required this.rawHash,
    this.feeMinor,
    this.balanceMinor,
    this.balanceType,
    this.receipt,
    this.counterparty,
    this.account,
    this.ownAccount,
    this.owedMinor,
    this.limitMinor,
    this.due,
    this.institution,
  });

  /// The pack and version that produced this result.
  final String packId;

  /// See [packId].
  final String packVersion;

  /// The rule that matched.
  final String ruleId;

  /// The kind of transaction.
  final TransactionType type;

  /// Which way money moved.
  final Direction direction;

  /// Amount in minor units (cents). Never a floating-point value.
  final int amountMinor;

  /// ISO 4217 currency code: the one printed with the amount, else the
  /// pack's.
  final String currency;

  /// Transaction time in UTC.
  final DateTime time;

  /// Whether [time] came from the message text rather than the time the
  /// phone received it.
  final bool timeFromMessage;

  /// SHA-256 of the message body, so the raw text can be discarded.
  final String rawHash;

  /// Transaction cost in minor units, if the message states one.
  final int? feeMinor;

  /// Account balance after the transaction in minor units, if stated.
  final int? balanceMinor;

  /// What [balanceMinor] is: available, ledger or unspecified, as the
  /// message words it. Null exactly when [balanceMinor] is.
  final BalanceType? balanceType;

  /// The institution's reference, e.g. an M-Pesa receipt number.
  final String? receipt;

  /// The other party as printed (name, till or paybill name).
  final String? counterparty;

  /// A phone number, account number or paybill account reference, as
  /// printed (often masked by the institution).
  final String? account;

  /// The account holder's own account number, as printed: usually masked,
  /// with a few digits at the start and the end (`0170*****4321`). Tells
  /// two accounts at the same institution apart.
  final String? ownAccount;

  /// A debt's total still owed after this message, in minor units, such as
  /// "Total Fuliza M-PESA outstanding amount". It includes charges the
  /// lender added since its last message.
  final int? owedMinor;

  /// A credit limit in minor units, such as Fuliza's, if stated: what may
  /// be borrowed, never what is owed.
  final int? limitMinor;

  /// When [owedMinor] is due, as the start of that day in the pack's offset.
  final DateTime? due;

  /// The pack id of the institution whose account the money moved on, when
  /// it is not [packId]'s own: a bank's confirmation of an M-Pesa payment
  /// is `mpesa`. Null for the pack's own accounts.
  final String? institution;

  /// The institution whose account this moved money on: [institution], or
  /// else [packId].
  String get accountInstitution => institution ?? packId;

  /// Key for matching this SMS against later statement imports: receipt,
  /// amount and time to the minute (statements rarely carry seconds).
  String get dedupeKey =>
      dedupeKeyFor(receipt: receipt, amountMinor: amountMinor, time: time);
}

/// Builds the dedupe key shared by SMS and statement imports.
String dedupeKeyFor({
  required String? receipt,
  required int amountMinor,
  required DateTime time,
}) {
  final t = time.toUtc();
  String two(int v) => v.toString().padLeft(2, '0');
  final minute =
      '${t.year.toString().padLeft(4, '0')}-${two(t.month)}-'
      '${two(t.day)}T${two(t.hour)}:${two(t.minute)}Z';
  return '${receipt?.toUpperCase() ?? ''}|$amountMinor|$minute';
}

/// SHA-256 (hex) of a message body as UTF-8.
String hashMessageBody(String body) =>
    sha256.convert(utf8.encode(body)).toString();

/// Routes messages to packs by sender. Senders not covered are ignored.
class SenderFilter {
  /// Builds a filter for the selected [packs].
  ///
  /// Throws [ArgumentError] if two packs claim the same sender ID.
  SenderFilter(Iterable<ParserPack> packs) {
    for (final pack in packs) {
      for (final sender in pack.senders) {
        final key = normalise(sender);
        final existing = _bySender[key];
        if (existing != null && existing.id != pack.id) {
          throw ArgumentError(
            'Sender "$sender" is claimed by both ${existing.id} and ${pack.id}',
          );
        }
        _bySender[key] = pack;
      }
    }
  }

  final _bySender = <String, ParserPack>{};

  /// The pack for [sender], or `null` if the message should be ignored.
  ParserPack? packFor(String sender) => _bySender[normalise(sender)];

  /// Sender IDs compare case-insensitively and ignore surrounding spaces.
  static String normalise(String sender) => sender.trim().toUpperCase();
}

/// Parses messages from the user's selected accounts.
class SmsParser {
  /// Creates a parser for the selected [packs] (one per ticked account).
  SmsParser(Iterable<ParserPack> packs) : _filter = SenderFilter(packs);

  final SenderFilter _filter;

  /// Parses [message] into a [ParsedTransaction], a [BalanceObservation]
  /// when it reports figures with no money moving, an [Unmatched] message
  /// for the review inbox, a [KnownNotice] when the pack knows the message
  /// is not a transaction, or [Ignored] when the sender is not selected.
  ///
  /// Rules are tried first, then observations, then notices, so neither an
  /// observation nor a notice hides a transaction.
  ParseResult parse(SmsMessage message) {
    final pack = _filter.packFor(message.sender);
    if (pack == null) return const Ignored();
    final rawHash = hashMessageBody(message.body);

    for (final rule in pack.rules) {
      final match = rule.pattern.firstMatch(message.body);
      if (match == null) continue;
      return _build(pack, rule, match, message, rawHash);
    }
    for (final observation in pack.observations) {
      final match = observation.pattern.firstMatch(message.body);
      if (match == null) continue;
      return _observe(pack, observation, match, message, rawHash);
    }
    for (final notice in pack.notices) {
      if (!notice.pattern.hasMatch(message.body)) continue;
      return KnownNotice(
        packId: pack.id,
        packVersion: pack.version,
        noticeId: notice.id,
        rawHash: rawHash,
      );
    }
    return Unmatched(
      packId: pack.id,
      message: message,
      rawHash: rawHash,
      reason: 'No rule in ${pack.id} ${pack.version} matched',
    );
  }

  ParseResult _build(
    ParserPack pack,
    PackRule rule,
    RegExpMatch match,
    SmsMessage message,
    String rawHash,
  ) {
    String? group(String name) {
      if (!match.groupNames.contains(name)) return null;
      final value = match.namedGroup(name)?.trim();
      return value == null || value.isEmpty ? null : value;
    }

    Unmatched fail(String reason) => Unmatched(
      packId: pack.id,
      message: message,
      rawHash: rawHash,
      reason: '${pack.id}/${rule.id}: $reason',
    );

    final amountText = group('amount');
    final amount = amountText == null ? null : parseMinorUnits(amountText);
    if (amount == null) return fail('unreadable amount "$amountText"');

    int? optionalMoney(String name) {
      final text = group(name);
      return text == null ? null : parseMinorUnits(text);
    }

    final fee = optionalMoney('fee');
    final balance = optionalMoney('balance');
    final limit = optionalMoney('limit');
    if (group('limit') != null && limit == null) {
      return fail('unreadable limit');
    }
    // A rule that settles the debt leaves nothing owed when no total is
    // printed.
    final owed = optionalMoney('owed') ?? (rule.settles ? 0 : null);
    if (group('owed') != null && owed == null) return fail('unreadable owed');
    DateTime? due;
    final dueText = group('due');
    if (dueText != null && rule.dueFormat != null) {
      due = rule.dueFormat!.parse(dueText, utcOffset: pack.utcOffset);
      if (due == null) return fail('unreadable due date "$dueText"');
    }
    if (group('fee') != null && fee == null) return fail('unreadable fee');
    if (group('balance') != null && balance == null) {
      return fail('unreadable balance');
    }

    final currencyText = group('currency');
    final currency = currencyText == null
        ? pack.currency
        : currencyCode(currencyText);
    if (currency == null) return fail('unknown currency "$currencyText"');

    var direction = rule.direction;
    if (direction == null) {
      final text = group('direction')?.toLowerCase();
      direction = text == null ? null : rule.directionValues[text];
      if (direction == null) return fail('unknown direction "$text"');
    }

    var time = message.receivedAt.toUtc();
    final timeText = group('time');
    final format = rule.timeFormat;
    if (timeText != null && format != null) {
      final parsed = format.parse(timeText, utcOffset: pack.utcOffset);
      if (parsed == null) return fail('unreadable time "$timeText"');
      time = parsed;
    }

    return ParsedTransaction(
      packId: pack.id,
      packVersion: pack.version,
      ruleId: rule.id,
      type: rule.type,
      direction: direction,
      amountMinor: amount,
      currency: currency,
      time: time,
      timeFromMessage: timeText != null,
      rawHash: rawHash,
      feeMinor: fee,
      balanceMinor: balance,
      balanceType: balance == null ? null : rule.balanceType,
      receipt: group('receipt'),
      // Names are often printed with two spaces between words.
      counterparty: group('counterparty')?.replaceAll(_spaces, ' '),
      account: group('account'),
      ownAccount: group('own_account'),
      owedMinor: owed,
      limitMinor: limit,
      due: due,
      institution: rule.institution,
    );
  }

  ParseResult _observe(
    ParserPack pack,
    PackObservation observation,
    RegExpMatch match,
    SmsMessage message,
    String rawHash,
  ) {
    String? group(String name) {
      if (!match.groupNames.contains(name)) return null;
      final value = match.namedGroup(name)?.trim();
      return value == null || value.isEmpty ? null : value;
    }

    Unmatched fail(String reason) => Unmatched(
      packId: pack.id,
      message: message,
      rawHash: rawHash,
      reason: '${pack.id}/${observation.id}: $reason',
    );

    // Each figure the message prints must read; a figure that does not is
    // never taken as none.
    final figures = <String, int?>{};
    for (final name in observationFigures) {
      final text = group(name);
      final value = text == null ? null : parseMinorUnits(text);
      if (text != null && value == null) return fail('unreadable $name');
      figures[name] = value;
    }
    if (figures.values.every((v) => v == null)) {
      return fail('no figure was printed');
    }

    DateTime? due;
    final dueText = group('due');
    if (dueText != null && observation.dueFormat != null) {
      due = observation.dueFormat!.parse(dueText, utcOffset: pack.utcOffset);
      if (due == null) return fail('unreadable due date "$dueText"');
    }

    final currencyText = group('currency');
    final currency = currencyText == null
        ? pack.currency
        : currencyCode(currencyText);
    if (currency == null) return fail('unknown currency "$currencyText"');

    var time = message.receivedAt.toUtc();
    final timeText = group('time');
    final format = observation.timeFormat;
    if (timeText != null && format != null) {
      final parsed = format.parse(timeText, utcOffset: pack.utcOffset);
      if (parsed == null) return fail('unreadable time "$timeText"');
      time = parsed;
    }

    final balance = figures['balance'];
    return BalanceObservation(
      packId: pack.id,
      packVersion: pack.version,
      observationId: observation.id,
      currency: currency,
      time: time,
      timeFromMessage: timeText != null,
      rawHash: rawHash,
      balanceMinor: balance,
      balanceType: balance == null ? null : observation.balanceType,
      owedMinor: figures['owed'],
      limitMinor: figures['limit'],
      due: due,
      receipt: group('receipt'),
      account: group('account'),
      ownAccount: group('own_account'),
      institution: observation.institution,
    );
  }
}

final _spaces = RegExp(r'\s+');

/// The ISO 4217 code for a currency as printed in a message: `KES`, `Ksh`,
/// `Kshs` and `KSh.` are all KES; any other three letters are taken as a
/// code. Null when [printed] is none of these.
String? currencyCode(String printed) {
  final letters = printed.replaceAll('.', '').trim().toUpperCase();
  if (letters == 'KSH' || letters == 'KSHS') return 'KES';
  return RegExp(r'^[A-Z]{3}$').hasMatch(letters) ? letters : null;
}
