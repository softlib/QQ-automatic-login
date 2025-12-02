object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 313
  ClientWidth = 418
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 88
    Top = 40
    Width = 113
    Height = 33
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 88
    Top = 96
    Width = 121
    Height = 33
    Caption = #27604#36739#20004#20010#22270#29255
    TabOrder = 1
    OnClick = Button2Click
  end
  object Button3: TButton
    Left = 88
    Top = 152
    Width = 113
    Height = 33
    Caption = #21306#22495#25130#22270
    TabOrder = 2
    OnClick = Button3Click
  end
  object Button4: TButton
    Left = 88
    Top = 208
    Width = 129
    Height = 41
    Caption = #25171#24320'QQ'#24182#33258#21160#30331#24405
    TabOrder = 3
    OnClick = Button4Click
  end
  object Button5: TButton
    Left = 88
    Top = 264
    Width = 129
    Height = 33
    Caption = #25302#21160#28369#22359#21040#25351#23450#20301#32622
    TabOrder = 4
    OnClick = Button5Click
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 200
    OnTimer = Timer1Timer
    Left = 296
    Top = 72
  end
  object Timer2: TTimer
    Enabled = False
    Interval = 500
    OnTimer = Timer2Timer
    Left = 296
    Top = 168
  end
end
