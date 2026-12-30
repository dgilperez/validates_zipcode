# frozen_string_literal: true
require 'validates_zipcode'

TEST_DATA = {
  GB: {
    valid: [
      'ID1 1QD',
      'M32 0JG',
      'NE30 1DP',
      'OX49 5NU',
      'SW1A 2AA',
      'W1K 7DA',
      'id1 1qd',
      'Sw1A 2aA',
      'id11qd',
      'SW1A2AA',
      'GIR 0AA',
      'gir0aa'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'nope',
      'id11qd1000',
      '28001',
      'GIR 0AA1',
      'GIR 0AA, London',
      'hello SW1A 2AA',
      '12345 SW1A 2AA'
    ]
  },
  UK: {
    valid: [
      'ID1 1QD',
      'M32 0JG',
      'NE30 1DP',
      'OX49 5NU',
      'SW1A 2AA',
      'W1K 7DA',
      'id1 1qd',
      'Sw1A 2aA',
      'id11qd',
      'SW1A2AA',
      'GIR 0AA',
      'gir0aa'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'nope',
      'id11qd1000',
      '28001',
      'GIR 0AA1',
      'GIR 0AA, London',
      'hello SW1A 2AA',
      '12345 SW1A 2AA'
    ]
  },
  JE: {
    valid: [
      'JE1 1QD',
      'JE32 0JG',
      'JE30 1DP',
      'JE49 5NU',
      'je1 2aA'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'nope',
      'id11qd1000',
      '28001'
    ]
  },
  GG: {
    valid: [
      'GY1 1QD',
      'GY32 0JG',
      'GY30 1DP',
      'GY49 5NU',
      'gy1 2aA'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'nope',
      'id11qd1000',
      '28001'
    ]
  },
  IM: {
    valid: [
      'IM1 1QD',
      'IM32 0JG',
      'IM30 1DP',
      'IM49 5NU',
      'im1 2aA'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'nope',
      'id11qd1000',
      '28001'
    ]
  },
  US: {
    valid: [
      12_345,
      '12345',
      '12345-1234',
      '12345-123456',
      '12345 1234',
      '12345 123456'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  IE: {
    valid: [
      'D02 AF30',
      'X91 PK81',
      'V94 H2PP',
      'D07 R6YE',
      'D6W1234',
      'A230984',
      'D00AV92',
      'Y631FHK',
      'A000000',
      'D44N4X4'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345'
    ]
  },
  CA: {
    valid: [
      'A1J2Z9',
      'P5R3E3',
      'S9G 6S0',
      'V8G3K9'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'C1424CHN',
      '12345',
      'D0D0D0'
    ]
  },
  DE: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  AU: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  IT: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  CH: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  AT: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  ES: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  NL: {
    valid: [
      '1001 AA',
      '6388SW',
      '7144SX',
      '1001 AA'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '0100 AA',
      '1001 SS',
      '1111 SD',
      '1001 SA',
      '1001 aa',
      '6388sW'
    ]
  },
  BE: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  DK: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  NO: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  FI: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  AX: {
    valid: %w[
      22113
      22566
      22261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '07113',
      '2234',
      '22113-22113',
      'D0D0D0'
    ]
  },
  KR: {
    valid: %w[
      72315
      723-150
      11011
      110-110
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '723155'
    ]
  },
  CN: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  SG: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  DZ: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  AD: {
    valid: %w[
      AD113
      AD566
      AD261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AD34',
      'AD113-AD113',
      'D0D0D0'
    ]
  },
  AR: {
    valid: %w[
      C1234CHN
      C1234
      6000
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'I1234'
    ]
  },
  AM: {
    valid: %w[
      375010
      0010
      1234
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '123456'
    ]
  },
  BD: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  BB: {
    valid: %w[
      BB12345
      BB20000
      BB15156667
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY12345',
      'BB54837'
    ]
  },
  BY: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  BM: {
    valid: [
      'ABCD',
      'AB12',
      'AB CD',
      'AB 12'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'ABC 12',
      '1234',
      '12 34'
    ]
  },
  BA: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  BN: {
    valid: [
      'BC1234',
      'KX 1234',
      'TC1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XC1234',
      'XC 1234'
    ]
  },
  BG: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  KH: {
    valid: %w[
      071131
      025662
      662613
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  CV: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  CL: {
    valid: %w[
      123-1233
      000-0000
      1234567
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345',
      'C1424CHN',
      '122-12345'
    ]
  },
  HR: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  CY: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  CZ: {
    valid: [
      '12000',
      '721 00'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '981 32'
    ]
  },
  DO: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  EC: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  EE: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  FO: {
    valid: %w[
      711
      256
      626
      711
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123-123',
      'D0D0D0'
    ]
  },
  GE: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  GL: {
    valid: %w[
      3900
      3973
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234'
    ]
  },
  GT: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  HT: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  HU: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  IS: {
    valid: %w[
      711
      256
      626
      711
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123-123',
      'D0D0D0'
    ]
  },
  IN: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  ID: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  IL: {
    valid: %w[
      12345
      1234567
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '123456'
    ]
  },
  JO: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  KZ: {
    valid: %w[
      071134
      025663
      662612
      071135
      Z00Y5M3
      R00H5A9
      z00y5m3
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0',
      'Z00Y5M',
      'Z00Y5M3A',
      'Z00 Y5M3',
      'Z0015M3',
      'ZZ0Y5M3'
    ]
  },
  KE: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  KW: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  LA: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  LU: {
    valid: %w[
      L-5635
      L5635
      5635
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '124',
      '-1234'
    ]
  },
  MK: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  MY: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  MV: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  MT: {
    valid: [
      'IDA 1234',
      'idA 1234',
      'idA1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'nope',
      'MX92XP',
      'MX9 1234'
    ]
  },
  MU: {
    valid: %w[
      42602
      A2101
      r6414
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '05678',
      'B4242'
    ]
  },
  MX: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  MA: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  NZ: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  NI: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  NG: {
    valid: [
      '071134',
      '025663',
      '662612',
      '071135',
      'EK-01-A03-FK-01',
      'EK 01 A03 FK 01',
      'EK01A03FK01',
      'ek01a03fk01'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0',
      'EK-00-A03-FK-01',
      'EK-01-A03-FK-00',
      'EK-01-A03-FK-011'
    ]
  },
  OM: {
    valid: [
      '123',
      'PC 123',
      '847',
      'PC 847'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12',
      '1234',
      'PC123'
    ]
  },
  PK: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  PY: {
    valid: %w[
      7113
      2566
      6261
      7113
      111421
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  PH: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  PL: {
    valid: [
      '12-345',
      '12 345',
      '12345',
      '54-321'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123456',
      '123-45',
      '12-3456',
      '12-34'
    ]
  },
  PR: {
    valid: [
      '00731',
      '00690',
      '00690-4321',
      '00731-1234',
      '00731 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '12345-1234',
      '12345 1234'
    ]
  },
  RO: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  RU: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  SM: {
    valid: %w[
      47890
      47895
      47899
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  SA: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  SN: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  SI: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  ZA: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  LK: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  TJ: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  TH: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  TN: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  TR: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  TM: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  UA: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  UZ: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  VA: {
    valid: %w[
      00120
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  VE: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  ZM: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  AS: {
    valid: [
      '96799',
      '96799-1234',
      '96799 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '96799-123',
      '967991234',
      '12345-1234'
    ]
  },
  CC: {
    valid: %w[
      6799
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234'
    ]
  },
  RS: {
    valid: %w[
      07113
      02566
      66261
      456769
      142515
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0',
      '1425151'
    ]
  },
  CS: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  YU: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  CX: {
    valid: %w[
      6798
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234'
    ]
  },
  ET: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  FK: {
    valid: [
      'FIQQ 1ZZ',
      'FIQQ1ZZ'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY1 5SJ'
    ]
  },
  NF: {
    valid: %w[
      2899
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234'
    ]
  },
  FM: {
    valid: [
      '96942',
      '96942-1234',
      '96942 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  GF: {
    valid: %w[
      97321
      97347
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  GP: {
    valid: %w[
      97139
      97160
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  GS: {
    valid: [
      'SIQQ 1ZZ',
      'SIQQ1ZZ'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY1 5SJ'
    ]
  },
  GU: {
    valid: [
      '96910',
      '96916',
      '96920',
      '96929',
      '96932',
      '96920-1234',
      '96920 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '96940',
      '96942'
    ]
  },
  GW: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  HM: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  IQ: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  KG: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  LR: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  LS: {
    valid: %w[
      711
      256
      626
      711
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123-123',
      'D0D0D0'
    ]
  },
  MG: {
    valid: %w[
      711
      256
      626
      711
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123-123',
      'D0D0D0'
    ]
  },
  MN: {
    valid: %w[
      12345
      41183
      64091
      83033
      12345-6789
      41183-2395
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '123456',
      '123456-123456',
      'D0D0D0'
    ]
  },
  MP: {
    valid: [
      '96950',
      '96951',
      '96952',
      '96952-1234',
      '96952 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '96959',
      '96952-12345'
    ]
  },
  MQ: {
    valid: %w[
      97216
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  NC: {
    valid: %w[
      98814
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  NE: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  PF: {
    valid: %w[
      98730
      98733
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  PG: {
    valid: %w[
      711
      256
      626
      711
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123-123',
      'D0D0D0'
    ]
  },
  PM: {
    valid: %w[
      97500
      97502
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345'
    ]
  },
  PN: {
    valid: [
      'PCRN 1ZZ',
      'PCRN1ZZ'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY1 5SJ'
    ]
  },
  PW: {
    valid: [
      '96939',
      '96939-1234',
      '96940',
      '96940-1234',
      '96940 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '96941',
      '96940-123',
      '969391234',
      '969401234',
      '12345-1234'
    ]
  },
  RE: {
    valid: %w[
      97419
      97400
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '97764',
      '97885',
      '97119',
      '98419'
    ]
  },
  SH: {
    valid: [
      'ASCN 1ZZ',
      'ASCN1ZZ',
      'STHL 1ZZ',
      'STHL1ZZ',
      'TDCU 1ZZ',
      'TDCU1ZZ'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY1 5SJ'
    ]
  },
  SJ: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  SZ: {
    valid: %w[
      H113
      L566
      M261
      S261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'HM113',
      'L34',
      'H113-H113',
      'D0D0D0'
    ]
  },
  TC: {
    valid: [
      'TKCA 1ZZ',
      'TKCA1ZZ'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY1 5SJ'
    ]
  },
  WF: {
    valid: %w[
      98613
      98666
      98661
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '98666-98666',
      '12345',
      'D0D0D0'
    ]
  },
  XK: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  YT: {
    valid: %w[
      97613
      97666
      97661
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '97666-97666',
      '12345',
      'D0D0D0'
    ]
  },
  AF: {
    valid: %w[
      7113
      2566
      6261
      7113
      100208
      320201
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0',
      '1002081'
    ]
  },
  AL: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  BR: {
    valid: %w[
      58397-000
      58915-000
      58763000
      58935-000
      12345678
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123456789',
      '12345'
    ]
  },
  BT: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  CO: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  CR: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  CU: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  DJ: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  EG: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  EL: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  FR: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  GH: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
      GT-372
      GA-183-8164
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12',
      'GA-18',
      'GA-183-81',
      'GA-183-8164-1'
    ]
  },
  GN: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  GI: {
    valid: [
      'GX11 1AA',
      'GX111AA'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY1 5SJ'
    ]
  },
  GR: {
    valid: [
      '048 80',
      '50039',
      '67183'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '123456'
    ]
  },
  GY: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  HN: {
    valid: %w[
      BV2722
      XY1234
      12345
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'B2722',
      'XY12345',
      'XY123',
      '123456'
    ]
  },
  IO: {
    valid: [
      'BBND 1ZZ',
      'BBND1ZZ',
      'bbnd 1zz'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345',
      '12345-12345',
      'D0D0D0',
      'XY1 5SJ'
    ]
  },
  IR: {
    valid: %w[
      07113
      02566
      66261
      1193612345
      11936-12345
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123456789',
      '11936 12345',
      '11936-123456',
      'D0D0D0'
    ]
  },
  JP: {
    valid: %w[
      1029200
      102-9200
      408-0301
      207-1000
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1200'
    ]
  },
  JM: {
    valid: [
      nil,
      '',
      '00',
      'JMDEH01',
      'JMCJS10',
      'JMDWD08',
      'JMCAN20',
      'JMDCN29'
    ],
    invalid: %w[
      invalid_zip
      JMDEH00
      JMDWD30
      JMDWD31
      JMDCN91
      JMXYZ05
      53562
    ]
  },
  KI: {
    valid: %w[
      KI0111
      KI0222
      KI0333
    ],
    invalid: [
      nil,
      '',
      'KI0000',
      'KI0444',
      'KI2181',
      'KI6376',
      'KI4702',
      'invalid_zip',
      'KI281',
      'KI63726',
      'IK4702'
    ]
  },
  KN: {
    valid: %w[
      KN2181
      KN6376
      KN4702
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'KN281',
      'KN63726',
      'NK4702'
    ]
  },
  LI: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  LV: {
    valid: %w[
      LV-1234
      LV-8735
      8735
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'LV-12345',
      'LV-123',
      'L-1234',
      '123'
    ]
  },
  LT: {
    valid: [
      'LT-00110',
      'LT 00110',
      'LT21006',
      '00110'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'LT-2100',
      '2100'
    ]
  },
  LC: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  MC: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  MD: {
    valid: %w[
      2001
      MD2001
      MD-2001
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'XY2021',
      'MD-202'
    ]
  },
  ME: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  MH: {
    valid: [
      '07113',
      '02566',
      '66261',
      '96960-1234',
      '96960 1234'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '96960-123',
      '969601234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  MM: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  MW: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  MZ: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  NA: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  NP: {
    valid: %w[
      44600
      44700
      44800
      32907
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '123456',
      '123456-123456',
      'D0D0D0'
    ]
  },
  NR: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  PT: {
    valid: %w[
      4500
      4500-250
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '4500-2500'
    ]
  },
  PS: {
    valid: %w[
      711
      256
      626
      711
      P6100154
      p1261234
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '123-123',
      'D0D0D0',
      'P610015',
      '6100154'
    ]
  },
  PA: {
    valid: %w[
      7113
      2566
      6261
      7113
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '1234-1234',
      'D0D0D0'
    ]
  },
  PE: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  SE: {
    valid: [
      '048 80',
      '50039',
      '67183'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '123456'
    ]
  },
  SK: {
    valid: [
      '83102',
      '911 05',
      '094 12'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '120 00'
    ]
  },
  SO: {
    valid: [
      nil,
      '',
      'JH09010',
      'JH 09010',
      'jh09010'
    ],
    invalid: [
      'invalid_zip',
      '53562',
      'JH0901',
      'JH090100',
      'JH  09010'
    ]
  },
  SV: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  SD: {
    valid: %w[
      07113
      02566
      66261
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0'
    ]
  },
  TO: {
    valid: [
      nil,
      '',
      '103005004',
      'PC103005004',
      'PC 103005004',
      'pc 103005004'
    ],
    invalid: [
      'invalid_zip',
      '53562',
      '10300500',
      '1030050040',
      'AB 103005004',
      'PC  103005004',
      'PC 703005004',
      'PC 803005004',
      'PC 903005004',
      'PC 003005004',
      'PC'
    ]
  },
  TZ: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  TT: {
    valid: %w[
      071134
      025663
      662612
      071135
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '123456-123456',
      'D0D0D0'
    ]
  },
  TW: {
    valid: %w[
      833
      74144
      106314
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '4329',
      '1063145'
    ]
  },
  UM: {
    valid: [
      nil,
      '',
      96_898,
      '96898',
      '96898-9997',
      '96898 9997'
    ],
    invalid: [
      'invalid_zip',
      '1234',
      '12345-12345',
      'D0D0D0',
      '12345-123456',
      '12345 123456'
    ]
  },
  UY: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  VC: {
    valid: %w[
      VC2181
      VC6376
      VC4702
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'VC281',
      'VC63726',
      'CV4702'
    ]
  },
  VI: {
    valid: [
      '07113',
      '02566',
      '66261',
      '00802-1222',
      '00802 1222'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '00802-122',
      '008021222',
      '12345-12345',
      'D0D0D0'
    ]
  },
  VG: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  VN: {
    valid: %w[
      071134
      025663
      662612
      071135
      70010
      10000
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1234',
      '1234567',
      '123456-123456',
      'D0D0D0'
    ]
  },
  WS: {
    valid: %w[
      42511
      AZ42511
      XY12Z
      A12
      123
      ABC
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      'AB',
      '12'
    ]
  },
  AI: {
    valid: [
      nil,
      '',
      'AI-2640',
      'AI2640',
      'AI 2640',
      'ai-2640'
    ],
    invalid: %w[
      invalid_zip
      2640
      AI-2641
    ]
  },
  BL: {
    valid: %w[
      97133
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '971330'
    ]
  },
  CD: {
    valid: [
      nil,
      '',
      '1004131',
      '3202011'
    ],
    invalid: %w[
      invalid_zip
      100413
      10041311
    ]
  },
  KY: {
    valid: [
      'KY1-1100',
      'KY1-1600',
      'KY2-2101',
      'KY3-2500',
      'KY1 1100',
      'ky11100'
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '1100',
      'KY4-1100',
      'KY1-110'
    ]
  },
  MF: {
    valid: %w[
      97150
    ],
    invalid: [
      nil,
      '',
      'invalid_zip',
      '12345',
      '971500'
    ]
  },
  MS: {
    valid: [
      nil,
      '',
      'MSR1110',
      'MSR 1350',
      'MSR-1110'
    ],
    invalid: %w[
      invalid_zip
      1110
      MSR11100
    ]
  },
  NU: {
    valid: [
      nil,
      '',
      '9974'
    ],
    invalid: %w[
      invalid_zip
      9975
      99740
    ]
  },
  TL: {
    valid: [
      nil,
      '',
      'TL10901',
      'TL 42000',
      'TL-10901'
    ],
    invalid: %w[
      invalid_zip
      10901
      TL1090
    ]
  }
}.freeze
