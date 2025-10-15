with Ada.Text_IO; use Ada.Text_IO;
with Ada.Calendar;
with Ada.Calendar.Formatting;

procedure Concurrent_Messages is
   subtype Task_Name_Type is String(1..10);
   task type Message_Task (ID : Integer);
   
   task body Message_Task is
      task_name : constant String := "Task" & Integer'Image(ID);
   begin
      for i in 1..3 loop
         Put_Line(task_name & " - Message #" & Integer'Image(i) & 
                  " at " & Ada.Calendar.Formatting.Image(Ada.Calendar.Clock));
         delay 0.5;  -- 0.5 second delay between messages
      end loop;
   end Message_Task;

   -- Create multiple concurrent tasks
   Alpha_Task : Message_Task(1);
   Beta_Task  : Message_Task(2);
   Gamma_Task : Message_Task(3);

begin
   Put_Line("Main procedure started");
   delay 2.0;  -- Wait 2 seconds
   Put_Line("Main procedure ending");
end Concurrent_Messages;