object frmExames: TfrmExames
  Left = 0
  Top = 0
  Caption = 'Cadastro de Exames M'#233'dicos'
  ClientHeight = 1009
  ClientWidth = 834
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object imgBanner: TImage
    Left = -9
    Top = 1
    Width = 843
    Height = 1008
    Stretch = True
  end
  object imgCoracao: TImage
    Left = 31
    Top = 40
    Width = 51
    Height = 46
    Center = True
    Proportional = True
    Stretch = True
  end
  object lblTitulo: TLabel
    Left = 76
    Top = 48
    Width = 455
    Height = 38
    Alignment = taCenter
    Caption = ' CADASTRO DE EXAMES M'#201'DICOS'
    Font.Charset = ANSI_CHARSET
    Font.Color = 6108695
    Font.Height = -28
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object pnlCadastro: TPanel
    Left = 36
    Top = 175
    Width = 760
    Height = 689
    BevelOuter = bvNone
    Color = 16514043
    ParentBackground = False
    TabOrder = 12
    object lblNome: TLabel
      Left = 96
      Top = 38
      Width = 85
      Height = 37
      Caption = 'Nome:'
      Font.Charset = ANSI_CHARSET
      Font.Color = 5587251
      Font.Height = -27
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblResultadoTeste: TLabel
      Left = 95
      Top = 413
      Width = 251
      Height = 38
      Caption = 'Resultado do teste:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5587251
      Font.Height = -28
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblIdade: TLabel
      Left = 95
      Top = 142
      Width = 78
      Height = 37
      Caption = 'Idade:'
      Font.Charset = ANSI_CHARSET
      Font.Color = 5587251
      Font.Height = -27
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
    end
    object lblGenero: TLabel
      Left = 476
      Top = 142
      Width = 97
      Height = 37
      Caption = 'G'#234'nero:'
      Font.Charset = ANSI_CHARSET
      Font.Color = 5587251
      Font.Height = -27
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
    end
    object lblEndereco: TLabel
      Left = 93
      Top = 233
      Width = 120
      Height = 37
      Caption = 'Endere'#231'o:'
      Font.Charset = ANSI_CHARSET
      Font.Color = 5587251
      Font.Height = -27
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
    end
    object lblCelular: TLabel
      Left = 95
      Top = 332
      Width = 99
      Height = 37
      Caption = 'Celular:'
      Font.Charset = ANSI_CHARSET
      Font.Color = 5587251
      Font.Height = -27
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold, fsItalic]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 96
      Top = 495
      Width = 160
      Height = 38
      Caption = 'Observa'#231#227'o:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 5587251
      Font.Height = -28
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object imgIconeNome: TImage
      Left = 22
      Top = 25
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
    object imgIconeIdade: TImage
      Left = 22
      Top = 129
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
    object imgIconeGenero: TImage
      Left = 420
      Top = 129
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
    object imgIconeEndereco: TImage
      Left = 22
      Top = 220
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
    object imgIconeTelefone: TImage
      Left = 22
      Top = 332
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
    object imgIconeResultado: TImage
      Left = 22
      Top = 413
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
    object imgIconeObservacao: TImage
      Left = 22
      Top = 495
      Width = 50
      Height = 50
      Center = True
      Proportional = True
      Stretch = True
    end
  end
  object pnlLista: TPanel
    Left = 30
    Top = 888
    Width = 760
    Height = 113
    BevelOuter = bvNone
    Color = clWhite
    ParentBackground = False
    TabOrder = 11
  end
  object edtIdade: TEdit
    Left = 126
    Top = 351
    Width = 95
    Height = 39
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    MaxLength = 3
    ParentFont = False
    TabOrder = 1
    OnKeyPress = edtIdadeKeyPress
  end
  object cbGenero: TComboBox
    Left = 507
    Top = 356
    Width = 120
    Height = 33
    Style = csDropDownList
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Items.Strings = (
      'Masculino'
      'Feminino')
  end
  object edtEndereco: TEdit
    Left = 124
    Top = 450
    Width = 635
    Height = 39
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    MaxLength = 100
    ParentFont = False
    TabOrder = 3
  end
  object edtCelular: TEdit
    Left = 126
    Top = 546
    Width = 121
    Height = 29
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    MaxLength = 11
    ParentFont = False
    TabOrder = 4
    OnEnter = edtCelularEnter
    OnExit = edtCelularExit
    OnKeyDown = edtCelularKeyDown
    OnKeyPress = edtCelularKeyPress
  end
  object cbResultadoTeste: TComboBox
    Left = 126
    Top = 631
    Width = 635
    Height = 33
    Style = csDropDownList
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -19
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    Items.Strings = (
      'Aprovado'
      'Reprovado'
      'Pendente'
      'Inconclusivo')
  end
  object memObservacao: TMemo
    Left = 126
    Top = 712
    Width = 635
    Height = 80
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Tahoma'
    Font.Style = []
    Lines.Strings = (
      '')
    MaxLength = 500
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 6
  end
  object DBGrid1: TDBGrid
    Left = 36
    Top = 896
    Width = 747
    Height = 100
    Color = cl3DDkShadow
    DataSource = dmConexao.DataSource1
    GradientEndColor = clGray
    GradientStartColor = clMedGray
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clMenuHighlight
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'Id'
        Width = 22
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Nome'
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Idade'
        Width = 34
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Genero'
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Endereco'
        Width = 114
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Celular'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ResultadoTeste'
        Width = 93
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Observacao'
        Visible = True
      end>
  end
  object btnCadastrar: TButton
    Left = 124
    Top = 807
    Width = 145
    Height = 40
    Cursor = crHandPoint
    Caption = 'Cadastrar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clGreen
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = btnCadastrarClick
  end
  object btnAlterar: TButton
    Left = 353
    Top = 807
    Width = 145
    Height = 40
    Cursor = crHandPoint
    Caption = 'Alterar'
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlue
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
    OnClick = btnAlterarClick
  end
  object btnExcluir: TButton
    Left = 581
    Top = 807
    Width = 145
    Height = 40
    Cursor = crHandPoint
    Caption = 'Excluir'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Segoe UI'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 10
    OnClick = btnExcluirClick
  end
  object edtNome: TEdit
    Left = 126
    Top = 247
    Width = 640
    Height = 39
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    MaxLength = 50
    ParentFont = False
    TabOrder = 0
    OnKeyPress = edtNomeKeyPress
  end
end
