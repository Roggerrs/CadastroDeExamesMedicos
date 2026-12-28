object dmConexao: TdmConexao
  Height = 1470
  Width = 1960
  PixelsPerInch = 168
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=MSOLEDBSQL19.1;Integrated Security=SSPI;Persist Securit' +
      'y Info=False;User ID="";Initial Catalog=DB_ExamesMedicos;Data So' +
      'urce=localhost\SQLEXPRESS;Initial File Name="";Trust Server Cert' +
      'ificate=True;Server SPN="";Authentication="";Access Token="";Hos' +
      't Name In Certificate="";'
    LoginPrompt = False
    Provider = 'MSOLEDBSQL19.1'
    Left = 808
    Top = 776
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT Id, Nome, Idade, Genero, Endereco, Celular, ResultadoTest' +
        'e, Observacao'
      'FROM dbo.Exames;')
    Left = 1176
    Top = 800
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 1008
    Top = 976
  end
end
