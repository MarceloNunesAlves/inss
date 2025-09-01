unit cond;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, Db, Buttons;

type
  Tfrmcond = class(TForm)
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edt2: TEdit;
    edt3: TEdit;
    edt4: TEdit;
    edt5: TEdit;
    edt6: TMaskEdit;
    edt7: TMaskEdit;
    edt1: TEdit;
    BitBtn4: TBitBtn;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn7: TBitBtn;
    bbof: TBitBtn;
    bv: TBitBtn;
    ba: TBitBtn;
    beof: TBitBtn;
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure bbofClick(Sender: TObject);
    procedure bvClick(Sender: TObject);
    procedure baClick(Sender: TObject);
    procedure beofClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure mostrar;
    procedure gravar;
    procedure limpar;
  end;

var
  frmcond: Tfrmcond;

implementation

uses inssdb;

{$R *.DFM}

procedure Tfrmcond.mostrar ;
begin
    edt1.Text := idb.tbc.Fields[0].AsString ;
    edt2.Text := idb.tbc.Fields[1].AsString ;
    edt3.Text := idb.tbc.Fields[2].AsString ;
    edt4.Text := idb.tbc.Fields[3].AsString ;
    edt5.Text := idb.tbc.Fields[4].AsString ;
    edt6.Text := idb.tbc.Fields[5].AsString ;
    edt7.Text := idb.tbc.Fields[6].AsString ;
end;

procedure Tfrmcond.gravar ;
begin
 idb.tbc.Fields[0].AsString := edt1.Text ;
 idb.tbc.Fields[1].AsString := edt2.Text ;
 idb.tbc.Fields[2].AsString := edt3.Text ;
 idb.tbc.Fields[3].AsString := edt4.Text ;
 idb.tbc.Fields[4].AsString := edt5.Text ;
 idb.tbc.Fields[5].AsString := edt6.Text ;
 idb.tbc.Fields[6].AsString := edt7.Text ;
 idb.tbc.Post ;
end;

procedure Tfrmcond.limpar ;
begin
    edt1.Text := '' ;
    edt2.Text := '' ;
    edt3.Text := '' ;
    edt4.Text := '' ;
    edt5.Text := '' ;
    edt6.Text := '' ;
    edt7.Text := '' ;
end;

procedure Tfrmcond.BitBtn4Click(Sender: TObject);
begin
  idb.tbc.Insert ;
  gravar;
  showmessage ('Registro foi incluido com sucesso !');
  limpar;
end;

procedure Tfrmcond.BitBtn5Click(Sender: TObject);
begin
  idb.tbc.delete ;
  showmessage ('Registro foi excluido com sucesso !');
  limpar;
end;

procedure Tfrmcond.BitBtn6Click(Sender: TObject);
begin
  idb.tbc.edit;
  gravar;
  showmessage ('Registro foi alterado com sucesso !');
  limpar;
end;

procedure Tfrmcond.bbofClick(Sender: TObject);
begin
   if idb.tbc.Bof then
   begin
      bbof.Enabled := false;
      bv.Enabled :=  false;
      beof.Enabled := true;
      ba.Enabled :=  true;
   end
   else begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      idb.tbc.first ;
      mostrar;
   end;
end;

procedure Tfrmcond.bvClick(Sender: TObject);
begin
   if idb.tbc.Bof then
   begin
      bbof.Enabled := false;
      bv.Enabled :=  false;
      beof.Enabled := true;
      ba.Enabled :=  true;
   end
   else begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      idb.tbc.prior ;
      mostrar;
   end;
end;

procedure Tfrmcond.baClick(Sender: TObject);
begin
   if idb.tbc.eof then
   begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      beof.Enabled := false;
      ba.Enabled :=  false;
   end
   else begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      idb.tbc.next ;
      mostrar;
   end;
end;

procedure Tfrmcond.beofClick(Sender: TObject);
begin
   if idb.tbc.eof then
   begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      beof.Enabled := false;
      ba.Enabled :=  false;
   end
   else begin
      bbof.Enabled := true;
      bv.Enabled :=  true;
      idb.tbc.last ;
      mostrar;
   end;
end;

end.
