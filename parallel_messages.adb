-- Ada程序演示任务并行打印消息
with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   -- 定义一个任务类型用于并行打印
   task type Message_Task is
      entry Start(Msg : String; Task_Id : Integer);
   end Message_Task;

   -- 任务类型的实现
   task body Message_Task is
      Received_Msg : String(1..100);
      Msg_Length : Natural;
      Task_Number : Integer;
      package Random_Generator is new Ada.Numerics.Discrete_Random(Integer);
      Gen : Random_Generator.Generator;
   begin
      accept Start(Msg : String; Task_Id : Integer) do
         Received_Msg(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
         Task_Number := Task_Id;
      end Start;

      Random_Generator.Reset(Gen);

      -- 模拟一些处理时间
      delay Duration(Random_Generator.Random(Gen) mod 5) * 0.2;

      Put_Line("Task" & Integer'Image(Task_Number) & ": " & Received_Msg(1..Msg_Length));

      -- 再次延迟并打印第二条消息
      delay Duration(Random_Generator.Random(Gen) mod 3) * 0.3;
      Put_Line("Task" & Integer'Image(Task_Number) & " finished its work!");
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 启动所有任务
   Task1.Start("Hello from Task 1!", 1);
   Task2.Start("Greetings from Task 2!", 2);
   Task3.Start("Message from Task 3 here!", 3);
   Task4.Start("Task 4 says hi!", 4);
   Task5.Start("Task 5 is alive!", 5);

   Put_Line("All tasks started, waiting for them to complete...");
   
   -- 程序主任务等待所有子任务完成
   delay 3.0;  -- 等待所有任务完成
   
   Put_Line("All tasks completed!");
end Parallel_Messages;