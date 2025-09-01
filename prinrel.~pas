unit prinrel;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons;

type
  Tfrelguia = class(TForm)
    BitBtn1: TBitBtn;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    edt1: TDateTimePicker;
    edt2: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frelguia: Tfrelguia;

implementation

uses relguia, inssdb;

{$R *.DFM}

procedure Tfrelguia.Button1Click(Sender: TObject);
begin
  rguia.Preview ;
end;

procedure Tfrelguia.BitBtn1Click(Sender: TObject);
begin
   idb.qguia.Active := false;
   idb.qguia.Params[0].AsDate := edt1.Date ;
   idb.qguia.Params[1].AsDate := edt2.Date ;
   idb.qguia.Active := true;
   rguia.Preview ;
end;

procedure Tfrelguia.FormActivate(Sender: TObject);
begin
   edt1.Date:=date;
   edt2.Date:=date;
end;

end.
