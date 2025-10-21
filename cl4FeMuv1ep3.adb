with Ada.Text_IO;
with Ada.Task_Identification;
with Ada.Numerics.Discrete_Random;

procedure parallel_message_task is
   package TIO renames Ada.Text_IO;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(Msg : String);
   end Message_Task;
   
   -- 任务类型的实现
   task body Message_Task is
      My_Message : String(1..100);
      Msg_Length : Natural;
      task_id : Ada.Task_Identification.Task_Id := Ada.Task_Identification.Current_Task;
      task_name : Ada.Task_Identification.Task_Name_Array := Ada.Task_Identification.Image(task_id);
   begin
      accept Start(Msg : String) do
         My_Message(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
      end Start;
      
      for i in 1..5 loop
         TIO.Put_Line("Task " & task_name & " says: " & My_Message(1..Msg_Length) & " (iteration " & Integer'Image(i) & ")");
         delay 0.1; -- 稍微延迟以显示并行性
      end loop;
   end Message_Task;
   
   -- 创建多个任务实例
   task1 : Message_Task;
   task2 : Message_Task;
   task3 : Message_Task;

begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动任务并发送不同的消息
   task1.Start("Hello from Task 1!");
   task2.Start("Greetings from Task 2!");
   task3.Start("Message from Task 3!");
   
   TIO.Put_Line("All tasks initiated. Waiting for completion...");
   
   -- 主程序等待一段时间以允许任务完成
   delay 1.0;
   
   TIO.Put_Line("Main program ending.");
end parallel_message_task;