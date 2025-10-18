with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   -- 定义任务类型
   task type Message_Task;
   
   -- 实现任务
   task body Message_Task is
      Gen : Random_Int.Generator;
      Rand_Num : Integer;
   begin
      Reset(Gen);
      Rand_Num := Random(Gen);
      delay Duration(Rand_Num mod 3); -- 随机延迟
      Ada.Text_IO.Put_Line("Task " & Integer'Image(Rand_Num) & " is printing a message!");
   end Message_Task;
   
   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;
   
begin
   Ada.Text_IO.Put_Line("Starting parallel message tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 实际上任务会在程序结束前完成
   
end Parallel_Message_Task;