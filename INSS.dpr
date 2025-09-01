program INSS;

uses
  Forms,
  frmmain in 'frmmain.pas' {frminicial},
  inssdb in 'inssdb.pas' {idb: TDataModule},
  cond in 'cond.pas' {frmcond},
  frmgg in 'frmgg.pas' {frmgerar},
  frmff in 'frmff.pas' {frmfo},
  relguia in 'relguia.pas' {rguia: TQuickRep},
  prinrel in 'prinrel.pas' {frelguia};

{$R *.RES}

begin
  Application.Initialize;
  Application.CreateForm(Tfrminicial, frminicial);
  Application.CreateForm(Tidb, idb);
  Application.CreateForm(Tfrmcond, frmcond);
  Application.CreateForm(Tfrmgerar, frmgerar);
  Application.CreateForm(Tfrmfo, frmfo);
  Application.CreateForm(Trguia, rguia);
  Application.CreateForm(Tfrelguia, frelguia);
  Application.Run;
end.
