unit frmgg;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, Db, DBTables;

type
  Tfrmgerar = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    edt1: TEdit;
    Label2: TLabel;
    lblc: TLabel;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    edt2: TComboBox;
    Label4: TLabel;
    edt3: TMaskEdit;
    GroupBox3: TGroupBox;
    Label5: TLabel;
    edt4: TEdit;
    Label6: TLabel;
    edt5: TMaskEdit;
    Label7: TLabel;
    edt6: TMaskEdit;
    Label8: TLabel;
    edt7: TEdit;
    Label9: TLabel;
    edt8: TEdit;
    Label10: TLabel;
    edt9: TEdit;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    edt10: TMaskEdit;
    Label11: TLabel;
    Label12: TLabel;
    lbllanc: TLabel;
    bbof: TBitBtn;
    bv: TBitBtn;
    ba: TBitBtn;
    beof: TBitBtn;
    DataSource1: TDataSource;
    BitBtn1: TBitBtn;
    qforn: TQuery;
    qfornNome: TStringField;
    qfornCnpj: TStringField;
    procedure edt1KeyPress(Sender: TObject; var Key: Char);
    procedure edt2KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure bbofClick(Sender: TObject);
    procedure bvClick(Sender: TObject);
    procedure baClick(Sender: TObject);
    procedure beofClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure edt8KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    cf:integer;
    procedure mostrar;
    procedure gravar;
    procedure limpar;
    procedure forn;
  end;

var
  frmgerar: Tfrmgerar;

implementation

uses inssdb;

{$R *.DFM}

procedure Tfrmgerar.mostrar ;
begin
    edt1.Text := idb.tbl.Fields[2].AsString ;
    edt2.Text := idb.tbl.Fields[3].AsString ;
    edt3.Text := idb.tbl.Fields[7].AsString ;
    edt4.Text := idb.tbl.Fields[4].AsString ;
    edt5.Text := idb.tbl.Fields[5].AsString ;
    edt6.Text := idb.tbl.Fields[6].AsString ;
    edt7.Text := idb.tbl.Fields[8].AsString ;
    edt8.Text := idb.tbl.Fields[9].AsString ;
    edt9.Text := idb.tbl.Fields[10].AsString ;
    edt10.Text := idb.tbl.Fields[1].AsString ;
    lbllanc.Caption  := idb.tbl.Fields[0].AsString ;
end;

procedure Tfrmgerar.gravar ;
begin
 idb.tbl.Fields[2].AsString := edt1.Text ;
 idb.tbl.Fields[3].AsString := edt2.Text ;
 idb.tbl.Fields[7].AsString := edt3.Text ;
 idb.tbl.Fields[4].AsString := edt4.Text ;
 idb.tbl.Fields[5].AsString := edt5.Text ;
 idb.tbl.Fields[6].AsString := edt6.Text ;
 idb.tbl.Fields[8].AsString := formatfloat('##,##0.00',strtofloat(edt7.Text)) ;
 idb.tbl.Fields[9].AsString := formatfloat('##,##0.00',strtofloat(edt8.Text)) ;
 idb.tbl.Fields[10].AsString := formatfloat('##,##0.00',strtofloat(edt9.Text)) ;
 idb.tbl.Fields[1].AsString := edt10.Text ;
 idb.tbl.Post ;
 if cf=1 then
  begin
     idb.tbf.Insert ;
     idb.tbf.Fields[0].AsString := edt2.Text ;
     idb.tbf.Fields[1].AsString := edt3.Text ;
     idb.tbf.Post ;
     cf:=0;
  end;
end;

procedure Tfrmgerar.limpar ;
begin
    edt1.Text := '' ;
    edt2.Text := '' ;
    edt3.Text := '' ;
    edt4.Text := '' ;
    edt5.Text := '' ;
    edt6.Text := '' ;
    edt7.Text := '' ;
    edt8.Text := '' ;
    edt9.Text := '' ;
    lbllanc.Caption  := '' ;
    lblc.Caption :='';
end;

procedure Tfrmgerar.edt1KeyPress(Sender: TObject; var Key: Char);
var opt : TLocateOptions;
begin
  if key=#13 then
  begin
     if idb.tbc.Locate('cod',edt1.text,opt) then
      begin
         lblc.Caption := idb.tbc.fieldbyname('nome').value;
      end
      else begin
          showmessage ('Este condomínio não esta cadastrado !');
      end;
      edt2.SetFocus ;
  end;
end;

procedure Tfrmgerar.edt2KeyPress(Sender: TObject; var Key: Char);
var opt : TLocateOptions;
begin
  if key=#13 then
  begin
     if idb.tbf.Locate('nome',edt2.text,opt) then
      begin
         edt3.Text := idb.tbf.fieldbyname('cnpj').value;
         edt4.SetFocus ;
      end
      else begin
          showmessage ('Este fornecedor não esta cadastrado !');
          cf:=1;
          edt3.SetFocus ;
      end;
  end;
end;

procedure Tfrmgerar.BitBtn4Click(Sender: TObject);
begin
  idb.tbl.Insert ;
  gravar;
  showmessage ('Registro foi incluido com sucesso !');
  limpar;
  forn;
end;

procedure Tfrmgerar.BitBtn6Click(Sender: TObject);
begin
  idb.tbl.Edit;
  gravar;
  showmessage ('Registro foi alterado com sucesso !');
  limpar;
  forn;
end;

procedure Tfrmgerar.BitBtn5Click(Sender: TObject);
begin
  idb.tbl.Delete;
  showmessage ('Registro foi excluido com sucesso !');
  limpar;
  forn;
end;

procedure Tfrmgerar.bbofClick(Sender: TObject);
begin
   if idb.tbl.Bof then
   begin
      bbof.Enabled := false;
      bv.Enabled :=  false;
      beof.Enabled := true;
      ba.Enabled :=  true;
   end
   else begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      idb.tbl.first ;
      mostrar;
   end;
end;

procedure Tfrmgerar.bvClick(Sender: TObject);
begin
  if idb.tbl.Bof then
  begin
      bbof.Enabled := false;
      bv.Enabled :=  false;
      beof.Enabled := true;
      ba.Enabled :=  true;
   end else
   begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      idb.tbl.prior ;
      mostrar;
   end;
end;

procedure Tfrmgerar.baClick(Sender: TObject);
begin
   if idb.tbl.eof then
   begin
      beof.Enabled := false;
      ba.Enabled :=  false;
      bbof.Enabled := true;
      bv.Enabled :=  true;
   end else
   begin
      beof.Enabled := true;
      ba.Enabled :=  true;
      idb.tbl.next ;
      mostrar;
   end;
end;

procedure Tfrmgerar.beofClick(Sender: TObject);
begin
   if idb.tbl.eof then
   begin
      beof.Enabled := false;
      ba.Enabled :=  false;
      bbof.Enabled := true;
      bv.Enabled :=  true;
   end else
   begin
      beof.Enabled := true;
      ba.Enabled :=  true;
      idb.tbl.Last ;
      mostrar;
   end;
end;


procedure Tfrmgerar.FormActivate(Sender: TObject);
begin
   edt10.Text := datetostr(date);
   forn;
end;

procedure Tfrmgerar.edt8KeyPress(Sender: TObject; var Key: Char);
begin
 if key=#13 then
 begin
    edt9.Text := floattostr(strtofloat(edt7.text)+strtofloat(edt8.text));
    edt9.SetFocus ;
 end;
end;

procedure Tfrmgerar.BitBtn1Click(Sender: TObject);
begin
  limpar;
end;

procedure Tfrmgerar.forn ;
var x:integer;
begin
  edt2.Clear ;
  qforn.close;
  qforn.Open;
  qforn.First ;
  for x:=0 to qforn.RecordCount -1 do
  begin
     edt2.Items.Add (qforn.fields[0].asstring);
     qforn.Next;
  end;
end;
end.
