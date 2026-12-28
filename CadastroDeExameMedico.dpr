program CadastroDeExameMedico;

uses
  Vcl.Forms,
  CadastroDeExamesMedicos in 'CadastroDeExamesMedicos.pas' {frmExames},
  UDMConexao in 'UDMConexao.pas' {dmConexao: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmExames, frmExames);
  Application.CreateForm(TdmConexao, dmConexao);
  Application.Run;
end.
