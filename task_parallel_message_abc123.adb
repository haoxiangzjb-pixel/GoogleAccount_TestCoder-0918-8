with Ada.Text_IO;

procedure task_parallel_message_abc123 is

   task Task1;
   task Task2;
   task Task3;

   task body Task1 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Task1;

   task body Task2 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Task2;

   task body Task3 is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task 3: Message " & Integer'Image(I));
         delay 0.1;
      end loop;
   end Task3;

begin
   Ada.Text_IO.Put_Line("Main procedure started");
   delay 1.0;  -- Wait for all tasks to complete
   Ada.Text_IO.Put_Line("Main procedure finished");
end task_parallel_message_abc123;