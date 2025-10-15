with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Numbers is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Numbers;
   
   seed : Generator;

   task type Worker_Task (ID : Integer);
   
   task body Worker_Task is
      local_seed : Generator;
      random_delay : Integer;
   begin
      Reset(local_seed);
      for i in 1..5 loop
         random_delay := Integer(Random(seed)) mod 1000;  -- Random delay up to 1000ms
         Put_Line("Task" & Integer'Image(ID) & " - Message" & Integer'Image(i) & 
                  " (delay: " & Integer'Image(random_delay) & "ms)");
         delay Duration(random_delay) / 1000.0;  -- Convert to seconds for delay
      end loop;
   end Worker_Task;

   -- Create multiple tasks
   Task1 : Worker_Task(1);
   Task2 : Worker_Task(2);
   Task3 : Worker_Task(3);
   Task4 : Worker_Task(4);

begin
   Put_Line("Main program waiting for tasks to complete...");
   
   -- Wait for all tasks to finish
   null; -- Tasks will run concurrently until completion
   
   Put_Line("All tasks completed.");
end Parallel_Tasks;