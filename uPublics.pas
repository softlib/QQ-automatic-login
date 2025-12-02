unit uPublics;

interface
uses sysutils,shellapi,forms;

function FindProcess(aFileName:   String):   boolean;

function ExecAppWait(AppName, Params,AProcessNameToCheck: String): Boolean;

implementation
uses Tlhelp32;


function FindProcess(aFileName:   String):   boolean;             //   zxf   add   2007-4-3   判断本机是否在运行后台程序
var   hSnapshot:THandle;                   //获取进程列表
        lppe:TProcessEntry32;             //用于查找进程
        Found:boolean;                           //用于判断进程是否历遍完成
begin
      Result:=false;
      hSnapshot:=CreateToolhelp32Snapshot(TH32CS_SNAPPROCESS,0);   //获取系统进程列表
      lppe.dwSize:=SizeOf(TProcessEntry32);   //在调用Process32First   API之前,需要初始化lppe记录的大小
      Found:=Process32First(hSnapshot,lppe);   //将进程列表的第一个进程信息读入lppe记录中
      while   Found   do
      begin
          if   (UpperCase(ExtractFileName(lppe.szExeFile))=UpperCase(aFileName))   or   (UpperCase(lppe.szExeFile)=UpperCase(aFileName))   then
          begin
              Result:=true;
              break;
          end;
          Found   :=   Process32Next(hSnapshot,   lppe);   //将进程列表的下一个进程信息读入lppe记录中
      end;
end;


function ExecAppWait(AppName, Params,AProcessNameToCheck: String): Boolean;
var
  ShellExInfo: TShellExecuteInfo;
  ret: Integer;
begin

 {//重要提示：该注释的代码在某些win10机器上无法运行，具体原因未知。
  FillChar(ShellExInfo, SizeOf(ShellExInfo), 0);
  with ShellExInfo do
  begin
    cbSize       := SizeOf(ShellExInfo);
    fMask        := see_Mask_NoCloseProcess;
    Wnd          := Application.Handle;
    lpFile       := PChar(AppName);
    lpParameters := PChar(Params);
    nShow        := SW_HIDE;
  end;
  Result := ShellExecuteEx(@ShellExInfo);
  exit;
  if Result then
    while WaitForSingleObject(ShellExInfo.HProcess, 100) = WAIT_TIMEOUT do
    begin
      Application.ProcessMessages;
      if Application.Terminated then
        Break;
    end;}

   ret:= shellexecute(0,'open',PChar(AppName),PChar(Params),nil,0);
   //if ret>32 then
  // begin
   sleep(1000);
  //检查当前任务进程中是否存在 trspub.exe
  if FindProcess(AProcessNameToCheck) then
  begin
    while True do
    begin
       application.ProcessMessages;
       sleep(1);
       if Not FindProcess(AProcessNameToCheck) then
          Break;
    end;
   end;
   //end
   //else
     //showmessage('打开失败');


end;

end.
