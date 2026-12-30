# Example messages

Every sample message the packs are tested with, generated from `packs/*/fixtures.yaml` by `tool/message_examples.dart`. Do not edit; regenerate with `dart run tool/message_examples.dart`.

All samples are synthetic: fake names, masked fake numbers and made-up receipts, written in the shape of real alerts. "Review inbox" means no rule reads the message, so the person checks it once; "dropped" means a notice in the pack knows it is not a transaction, so the app drops it without asking; "no money moved" means an observation reads what the account showed, such as a balance enquiry, and adds no transaction.

- [Airtel Money](#airtel-money)
- [Co-operative Bank](#co-operative-bank)
- [Equity Bank](#equity-bank)
- [Etica Capital](#etica-capital)
- [I&M Bank](#im-bank)
- [KCB](#kcb)
- [Loop](#loop)
- [M-Pesa](#m-pesa)
- [NCBA Bank](#ncba-bank)
- [Standard Chartered](#standard-chartered)

## Airtel Money

Pack `airtel_money` 0.2.0 · senders `AirtelMoney` · rules `received`, `bundle`

**receive money from M-Pesa, with the sender's reference** (`AirtelMoney` → `received` · money in)

```text
TID:TJA0000040. Received Ksh 100 from JOHN KAMAU DOE 254711000000 on 14/11/26 03:00 PM. Bal:Ksh 220.0 Sender TID:TJA0000037.
```

**buy a bundle** (`AirtelMoney` → `bundle` · money out)

```text
10000000001 Confirmed. Bundle purchase successful of Ksh 20 via Airtel Networks Kenya Ltd on 15/11/26 at 06:01 PM. Bal: Ksh 0.0.
```

**an unknown alert goes to the review inbox** (`AirtelMoney` → review inbox)

```text
Example alert: Ksh 500.00 sent to JANE DOE 0700000001 on 26/10/2026 at 09:15. Balance Ksh 1,500.00. TID EX0000000001.
```

**the sender is matched in any case** (`AIRTELMONEY` → review inbox)

```text
Example alert: Ksh 1,000.00 received from JOHN KAMAU 0700000002 on 26/10/2026 at 10:02. Balance Ksh 2,500.00. TID EX0000000002.
```

**a promotion goes to the review inbox** (`AirtelMoney` → review inbox)

```text
Get 2GB Data Bundle for Ksh 50 only today! Dial *000# to buy.
```

## Co-operative Bank

Pack `co_op_bank` 0.2.0 · senders `CoopBank` · rules `card_withdrawal`, `card_payment`, `paybill_sent` · notices `card_enquiry`

**money sent to M-Pesa is left to M-Pesa's own message** (`CoopBank` → review inbox)

```text
Dear JANE, You have received Kes 45000 on your M-pesa from SAMPLE COMMUNITY CHURCH.Bank Ref:CBK000000000001.Mpesa Ref:MPX00000001.
```

**sender in capitals** (`COOPBANK` → `card_payment` · money out)

```text
Dear ALEX, Card PAYMENT transaction dated 28-OCT-2026 12:05:10 of KES 450  SAMPLE SHOP>NAIROBI KE Was Successful.Enquiries 0000000000.
```

**withdraw cash from a branch ATM** (`CoopBank` → `card_withdrawal` · money out)

```text
Dear ALEX, Card CASH transaction dated 31-OCT-2026 17:47:25 of KES 40000  EXAMPLEBRANCH001>NAIROBI KE Was Successful.Enquiries 0000000000.
```

**pay a merchant by card** (`CoopBank` → `card_payment` · money out)

```text
Dear ALEX, Card PAYMENT transaction dated 27-OCT-2026 19:17:46 of KES 1790  SAMPLE MEDICAL>NAIROBI KE Was Successful.Enquiries 0000000000.
```

**send money to a paybill** (`CoopBank` → `paybill_sent` · money out)

```text
Dear JANE DOE, you have sent Ksh. 60.0 to SAMPLE COMMUNITY CHURCH for 12345 on 10/25/2026 at 11:03:49. MPESA Ref. MPX00000002.
```

**balance enquiry is not a transaction** (`CoopBank` → notice `card_enquiry` · dropped)

```text
Dear ALEX, Card BAL ENQ transaction dated 28-OCT-2026 11:49:57 of KES 0 EXAMPLEBRANCH001>NAIROBI KE Was Successful.Enquiries 0000000000.
```

**statement request is not a transaction** (`CoopBank` → notice `card_enquiry` · dropped)

```text
Dear ALEX, Card STM REQ transaction dated 05-OCT-2026 18:30:26 of KES 0 EXAMPLEBRANCH001>NAIROBI KE Was Successful.Enquiries 0000000000.
```

## Equity Bank

Pack `equity` 0.2.0 · senders `Equity Bank`, `EQUITYBANK`, `EQUITY_BANK` · rules `wallet_transfer`, `received`

**send to a mobile wallet** (`Equity Bank` → `wallet_transfer` · money out)

```text
Your transaction of Kshs. 200.0  has been credited to  254700000001  JANE DOE. Ref.  EQA0000000000001. MPESA Ref.  TJA0000001 on  26/10/2026 at 09:15:30.
```

**receive into the account** (`EQUITYBANK` → `received` · money in)

```text
You have received 2000.00 KES from EXAMPLE TRADERS 0********1111 to your Equity account 0********1234. Ref. EQB0000000000002 on 12 Sep 2026 at 14:05 EAT
```

**receive into a USD account** (`EQUITYBANK` → `received` · money in)

```text
You have received 1,500.00 USD from EXAMPLE EMPLOYER LTD to your Equity account 0********8765. Ref. EQB0000000000003 on 3 Nov 2026 at 09:00 EAT
```

**service notice goes to the review inbox** (`EQUITY_BANK` → review inbox)

```text
Dear Customer, Equity mobile banking will be briefly unavailable tonight from 11:00 PM for planned maintenance.
```

## Etica Capital

Pack `etica` 0.1.0 · senders `ETICALTD` · rules `payout`

**withdraw from the fund to M-Pesa** (`ETICALTD` → `payout` · money out)

```text
Dear esteemed client,
Your payment of KES 400.00 to 0700000000 - JANE WANJIRU DOE  from account 000000M (EMMF - KES) has been processed successfully. Transaction ref: TJA0000035
```

**withdraw from the fund, on one line** (`ETICALTD` → `payout` · money out)

```text
Dear esteemed client, Your payment of KES 1,000.00 to 0711000000 - JOHN DOE from account 000000M (EMMF - KES) has been processed successfully. Transaction ref: TJA0000047
```

**a statement notice goes to the review inbox** (`ETICALTD` → review inbox)

```text
Dear esteemed client, your monthly statement for account 000000M is ready. Log in to view it.
```

## I&M Bank

Pack `im_bank` 0.3.0 · senders `I&M` · rules `account_alert`

**account debited** (`I&M` → `account_alert` · money out)

```text
Dear Customer, your account 0000****001 has been debited with KES 2,500.00 on 26-Oct-2026 14:05. Ref: IMB000000001. Avail. bal KES 10,000.00.
```

**account credited** (`I&M` → `account_alert` · money in)

```text
Dear Customer, your account 0000****001 has been credited with KES 45,000.00 on 28-Oct-2026 08:30. Ref: IMB000000002. Avail. bal KES 55,000.00.
```

**EUR account credited** (`I&M` → `account_alert` · money in)

```text
Dear Customer, your account 0000****002 has been credited with EUR 2,000.00 on 03-Nov-2026 09:00. Ref: IMB000000003. Avail. bal EUR 2,450.00.
```

## KCB

Pack `kcb` 0.5.0 · senders `KCB` · rules `loan_repayment`, `account_movement`, `mpesa_paybill`, `mpesa_received`, `pesalink_sent`, `card_payment`, `account_alert`, `wallet_transfer`, `account_named` · notices `declined_card_payment`

**repay a salary advance from the KCB account** (`KCB` → `loan_repayment` · money out)

```text
Dear JANE AKINYI DOE, KES 12000.00 was debited from your KCB account to repay your KCB Salary Advance 100000001. The loan has been partially paid. Your loan balance is KES 48500.25, next instalment is due on 15/12/2026. Pay the loan to borrow again.
```

**money in through KCB Mobi, such as from M-Pesa paybill** (`KCB` → `account_movement` · money in)

```text
Dear Customer, your acc 1234567890 has been credited KES 12,000.00 Mobi at KCB DATA PROCESSING CENTRE at 19:45:10 on 05 NOV 2026. For any queries call KCB on  +254700000000
```

**account debited for an outgoing PesaLink** (`KCB` → `account_movement` · money out)

```text
Dear Customer, your acc 1234567890 has been debited KES 8,000.00 Pesalink Outgoing at KCB DATA PROCESSING CENTRE at 10:12:30 on 06 NOV 2026. For any queries call KCB on  +254700000000
```

**a direct credit, such as a salary or EFT** (`KCB` → `account_movement` · money in)

```text
Dear Customer, your acc 1234567890 has been credited KES 8,940.00 Direct Credits at KCB DATA PROCESSING CENTRE at 10:08:05 on 06 NOV 2026. For any queries call KCB on  +254700000000
```

**M-Pesa paid to KCB paybill, confirmed by KCB** (`KCB` → `mpesa_paybill` · money out)

```text
Ksh 12000.00 sent to KCB Pay Bill 522522 for account 123***7890 JANE AKINYI DOE has been received on 05/11/2026 at 07:45 PM. M-PESA ref TJA0000020. To reverse this transaction, SMS this message to 16120
```

**money from someone's KCB account into M-Pesa** (`KCB` → `mpesa_received` · money in)

```text
KCB0000000000021 Confirmed.  KES 2,500.00 received from MARY WAMBUI DOE - 987****654 on 2026-11-07 03:15:20 PM via KCB.
```

**send to another bank over PesaLink** (`KCB` → `pesalink_sent` · money out)

```text
0001000720261106101500abcd1234 Completed. Your SEND TO PESALINK request of KES 8,000.00 from 123****890 to 555****321 - JANE AKINYI DOE at 2026-11-06 10:15:00 AM has been processed successfully. Transaction cost KES 15.00  Incl. Tax Amount KES 2.00. Pata extra cash with a flexible Mobile Loan of up to KES 100K. Dial *000# or use the KCB App.
```

**card payment in another currency** (`KCB` → `card_payment` · money out)

```text
USD 42.50 transaction made on KCB card 4111***0007 at example-store.co on 22/10/2026 21:05pm, Avail balance KES 2,310.40 Enquiries call +254700000000. Pata extra cash with a flexible Mobile Loan. Dial *000# or use the KCB App to check limit.
```

**card payment to a merchant shown as a phone number** (`KCB` → `card_payment` · money out)

```text
USD 9.99 transaction made on KCB card 4111***0007 at +10000000000 on 23/10/2026 08:30am, Avail balance KES 1,000.00 Enquiries call +254700000000.
```

**declined card payment is not a transaction** (`KCB` → notice `declined_card_payment` · dropped)

```text
USD 3.50 transaction made on KCB card 4111***0007 at example-store.co on 21/10/2026 20:41pm has been declined. Reason - Insufficient funds.Balance KESKES 0.00. Queries call +254700000000. Pata extra cash with a flexible Mobile Loan. Dial *000# or use
```

**declined card payment in shillings, morning time** (`KCB` → notice `declined_card_payment` · dropped)

```text
KES 1,250.00 transaction made on KCB card 4111***0007 at EXAMPLE GROCERS on 02/11/2026 09:05am has been declined. Reason - Insufficient funds.Balance KES 120.00. Queries call +254711087000.
```

**account debited** (`KCB` → `account_alert` · money out)

```text
Dear Customer, KES 3,000.00 has been debited from your account ****0001 on 26/10/2026 at 15:20. Transaction Ref: KCB0000000001. Your available balance is KES 7,000.00.
```

**account credited** (`KCB` → `account_alert` · money in)

```text
Dear Customer, KES 12,500.50 has been credited to your account ****0001 on 27/10/2026 at 09:00. Transaction Ref: KCB0000000002. Your available balance is KES 19,500.50.
```

**USD account debited** (`KCB` → `account_alert` · money out)

```text
Dear Customer, USD 250.00 has been debited from your account ****0002 on 03/11/2026 at 10:15. Transaction Ref: KCB0000000009. Your available balance is USD 1,250.00.
```

**send to a mobile wallet** (`KCB` → `wallet_transfer` · money out)

```text
KCB0000000000003  KES 1,000.00 sent from 123****456 to 254****789 - JANE DOE on 2026-10-26 09:15:00 AM. M-PESA REF: TJA0000001
```

**send to a mobile wallet with no M-Pesa ref printed** (`KCB` → `wallet_transfer` · money out)

```text
KCB0000000000031  KES 500.00 sent from 123****456 to 254****789 - JANE DOE on 2026-10-27 10:20:00 AM.
```

**named account credited** (`KCB` → `account_named` · money in)

```text
Dear JANE, your KCB A/C ****1234 has been credited with KES 2,000.00 from JOHN KAMAU on 26/10/2026 at 9:15 PM. Ref: KCB0000000004. Avail Bal KES 9,000.00
```

**balance enquiry goes to the review inbox** (`KCB` → review inbox)

```text
Dear Customer, your account balance is KES 19,500.50 as at 27/10/2026 10:00.
```

## Loop

Pack `loop` 0.1.1 · senders `NCBALOOP`, `NCBA_LOOP` · rules none yet (review-only)

**a payment alert goes to the review inbox** (`NCBALOOP` → review inbox)

```text
Example alert: KES 1,000.00 paid to EXAMPLE STORES on 26/10/2026 at 09:15. Ref EX00000001.
```

**the other sender ID is read too** (`NCBA_LOOP` → review inbox)

```text
Example alert: KES 2,500.00 received from JANE DOE on 26/10/2026 at 10:02. Ref EX00000002.
```

## M-Pesa

Pack `mpesa` 0.5.1 · senders `MPESA` · rules `ziidi_deposit`, `airtel_money_sent`, `paybill`, `sent`, `ziidi_withdraw`, `received`, `pochi_received`, `till`, `withdrawal`, `airtime`, `fuliza`, `fuliza_repayment_full`, `fuliza_repayment`, `reversal`, `mshwari_deposit`, `mshwari_withdraw`, `airtime_other`, `deposit`

**send money to a person** (`MPESA` → `sent` · money out)

```text
TJA0000001 Confirmed. Ksh1,500.00 sent to JANE DOE 0700***001 on 26/10/26 at 9:15 AM. New M-PESA balance is Ksh3,250.00. Transaction cost, Ksh15.00. Amount you can transact within the day is 498,500.00.
```

**pay a bill** (`MPESA` → `paybill` · money out)

```text
TJA0000002 Confirmed. Ksh1,200.00 sent to EXAMPLE POWER LTD for account 1234567890 on 26/10/26 at 11:30 AM New M-PESA balance is Ksh2,035.00. Transaction cost, Ksh15.00.Amount you can transact within the day is 497,300.00.
```

**receive money from a person** (`MPESA` → `received` · money in)

```text
TJA0000003 Confirmed.You have received Ksh2,000.00 from JOHN KAMAU 0700***002 on 26/10/26 at 10:02 AM  New M-PESA balance is Ksh4,035.00.
```

**receive money from an organisation** (`MPESA` → `received` · money in)

```text
TJA0000010 Confirmed.You have received Ksh5,000.00 from EXAMPLE SACCO on 27/10/26 at 8:05 AM New M-PESA balance is Ksh8,904.50.
```

**pay a till** (`MPESA` → `till` · money out)

```text
TJA0000004 Confirmed. Ksh350.00 paid to EXAMPLE GROCERS. on 26/10/26 at 1:45 PM.New M-PESA balance is Ksh3,685.00. Transaction cost, Ksh0.00. Amount you can transact within the day is 496,950.00.
```

**withdraw cash at an agent** (`MPESA` → `withdrawal` · money out)

```text
TJA0000005 Confirmed.on 26/10/26 at 5:10 PMWithdraw Ksh1,000.00 from 123456 - EXAMPLE AGENT SHOP NAIROBI New M-PESA balance is Ksh2,656.00. Transaction cost, Ksh29.00.
```

**buy airtime** (`MPESA` → `airtime` · money out)

```text
TJA0000006 confirmed.You bought Ksh100.00 of airtime on 26/10/26 at 7:00 PM.New M-PESA balance is Ksh2,556.00. Transaction cost, Ksh0.00.
```

**Fuliza draw uses the received time** (`MPESA` → `fuliza` · money in)

```text
TJA0000007 Confirmed. Fuliza M-Pesa amount is Ksh 150.00. Access Fee charged Ksh 1.50. Total Fuliza M-Pesa outstanding amount is Ksh 151.50 due on 25/11/26. To check daily charges, Dial *000*0#OK Select Query Charges
```

**Fuliza draw with daily charges in the total owed** (`MPESA` → `fuliza` · money in)

```text
TJA0000020 Confirmed. Fuliza M-PESA amount is Ksh 20.00. Access Fee charged Ksh 0.20. Total Fuliza M-PESA outstanding amount is Ksh168.50 due on 13/12/26. To check daily charges, Dial *000#OK Select Query Charges
```

**Fuliza repayment** (`MPESA` → `fuliza_repayment_full` · money out)

```text
TJA0000008 Confirmed. Ksh 151.50 from your M-PESA has been used to fully pay your outstanding Fuliza M-PESA. Available Fuliza M-PESA limit is Ksh 2,000.00. M-PESA balance is Ksh8,753.00.
```

**Fuliza repayment, mixed case** (`MPESA` → `fuliza_repayment_full` · money out)

```text
TJA0000021 Confirmed. Ksh 101.00 from your M-Pesa has been used to fully pay your outstanding Fuliza M-Pesa. Available Fuliza M-Pesa limit is Ksh 2,000.00. M-Pesa balance is Ksh1,899.00.
```

**Fuliza partial repayment, outstanding amount** (`MPESA` → `fuliza_repayment` · money out)

```text
TJA0000022 Confirmed. Ksh 50.00 from your M-PESA has been used to partially pay your outstanding Fuliza M-PESA amount. Available Fuliza M-PESA limit is Ksh 1,050.00. M-PESA balance is Ksh0.00.
```

**reversal of a send** (`MPESA` → `reversal` · money in)

```text
TJA0000009 Confirmed. Reversal of transaction TJA0000001 has been successfully reversed  on 26/10/26 at 8:00 PM and Ksh1,500.00 is credited to your M-PESA account. New M-PESA account balance is Ksh4,056.00.
```

**send with two spaces in the name and no phone** (`MPESA` → `sent` · money out)

```text
TJA0000010 Confirmed. Ksh300.00 sent to MARY  ATIENO on 26/10/26 at 9:20 AM. New M-PESA balance is Ksh2,950.00. Transaction cost, Ksh0.00. Amount you can transact within the day is 498,200.00.
```

**receive from a bank with its short code** (`MPESA` → `received` · money in)

```text
TJA0000011 Confirmed.You have received Ksh5,000.00 from EXAMPLE BANK 1 522522 on 26/10/26 at 10:10 AM New M-PESA balance is Ksh9,035.00.  Separate personal and business funds through Pochi la Biashara on *334#.
```

**receive with a greeting before the receipt** (`MPESA` → `received` · money in)

```text
Congratulations! TJA0000012 confirmed.You have received Ksh800.00 from EXAMPLE WALLET B2C. on 26/10/26 at 10:15 AM.New M-PESA balance is Ksh9,835.00.
```

**deposit cash at an agent** (`MPESA` → `deposit` · money in)

```text
TJA0000013 Confirmed. On 26/10/26 at 2:30 PM Give Ksh2,000.00 cash to EXAMPLE AGENT SHOP New M-PESA balance is Ksh10,806.00.
```

**buy airtime for another number** (`MPESA` → `airtime_other` · money out)

```text
TJA0000014 Confirmed.Ksh50.00 of airtime for 0700000003 on 26/10/26 at 3:05 PM  New M-PESA balance is Ksh10,656.00.
```

**Fuliza draw in capitals** (`MPESA` → `fuliza` · money in)

```text
TJA0000015 Confirmed. Fuliza M-PESA amount is Ksh 250.00. Access Fee charged Ksh 2.50. Total Fuliza M-PESA outstanding amount is Ksh 1794.51 due on 25/11/26. To check daily charges, Dial *334#OK Select Fuliza M-PESA to Query Charges.
```

**move to M-Shwari** (`MPESA` → `mshwari_deposit` · money out)

```text
TJA0000016 Confirmed.Ksh500.00 transferred to M-Shwari account on 26/10/26 at 4:00 PM. M-PESA balance is Ksh247.50 .New M-Shwari saving account balance is Ksh1,500.00. Transaction cost Ksh.0.00
```

**move from M-Shwari** (`MPESA` → `mshwari_withdraw` · money in)

```text
TJA0000017 Confirmed.Ksh200.00 transferred from M-Shwari account on 26/10/26 at 4:10 PM. M-Shwari balance is Ksh1,300.00 .M-PESA balance is Ksh447.50 .Transaction cost Ksh.0.00
```

**reversal taken back from the recipient** (`MPESA` → `reversal` · money out)

```text
TJA0000018  confirmed. Reversal of transaction TJA0000011 has been successfully reversed  on 26/10/26  at 5:00 PM and Ksh300.00 is debited from your M-PESA account. New M-PESA account balance is Ksh147.50.
```

**M-Shwari balance goes to the review inbox** (`MPESA` → review inbox)

```text
TJA0000019 Confirmed . Your M-Shwari Deposit Account balance is Ksh1,300.00 .Transaction cost Ksh 0.00.
```

**service notice goes to the review inbox** (`MPESA` → review inbox)

```text
Dear Customer, M-PESA services will be briefly unavailable tonight from 11:00 PM for planned maintenance.
```

**save into Ziidi** (`MPESA` → `ziidi_deposit` · money out)

```text
TJA0000030 Confirmed. Ksh1,000.00 sent to ZIIDI on 12/11/26 at 2:30 PM New M-PESA balance is Ksh50.00. Transaction cost, Ksh0.00.Amount you can transact within the day is 499,000.00. Save with Ziidi on *000#.
```

**withdraw from Ziidi** (`MPESA` → `ziidi_withdraw` · money in)

```text
TJA0000031 Confirmed.You have received Ksh600.00 from ZIIDI on 13/11/26 5:03 PM. New M-PESA balance is Ksh650.00.  See all your balances now https://example.com/x.
```

**withdraw from M-Shwari into M-Pesa** (`MPESA` → `mshwari_withdraw` · money in)

```text
TJA0000033 Confirmed.Ksh500.00 transferred from M-Shwari account on 13/11/26 at 10:00 AM. M-Shwari balance is Ksh1,000.00 .M-PESA balance is Ksh1,500.50 .Transaction cost Ksh.0.00
```

**save into M-Shwari** (`MPESA` → `mshwari_deposit` · money out)

```text
TJA0000034 Confirmed.Ksh300.00 transferred to M-Shwari account on 13/11/26 at 10:30 AM. M-PESA balance is Ksh1,200.50 .New M-Shwari saving account balance is Ksh1,300.00. Transaction cost Ksh.0.00
```

**receive a withdrawal from a money market fund** (`MPESA` → `received` · money in)

```text
TJA0000035 Confirmed.You have received Ksh400.00 from ETICA CAPITAL LTD on 14/11/26 at 11:10 AM New M-PESA balance is Ksh1,500.50.  Separate personal and business funds through Pochi la Biashara on *334#.
```

**receive from a KCB account** (`MPESA` → `received` · money in)

```text
TJA0000036 Confirmed.You have received Ksh2,000.00 from KCB 1 522522 on 14/11/26 at 2:15 PM New M-PESA balance is Ksh5,000.50.
```

**send to an Airtel Money number** (`MPESA` → `airtel_money_sent` · money out)

```text
TJA0000037 Confirmed. Ksh100.00 sent to AIRTEL MONEY for account 0730000000 on 14/11/26 at 3:00 PM New M-PESA balance is Ksh4,885.50. Transaction cost, Ksh15.00.Amount you can transact within the day is 499,900.00.
```

**send to Airtel Money with no number printed** (`MPESA` → `airtel_money_sent` · money out)

```text
TJA0000038 Confirmed. Ksh50.00 sent to AIRTEL MONEY on 14/11/26 at 3:10 PM New M-PESA balance is Ksh4,828.50. Transaction cost, Ksh7.00.
```

**receive into Pochi la Biashara** (`MPESA` → `pochi_received` · money in)

```text
TJA0000039 Confirmed.You have received Ksh200.00 from JOHN DOE 0711***000 on 15/11/26 at 8:40 AM New Pochi balance is Ksh1,200.00.
```

**send to Airtel Money, lower case and a double space** (`MPESA` → `airtel_money_sent` · money out)

```text
TJA0000044 confirmed. Ksh30.00 sent to AIRTEL MONEY  for account 254730000000 on 17/11/26 at 1:46 PM New M-PESA balance is Ksh120.50. Transaction cost, Ksh0.00.
```

**send money, with confirmed in lower case** (`MPESA` → `sent` · money out)

```text
TJA0000045 confirmed. Ksh250.00 sent to JANE DOE 0700***001 on 17/11/26 at 2:00 PM. New M-PESA balance is Ksh870.50. Transaction cost, Ksh7.00.
```

**receive into Pochi from a lower-case name** (`MPESA` → `pochi_received` · money in)

```text
TJA0000046 Confirmed.You have received Ksh150.00 from jane  doe 0700***002 on 17/11/26 at 3:15 PM New Pochi balance is Ksh1,350.00.
```

**29 Dec 2026 sequence, money in printing the balance before the repayment** (`MPESA` → `received` · money in)

```text
TJA0000101 Confirmed.You have received Ksh2,900.00 from Example Mutual Mobile Services 600000 on 29/12/26 at 4:16 PM New M-PESA balance is Ksh2,900.00.  See all your balances now https://example.com/aaaaa
```

**29 Dec 2026 sequence, full repayment with a line break and no Ksh before the balance** (`MPESA` → `fuliza_repayment_full` · money out)

```text
TJA0000102
 Confirmed. Ksh 871.12 from your M-PESA has been used to fully pay your outstanding Fuliza M-PESA. Available Fuliza M-PESA limit is Ksh 5000.00. Your M-PESA balance is 2028.88.
```

**29 Dec 2026 sequence, send that Fuliza covered** (`MPESA` → `sent` · money out)

```text
TJA0000103 Confirmed. Ksh400.00 sent to JOHN  DOE 0700000101 on 29/12/26 at 4:15 PM. New M-PESA balance is Ksh0.00. Transaction cost, Ksh7.00.  Amount you can transact within the day is 498,391.00. See all your balances now https://example.com/bbbbb
```

**29 Dec 2026 sequence, Fuliza draw sharing the send's receipt** (`MPESA` → `fuliza` · money in)

```text
TJA0000103 Confirmed. Fuliza M-PESA amount is Ksh 407.00. Access Fee charged Ksh 4.07. Total Fuliza M-PESA outstanding amount is Ksh871.12 due on 28/01/27. To check daily charges, Dial *000#OK Select Query Charges
```

**29 Dec 2026 sequence, a later send** (`MPESA` → `sent` · money out)

```text
TJA0000104 Confirmed. Ksh800.00 sent to MARY  ROE 0700000102 on 29/12/26 at 9:39 PM. New M-PESA balance is Ksh1,578.05. Transaction cost, Ksh13.00.  Amount you can transact within the day is 481,953.17. See all your balances now https://example.com/bbbbb
```

**29 Dec 2026 sequence, saving into Ziidi** (`MPESA` → `ziidi_deposit` · money out)

```text
TJA0000105 Confirmed. Ksh80.00 sent to ZIIDI on 29/12/26 at 9:40 PM New M-PESA balance is Ksh1,498.05. Transaction cost, Ksh0.00.Amount you can transact within the day is 481,873.17. See all your balances now https://example.com/aaaaa
```

## NCBA Bank

Pack `ncba` 0.1.0 · senders `NCBA_BANK`, `NCBA` · rules `account_alert`, `mpesa_transfer`, `till_payment`, `mpesa_deposit`

**account debited** (`NCBA_BANK` → `account_alert` · money out)

```text
Your account 100****001 has been debited with KES 600.00 on 11/11/2026 at 20:29. Ref: TJA0000001. For queries call 0700000000.
```

**account debited for payment with a bank ref** (`NCBA_BANK` → `account_alert` · money out)

```text
Your account 100****001 has been debited with KES 1,250.00 on 12/11/2026 at 18:41 for payment. Bank Ref: FTA26000BBBBB. For queries call 0700000000.
```

**account credited** (`NCBA_BANK` → `account_alert` · money in)

```text
Your account 100****001 has been credited with KES 700.00 on 10/11/2026 at 11:14. Ref: FTA26000CCCCC. For queries call 0700000000.
```

**M-Pesa transfer to a name with the phone in brackets** (`NCBA_BANK` → `mpesa_transfer` · money out)

```text
Dear JANE DOE, your MPESA transfer of KES. 600.00 to John Example (254700000001) has been processed successfully. MPESA ref number TJA0000001. NCBA, Go for it.
```

**M-Pesa transfer to a name with a bare phone** (`NCBA_BANK` → `mpesa_transfer` · money out)

```text
Dear JANE DOE, your MPESA transfer of KES. 450.00 to Mary Sample 254700000002 has been processed successfully. MPESA ref number TJA0000002. NCBA, Go for it.
```

**M-Pesa transfer with no recipient** (`NCBA_BANK` → `mpesa_transfer` · money out)

```text
Dear JANE DOE, your MPESA transfer of KES. 300.00 has been processed successfully. MPESA ref number TJA0000003. NCBA, Go for it.
```

**M-Pesa deposit into the NCBA account** (`NCBA_BANK` → `mpesa_deposit` · money out)

```text
Dear JANE DOE your transaction of KES 700.00 to JANE DOE Acc 10******01 has been received with Mpesa Ref TJA0000004 on 10/11/2026 11:15 AM. NCBA, Go for it
```

**till payment** (`NCBA_BANK` → `till_payment` · money out)

```text
Mpesa Till transfer of KES 500.00 to Example Grocers Westlands BANK REF. FTA26000DDDDD MPESA REF. TJA0000005 was successful. NCBA, Go for it.
```

**promotion goes to the review inbox** (`NCBA` → review inbox)

```text
Dear Customer, get up to 10% cashback on your NCBA card this festive season. T&Cs apply. NCBA, Go for it.
```

## Standard Chartered

Pack `standard_chartered` 0.2.0 · senders `StanChart` · rules `deposit`, `card_payment`

**deposit** (`StanChart` → `deposit` · money in)

```text
Dear Client, KES 25000.00 has been deposited to Acc. ending with 0000. For any queries call 0700 000 000
```

**deposit with thousands separators** (`StanChart` → `deposit` · money in)

```text
Dear Client, KES 1,250.50 has been deposited to Acc. ending with 0001. For any queries call 0700 000 000
```

**USD deposit** (`StanChart` → `deposit` · money in)

```text
Dear Client, USD 300.00 has been deposited to Acc. ending with 0002. For any queries call 0700 000 000
```

**card payment at a shop** (`StanChart` → `card_payment` · money out)

```text
Dear Client, a transaction of KES 850.00 was made on card ending 0003 at SAMPLE CAFE TWO 0000000 on 2026-11-08. For any queries call 0700 000 000
```

**card payment without a terminal number** (`StanChart` → `card_payment` · money out)

```text
Dear Client, a transaction of KES 3,400.00 was made on card ending 0003 at EXAMPLE SUPERMARKET on 2026-11-09. For any queries call 0700 000 000
```

**card payment in dollars** (`StanChart` → `card_payment` · money out)

```text
Dear Client, a transaction of USD 12.99 was made on card ending 0003 at EXAMPLE STREAMING 0000001 on 2026-11-10. For any queries call 0700 000 000
```
