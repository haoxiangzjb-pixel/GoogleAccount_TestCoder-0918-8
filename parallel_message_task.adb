with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification;

procedure parallel_message_task is

   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id := Ada.Task_Identification.Current_Task;
      Task_Name : String := Ada.Task_Identification.Image(Task_Id);
   begin
      for I in 1..5 loop
         Put_Line("Task " & Task_Name & " printing message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以允许其他任务运行
      end loop;
   end Printer_Task;
   
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   null; -- 实际上任务会在程序结束时自动完成
   
end parallel_message_task;