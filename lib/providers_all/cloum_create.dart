List<Map<String, dynamic>> cloum_config = [
  {
    "name": "DATA TYPE",
    "value": [
      {
        "name": "INT"
      },
      {
        "name": "VARCHAR"
      },
      {
        "name": "TEXT"
      },
      {
        "name": "DATE"
      },
      {
        "name": "Number",
        "child": [
          {
            "name": "TINYINT"
          },
          {
            "name": "SMALLINT"
          },
          {
            "name": "MEDIUMINT"
          },
          {
            "name": "INT"
          },
          {
            "name": "BIGINT"
          },
          {
            "name": "DECIMAL"
          },
          {
            "name": "FLOAT"
          },
          {
            "name": "DOUBLE"
          },
          {
            "name": "REAL"
          },
          {
            "name": "BIT"
          },
          {
            "name": "BOOLEAN"
          },
          {
            "name": "SERIAL"
          }
        ]
      },
      {
        "name": "Date and time",
        "child": [
          {
            "name": "DATE"
          },
          {
            "name": "DATETIME"
          },
          {
            "name": "TIMESTAMP"
          },
          {
            "name": "TIME"
          },
          {
            "name": "YEAR"
          },
        ]
      },
      {
        "name": "String",
        "child": [
          {
            "name": "CHAR"
          },
          {
            "name": "VARCHAR"
          },
          {
            "name": "TINYTEXT"
          },
          {
            "name": "TEXT"
          },
          {
            "name": "MEDIUMTEXT"
          },
          {
            "name": "LONGTEXT"
          },
          {
            "name": "BINARY"
          },
          {
            "name": "VARBINARY"
          },
          {
            "name": "TINYBLOB"
          },
          {
            "name": "BLOB"
          },
          {
            "name": "MEDIUMBLOB"
          },
          {
            "name": "LONGBLOB"
          },
          {
            "name": "ENUM"
          },
          {
            "name": "SET"
          },
        ]
      },
      {
        "name": "Spatial geomentry",
        "child": [
          {
            "name": "GEOMETRY"
          },
          {
            "name": "POINT"
          },
          {
            "name": "LINESTRING"
          },
          {
            "name": "POLYGON"
          },
          {
            "name": "MULTIPOINT"
          },
          {
            "name": "MULTIPOLYGON"
          },
          {
            "name": "MULTILINESTRING"
          },
          {
            "name": "GEOMETRYCOLLECTION"
          },
        ]
      },
      {
        "name": "JSON"
      }
    ]
  },
  {
    "name" : "Default value",
    "value": [
      'None',
      'By definition',
      'NULL',
      'CURRENT_TIMESTAMP'
    ]
  },
  {
  "name": "Attribute",
  "attribute": [
    'None',
    'BINARY',
    'UNSIGNED',
    'UNSIGNED ZEROFILL',
    'on update CURRENT_TIMESTAMP'
  ]},
  {
    "name": "index",
    "index": [
      'None',
      'PRIMARY',
      'UNIQUE',
      'INDEX',
      'FULLTEXT',
      'SPATIAL'
    ]
  },
  {
    "name": "Null",
    "value": "false"
  },
  {
    "name": "Auto increment",
    "value": "false"
  }
];


Map<String, dynamic> cloum_config_response = {
  "database_name": "test",
  "table_name":"test",
  "columns": [
    {
      "name": "id",
      "datatype": "",
      "datatype_length": "",
      "default_type": "",
      "default_value": "",
      "attribute":"",
      "index":"",
      "null": true,
      "auto_increment": true
    }
  ]
};

