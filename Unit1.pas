unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Timer1: TTimer;
    Timer2: TTimer;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Timer2Timer(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

  function nsCopyFormScreen(Left : Integer = -1; Top : Integer = -1; AWidth : Integer = -1; AHeight : Integer = -1): Boolean;

implementation
uses MyFormUtils,MyGraphicUtils,SIMouseKeyboard,MyShellUtils,uPublics;

{$R *.dfm}

function IsBmpSame(bmp1,bmp2: TBitmap): Boolean;
var
  i,j: Integer;
  ScanLine1,ScanLine2: PByteArray;
  Count: Integer;
begin
// 比较两个位图是否相同
  Result := (bmp1.Height = bmp2.Height) and
            (bmp1.Width = bmp2.Width) and
            (bmp1.PixelFormat = bmp2.PixelFormat);
  if Result then
  begin
    i := Integer(bmp1.PixelFormat);
    if i < 4 then
      i := 4
    else if i = 4 then
      inc(i);
    Count := (i - 3) * bmp1.Width - 1;
    for i:=0 to bmp1.Height-1 do
    begin
      ScanLine1 := bmp1.ScanLine[i];
      ScanLine2 := bmp2.ScanLine[i];
      for j := 0 to Count do
        if ScanLine1[j] <> ScanLine2[j] then
        begin
          Result := False;
          Exit;
        end;
    end;
  end;
end;




function nsCopyFormScreen(Left,Top,AWidth,AHeight : Integer): Boolean;
const
 BD_BITCOUNT = 24; //图象位数
var
    Wnd : HWND;
    DC,MemDC : HDC;
    Bitmap,OldBitmap : HBITMAP;
    BitInfo : TBitmapInfo;
  ScreenWidth: Integer;
  ScreenHeight: Integer;
  LBmp:TBitmap;
begin
    LBmp:=TBitmap.Create;
    ScreenWidth :=GetSystemMetrics(SM_CXSCREEN);
    ScreenHeight:=GetSystemMetrics(SM_CYSCREEN);
    //参数调整
    if (Left<0) or (Left>=ScreenWidth) then Left:=0;
    if (Top<0) or (Top>=ScreenHeight) then Top:=0;
    if AWidth<=0 then AWidth:=ScreenWidth-Left;
    if AHeight<=0 then AHeight:=ScreenHeight-Top;
    //数据初始化
   { if not InitData(AWidth,AHeight) then
    begin
        result:=false;
        exit;
    end;}
    //截图
    Wnd:=GetDesktopWindow();
    DC:=GetWindowDC(Wnd);
   	MemDC:=CreateCompatibleDC(DC);
	  Bitmap:=CreateCompatibleBitmap(DC,AWidth,AHeight);
   	OldBitmap:=SelectObject(MemDC,Bitmap);
    result:=BitBlt(MemDC,0,0,AWidth,AHeight,DC,Left,Top,SRCCOPY);
    Bitmap:=SelectObject(MemDC,OldBitmap);
    LBmp.Handle:=Bitmap;
    LBmp.SaveToFile('C:\Users\Administrator\Desktop\111\TEST.bmp');
    LBmp.Free;
    if not result then
    begin
        DeleteDC(MemDC);
        DeleteObject(Bitmap);
        ReleaseDC(Wnd,DC);
       // self.Error:='截图失败！';
        exit;
    end;

    DeleteDC(MemDC);
    DeleteObject(Bitmap);
    ReleaseDC(Wnd,DC);
end;


procedure ClickLoginButton();
var
 mp:TPoint;
begin
 mp.X:=(screen.WorkAreaHeight div 2)+100;
 mp.Y:=screen.WorkAreaWidth div 2;
 MyFormUtils.MoveMouseCursor(mp);
end;

procedure ClickPasswordBox();
var
 mp:TPoint;
begin
 mp.X:=(screen.WorkAreaHeight div 2)+100;
 mp.Y:=screen.WorkAreaWidth div 2-80;
 MyFormUtils.MoveMouseCursor(mp);
end;

procedure ClickOpenKeyborad();
var
 mp:TPoint;
begin
 mp.X:=(screen.WorkAreaWidth div 2)+110;
 mp.Y:=screen.WorkAreaHeight div 2+75;
 MyFormUtils.MoveMouseCursor(mp);
end;


procedure Press_C_char();
var
 mp:TPoint;
begin
 mp.X:=(screen.WorkAreaWidth div 2)+110+15;
 mp.Y:=screen.WorkAreaHeight div 2+75+50;
 MyFormUtils.MoveMouseCursor(mp);
end;



procedure TForm1.Button1Click(Sender: TObject);
var
 mp:TPoint;
  leftX: Extended;
  leftY: Extended;
begin
{ClickPasswordBox();
sleep(800);
ClickLoginButton();
sleep(800); }

{ClickOpenKeyborad();
sleep(800);
Press_C_char();
}

leftX:=(522/screen.WorkAreaWidth);  //0.40
showmessage(floattostr(leftX));
leftY:=(515/screen.WorkAreaHeight);  //0.52
showmessage(floattostr(leftY));

end;

procedure TForm1.Button2Click(Sender: TObject);
var
  bmp1,bmp2: TBitmap;
begin

bmp1:=TBitmap.Create;
bmp2:=TBitmap.Create;

try
  bmp1.LoadFromFile('QQNum.bmp');
  bmp2.LoadFromFile('QQNum3.bmp');

  if IsBmpSame(bmp1,bmp2) then
     showmessage('both bmp is same');
finally
   bmp1.Free;
   bmp2.Free;
end;

end;

procedure TForm1.Button3Click(Sender: TObject);
var
  bit:TBitmap;
begin
  //nsCopyFormScreen(518,509,217,32); //精确截图
  //非精确截图，按比例计算截图方法
  nsCopyFormScreen(round(screen.WorkAreaWidth*0.4),round(screen.WorkAreaHeight*0.52),217,32);
  showmessage('ok');
end;

procedure TForm1.Button4Click(Sender: TObject);
begin
//MyShellUtils.OpenUrl('C:\Program Files (x86)\Tencent\QQ\Bin\QQScLauncher.exe');
uPublics.ExecAppWait('C:\Program Files (x86)\Tencent\QQ\Bin\QQScLauncher.exe','','QQScLauncher.exe');
Timer2.Enabled:=True;
end;

procedure TForm1.Button5Click(Sender: TObject);
begin
// 先移动鼠标指针到滑块上方位置

//按下鼠标左键

//
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  SIKeyInput('chinabc123@3832',300);
  Timer1.Enabled:=false;
end;

procedure TForm1.Timer2Timer(Sender: TObject);
var
 hActive,hQQ:HWnd;
begin
  hActive:=0;
  hQQ:=0;
  hQQ:=Findwindow('TXGuiFoundation','QQ');
  hActive:= winapi.Windows.GetForegroundWindow;

  while hQQ=0 do
  begin
    application.ProcessMessages;
    sleep(1);
    hQQ:=Findwindow('TXGuiFoundation','QQ');
    hActive:= winapi.Windows.GetForegroundWindow;
  end;

    if hActive=hQQ then
    begin
       ClickPasswordBox();
       Timer2.Enabled:=false;
       Timer1.Enabled:=true;
       sleep(200);
    end
    else
       winapi.Windows.SetForegroundWindow(hQQ);

end;

end.
