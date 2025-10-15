-- Ada program demonstrating task parallelism by printing messages in parallel
with Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Tasks_Demo is
   task type Printer_Task (ID : Integer);
   type Task_Access is access Printer_Task;

   -- Array to hold task references
   Tasks : array(1..5) of Task_Access;

   task body Printer_Task is
   begin
      for I in 1..3 loop
         Ada.Text_IO.Put_Line("Task " & ID'Img & " printing message " & I'Img);
         delay 0.5; -- Wait for 0.5 seconds between messages
      end loop;
   end Printer_Task;

begin
   -- Create and start tasks
   for I in Tasks'Range loop
      Tasks(I) := new Printer_Task (ID => I);
   end loop;

   -- Wait for all tasks to complete
   delay 2.0; -- Allow time for all tasks to finish

   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Tasks_Demo;