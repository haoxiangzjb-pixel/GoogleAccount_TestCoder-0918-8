with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   -- 定义一个随机数生成器用于生成随机消息ID
   subtype Message_ID_Range is Integer range 1..1000;
   package Random_IDs is new Ada.Numerics.Discrete_Random(Message_ID_Range);
   use Random_IDs;
   
   -- 声明任务类型
   task type Message_Task;
   
   -- 创建任务类型
   task body Message_Task is
      Gen : Generator;
      My_ID : Integer;
      Random_Delay : Integer;
   begin
      Reset(Gen);
      My_ID := Integer(Random(Gen) mod 100); -- 任务ID
      Random_Delay := Integer(Random(Gen) mod 5); -- 随机延迟
      
      -- 打印开始消息
      Ada.Text_IO.Put_Line("Task " & Integer'Image(My_ID) & " started");
      
      -- 等待随机时间
      delay Duration(Random_Delay);
      
      -- 打印结束消息
      Ada.Text_IO.Put_Line("Task " & Integer'Image(My_ID) & " finished after" & 
                           Integer'Image(Random_Delay) & " seconds");
   end Message_Task;
   
   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Ada.Text_IO.Put_Line("Main program started");
   Ada.Text_IO.Put_Line("Creating 5 parallel tasks...");
   
   -- 等待所有任务完成（通过延迟确保它们有时间完成）
   delay 10.0;
   
   Ada.Text_IO.Put_Line("Main program ending");
end Parallel_Messages;