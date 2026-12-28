unit CadastroDeExamesMedicos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Character,
  System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Vcl.Grids,
  Vcl.DBGrids, UDMConexao, Vcl.ExtCtrls, Vcl.Imaging.pngimage, Winapi.UxTheme, Winapi.CommCtrl;

type
  TfrmExames = class(TForm)
    edtNome: TEdit;
    edtIdade: TEdit;
    cbGenero: TComboBox;
    edtEndereco: TEdit;
    edtCelular: TEdit;
    cbResultadoTeste: TComboBox;
    memObservacao: TMemo;
    DBGrid1: TDBGrid;
    btnCadastrar: TButton;
    btnAlterar: TButton;
    btnExcluir: TButton;
    imgBanner: TImage;
    imgCoracao: TImage;
    lblTitulo: TLabel;
    pnlLista: TPanel;
    pnlCadastro: TPanel;
    lblNome: TLabel;
    lblResultadoTeste: TLabel;
    lblIdade: TLabel;
    lblGenero: TLabel;
    lblEndereco: TLabel;
    lblCelular: TLabel;
    Label1: TLabel;
    imgIconeNome: TImage;
    imgIconeIdade: TImage;
    imgIconeGenero: TImage;
    imgIconeEndereco: TImage;
    imgIconeTelefone: TImage;
    imgIconeResultado: TImage;
    imgIconeObservacao: TImage;

    procedure edtIdadeKeyPress(Sender: TObject; var Key: Char);
    procedure edtNomeKeyPress(Sender: TObject; var Key: Char);
    procedure edtCelularKeyPress(Sender: TObject; var Key: Char);
    procedure edtCelularExit(Sender: TObject);
    procedure edtCelularKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtCelularEnter(Sender: TObject);
    procedure btnCadastrarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }


  public
    { Public declarations }
  end;

var
  frmExames: TfrmExames;

implementation

{$R *.dfm}


procedure TfrmExames.FormCreate(Sender: TObject);
begin

  imgBanner.Picture.LoadFromFile(
    'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\banner_medico.png'
  );

    imgCoracao.Picture.LoadFromFile(
    'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\img_Coracao.png'
  );

  imgIconeNome.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_nome.png'
);

imgIconeIdade.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_idade.png'
);

imgIconeGenero.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_genero.png'
);

imgIconeEndereco.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_endereco.png'
);

imgIconeTelefone.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_telefone.png'
);

imgIconeResultado.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_ResultadoDoTeste.png'
);

imgIconeObservacao.Picture.LoadFromFile(
  'C:\Users\Roger\Documents\Embarcadero\Studio\Projects\img_cadastroMedico\icone_observacao.png'
);

  SetWindowRgn(
  pnlCadastro.Handle,
  CreateRoundRectRgn(
    0, 0,
    pnlCadastro.Width,
    pnlCadastro.Height,
    24, 24
  ),
  True
);

SetWindowRgn(
  pnlLista.Handle,
  CreateRoundRectRgn(
    0, 0,
    pnlLista.Width,
    pnlLista.Height,
    24, 24
  ),
  True
);

end;

procedure TfrmExames.btnAlterarClick(Sender: TObject);
begin

edtNome.Text := dmConexao.ADOQuery1.FieldByName('Nome').AsString;


end;

procedure TfrmExames.btnCadastrarClick(Sender: TObject);
begin

  dmConexao.ADOQuery1.Close;

  dmConexao.ADOQuery1.SQL.Clear;

  dmConexao.ADOQuery1.SQL.Add(
    'INSERT INTO dbo.Exames ' +
    '(Nome, Idade, Genero, Endereco, Celular, ResultadoTeste, Observacao) ' +
    'VALUES ' +
    '(:Nome, :Idade, :Genero, :Endereco, :Celular, :ResultadoTeste, :Observacao)'
  );

  dmConexao.ADOQuery1.Parameters.ParamByName('Nome').Value := edtNome.Text;
  dmConexao.ADOQuery1.Parameters.ParamByName('Idade').Value := StrToInt(edtIdade.Text);
  dmConexao.ADOQuery1.Parameters.ParamByName('Genero').Value := cbGenero.Text;
  dmConexao.ADOQuery1.Parameters.ParamByName('Endereco').Value := edtEndereco.Text;
  dmConexao.ADOQuery1.Parameters.ParamByName('Celular').Value := edtCelular.Text;
  dmConexao.ADOQuery1.Parameters.ParamByName('ResultadoTeste').Value := cbResultadoTeste.Text;
  dmConexao.ADOQuery1.Parameters.ParamByName('Observacao').Value := memObservacao.Lines.Text;
  dmConexao.ADOQuery1.ExecSQL;
  dmConexao.ADOQuery1.Close;
  dmConexao.ADOQuery1.SQL.Clear;
  dmConexao.ADOQuery1.SQL.Add('SELECT * FROM dbo.Exames');
  dmConexao.ADOQuery1.Open;

end;

procedure TfrmExames.btnExcluirClick(Sender: TObject);
var
  IdSelecionado: Integer;
begin

  if dmConexao.ADOQuery1.IsEmpty then
  begin
    ShowMessage('Selecione um registro para excluir!');
    Exit;
  end;

  if MessageDlg('Deseja realmente excluir este registro?',
    mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
    Exit;

  IdSelecionado := dmConexao.ADOQuery1.FieldByName('Id').AsInteger;

  dmConexao.ADOQuery1.Close;
  dmConexao.ADOQuery1.SQL.Clear;

  dmConexao.ADOQuery1.SQL.Add(
    'DELETE FROM dbo.Exames WHERE Id = :Id'
  );

  dmConexao.ADOQuery1.Parameters.ParamByName('Id').Value := IdSelecionado;

  dmConexao.ADOQuery1.ExecSQL;

  dmConexao.ADOQuery1.Close;
  dmConexao.ADOQuery1.SQL.Clear;
  dmConexao.ADOQuery1.SQL.Add('SELECT * FROM dbo.Exames');
  dmConexao.ADOQuery1.Open;

end;

procedure TfrmExames.edtCelularEnter(Sender: TObject);
begin
  edtCelular.Text := StringReplace(edtCelular.Text, '(', '', [rfReplaceAll]);
  edtCelular.Text := StringReplace(edtCelular.Text, ')', '', [rfReplaceAll]);
  edtCelular.Text := StringReplace(edtCelular.Text, ' ', '', [rfReplaceAll]);
  edtCelular.Text := StringReplace(edtCelular.Text, '-', '', [rfReplaceAll]);
end;

procedure TfrmExames.edtCelularExit(Sender: TObject);
begin

if Length(edtCelular.Text) = 10 then
  edtCelular.Text := '(' + Copy(edtCelular.Text, 1, 2) + ') ' +
                     Copy(edtCelular.Text, 3, 4) + '-' +
                     Copy(edtCelular.Text, 7, 4)

else if Length(edtCelular.Text) = 11 then
  edtCelular.Text := '(' + Copy(edtCelular.Text, 1, 2) + ') ' +
                     Copy(edtCelular.Text, 3, 5) + '-' +
                     Copy(edtCelular.Text, 8, 4);

end;

procedure TfrmExames.edtCelularKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin

if (ssCtrl in Shift) and (Key = Ord('A')) then
begin
  edtCelular.SelectAll;
  Key := 0;
end;

end;

procedure TfrmExames.edtCelularKeyPress(Sender: TObject; var Key: Char);
begin

if not (TCharacter.IsDigit(Key) or (Key < #32)) then
  Key := #0;

if (Length(edtCelular.Text) >= 11) and (Key <> #8) then
  Key := #0;

end;

procedure TfrmExames.edtIdadeKeyPress(Sender: TObject; var Key: Char);
begin

if not (TCharacter.IsDigit(Key) or (Key = #8) or (GetKeyState(VK_CONTROL) < 0)) then
    Key := #0;

end;

procedure TfrmExames.edtNomeKeyPress(Sender: TObject; var Key: Char);
begin

if not (TCharacter.IsLetter(Key) or (Key = ' ') or (Key = #8) or (GetKeyState(VK_CONTROL) < 0)) then
  Key := #0;

end;


end.
