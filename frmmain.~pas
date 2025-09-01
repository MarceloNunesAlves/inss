unit frmmain;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ToolWin, Menus;

type
  Tfrminicial = class(TForm)
    MainMenu1: TMainMenu;
    Gu1: TMenuItem;
    Gerar1: TMenuItem;
    Imprimir1: TMenuItem;
    Condomnio1: TMenuItem;
    Cadastro1: TMenuItem;
    Relatrio1: TMenuItem;
    Fornecedor1: TMenuItem;
    Cadastro2: TMenuItem;
    Relatrio2: TMenuItem;
    Sair1: TMenuItem;
    ToolBar1: TToolBar;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    ToolButton1: TToolButton;
    BitBtn4: TBitBtn;
    ToolButton2: TToolButton;
    BitBtn5: TBitBtn;
    procedure Gerar1Click(Sender: TObject);
    procedure Cadastro1Click(Sender: TObject);
    procedure Cadastro2Click(Sender: TObject);
    procedure Sair1Click(Sender: TObject);
    procedure Imprimir1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frminicial: Tfrminicial;

implementation

uses cond, frmgg, frmff, prinrel;

{$R *.DFM}

procedure Tfrminicial.Gerar1Click(Sender: TObject);
begin
  frmgerar.Show;
end;

procedure Tfrminicial.Cadastro1Click(Sender: TObject);
begin
  frmcond.Show;
end;

procedure Tfrminicial.Cadastro2Click(Sender: TObject);
begin
  frmfo.Show;
end;


procedure Tfrminicial.Sair1Click(Sender: TObject);
begin
  close;
end;

procedure Tfrminicial.Imprimir1Click(Sender: TObject);
begin
  frelguia.Show;
end;

end.
