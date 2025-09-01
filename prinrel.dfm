object frelguia: Tfrelguia
  Left = 192
  Top = 107
  Width = 544
  Height = 291
  Caption = '<<   Imprimir - guia     >>'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  object BitBtn1: TBitBtn
    Left = 216
    Top = 224
    Width = 105
    Height = 33
    Caption = 'Emitir guia'
    TabOrder = 0
    OnClick = BitBtn1Click
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333330000000
      00003333377777777777333330FFFFFFFFF03FF3F7FFFF33FFF7003000000FF0
      00F077F7777773F77737E00FBFBFB0FFFFF07773333FF7FF33F7E0FBFB00000F
      F0F077F333777773F737E0BFBFBFBFB0FFF077F3333FFFF733F7E0FBFB00000F
      F0F077F333777773F737E0BFBFBFBFB0FFF077F33FFFFFF733F7E0FB0000000F
      F0F077FF777777733737000FB0FFFFFFFFF07773F7F333333337333000FFFFFF
      FFF0333777F3FFF33FF7333330F000FF0000333337F777337777333330FFFFFF
      0FF0333337FFFFFF7F37333330CCCCCC0F033333377777777F73333330FFFFFF
      0033333337FFFFFF773333333000000003333333377777777333}
    NumGlyphs = 2
  end
  object GroupBox1: TGroupBox
    Left = 8
    Top = 8
    Width = 521
    Height = 209
    Caption = 'Guia     ->>'
    TabOrder = 1
    object GroupBox2: TGroupBox
      Left = 8
      Top = 16
      Width = 505
      Height = 57
      Caption = 'Data Lançamento    ->>'
      TabOrder = 0
      object Label1: TLabel
        Left = 56
        Top = 24
        Width = 36
        Height = 13
        Caption = 'Inicial  :'
      end
      object Label2: TLabel
        Left = 304
        Top = 24
        Width = 34
        Height = 13
        Caption = 'Final   :'
      end
      object edt1: TDateTimePicker
        Left = 96
        Top = 24
        Width = 121
        Height = 25
        CalAlignment = dtaLeft
        Date = 38016.5855642361
        Time = 38016.5855642361
        DateFormat = dfShort
        DateMode = dmComboBox
        Kind = dtkDate
        ParseInput = False
        TabOrder = 0
      end
      object edt2: TDateTimePicker
        Left = 344
        Top = 24
        Width = 137
        Height = 25
        CalAlignment = dtaLeft
        Date = 38016.5857650463
        Time = 38016.5857650463
        DateFormat = dfShort
        DateMode = dmComboBox
        Kind = dtkDate
        ParseInput = False
        TabOrder = 1
      end
    end
  end
end
