object idb: Tidb
  OldCreateOrder = False
  Left = 192
  Top = 107
  Height = 375
  Width = 544
  object tbc: TTable
    DatabaseName = 'INSS'
    TableName = 'cond.DB'
    Left = 24
    Top = 16
    object tbcCod: TIntegerField
      FieldName = 'Cod'
    end
    object tbcNome: TStringField
      FieldName = 'Nome'
      Size = 50
    end
    object tbcEnd: TStringField
      FieldName = 'End'
      Size = 50
    end
    object tbcCidade: TStringField
      FieldName = 'Cidade'
    end
    object tbcEstado: TStringField
      FieldName = 'Estado'
      Size = 2
    end
    object tbcCep: TStringField
      FieldName = 'Cep'
      Size = 9
    end
    object tbcCnpj: TStringField
      FieldName = 'Cnpj'
      Size = 18
    end
  end
  object tbf: TTable
    DatabaseName = 'INSS'
    TableName = 'forn.db'
    Left = 80
    Top = 16
    object tbfNome: TStringField
      FieldName = 'Nome'
      Size = 50
    end
    object tbfCnpj: TStringField
      FieldName = 'Cnpj'
      Size = 18
    end
  end
  object tbl: TTable
    DatabaseName = 'INSS'
    TableName = 'lanca.DB'
    Left = 136
    Top = 16
    object tblNumlanca: TAutoIncField
      FieldName = 'Numlanca'
      ReadOnly = True
    end
    object tblDatalanc: TDateField
      FieldName = 'Datalanc'
    end
    object tblCod: TIntegerField
      FieldName = 'Cod'
    end
    object tblForn: TStringField
      FieldName = 'Forn'
      Size = 40
    end
    object tblNf: TIntegerField
      FieldName = 'Nf'
    end
    object tblVecto: TDateField
      FieldName = 'Vecto'
    end
    object tblCompe: TStringField
      FieldName = 'Compe'
      Size = 7
    end
    object tblIden: TStringField
      FieldName = 'Iden'
      Size = 18
    end
    object tblValor: TStringField
      FieldName = 'Valor'
      Size = 15
    end
    object tblMulta: TStringField
      FieldName = 'Multa'
      Size = 15
    end
    object tblTotal: TStringField
      FieldName = 'Total'
      Size = 15
    end
  end
  object qguia: TQuery
    DatabaseName = 'INSS'
    SQL.Strings = (
      
        'SELECT Cond.Nome, Cond."End", Cond.Cidade, Cond.Estado, Cond.Cep' +
        ', Cond.Cnpj, Lanca.Forn, Lanca.Nf, Lanca.Vecto, Lanca.Compe, Lan' +
        'ca.Iden, Lanca.Valor, Lanca.Multa, Lanca.Total, Lanca.Numlanca, ' +
        'Lanca.Datalanc'
      'FROM "cond.DB" Cond'
      '   INNER JOIN "lanca.DB" Lanca'
      '   ON  (Lanca.Cod = Cond.Cod)  '
      'WHERE Lanca.Datalanc >= :pi'
      'AND Lanca.Datalanc <=:pf')
    Left = 24
    Top = 80
    ParamData = <
      item
        DataType = ftDate
        Name = 'pi'
        ParamType = ptInput
      end
      item
        DataType = ftDate
        Name = 'pf'
        ParamType = ptInput
      end>
    object qguiaNome: TStringField
      FieldName = 'Nome'
      Origin = 'INSS."cond.DB".Nome'
      Size = 50
    end
    object qguiaEnd: TStringField
      FieldName = 'End'
      Origin = 'INSS."cond.DB".End'
      Size = 50
    end
    object qguiaCidade: TStringField
      FieldName = 'Cidade'
      Origin = 'INSS."cond.DB".Cidade'
    end
    object qguiaEstado: TStringField
      FieldName = 'Estado'
      Origin = 'INSS."cond.DB".Estado'
      Size = 2
    end
    object qguiaCep: TStringField
      FieldName = 'Cep'
      Origin = 'INSS."cond.DB".Cep'
      Size = 9
    end
    object qguiaCnpj: TStringField
      FieldName = 'Cnpj'
      Origin = 'INSS."cond.DB".Cnpj'
      Size = 18
    end
    object qguiaForn: TStringField
      FieldName = 'Forn'
      Origin = 'INSS."lanca.DB".Forn'
      Size = 40
    end
    object qguiaNf: TIntegerField
      FieldName = 'Nf'
      Origin = 'INSS."lanca.DB".Nf'
    end
    object qguiaVecto: TDateField
      FieldName = 'Vecto'
      Origin = 'INSS."lanca.DB".Vecto'
    end
    object qguiaCompe: TStringField
      FieldName = 'Compe'
      Origin = 'INSS."lanca.DB".Compe'
      Size = 7
    end
    object qguiaIden: TStringField
      FieldName = 'Iden'
      Origin = 'INSS."lanca.DB".Iden'
      Size = 18
    end
    object qguiaValor: TStringField
      FieldName = 'Valor'
      Origin = 'INSS."lanca.DB".Valor'
      Size = 15
    end
    object qguiaMulta: TStringField
      FieldName = 'Multa'
      Origin = 'INSS."lanca.DB".Multa'
      Size = 15
    end
    object qguiaTotal: TStringField
      FieldName = 'Total'
      Origin = 'INSS."lanca.DB".Total'
      Size = 15
    end
    object qguiaNumlanca: TIntegerField
      FieldName = 'Numlanca'
      Origin = 'INSS."lanca.DB".Numlanca'
    end
    object qguiaDatalanc: TDateField
      FieldName = 'Datalanc'
      Origin = 'INSS."lanca.DB".Datalanc'
    end
  end
end
