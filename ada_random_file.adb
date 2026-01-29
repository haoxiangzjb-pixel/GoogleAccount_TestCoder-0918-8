with Ada.Text_IO;
with Ada.Strings.Unbounded;
with Ada.Calendar;
with Ada.Numerics.Discrete_Random;

procedure Ada_Random_File is
   package UNB renames Ada.Strings.Unbounded;
   use Ada.Text_IO;
   use Ada.Calendar;
   use Ada.Strings.Unbounded;
   
   -- Generador de números aleatorios
   package Random_Integers is new Ada.Numerics.Discrete_Random (Integer);
   Gen : Random_Integers.Generator;
   
   -- Función para generar nombre aleatorio
   function Generate_Random_Name return String is
      Chars : constant String := "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
      Name_Length : constant := 10;
      Result : String (1 .. Name_Length);
   begin
      for I in Result'Range loop
         Result (I) := Chars (Random_Integers.Random (Gen) mod Chars'Length + 1);
      end loop;
      return Result & ".txt";
   end Generate_Random_Name;
   
   -- Procedimiento principal
   procedure Print_And_Save is
      Random_Name : constant String := Generate_Random_Name;
   begin
      -- Imprimir mensaje
      Put_Line ("Mensaje impreso en consola");
      Put_Line ("El mensaje también se ha guardado en: " & Random_Name);
      
      -- Guardar en archivo con nombre aleatorio
      declare
         File : File_Type;
      begin
         Create (File, Out_File, Random_Name);
         Put_Line (File, "Este es un mensaje guardado en un archivo con nombre aleatorio.");
         Put_Line (File, "Nombre del archivo: " & Random_Name);
         Put_Line (File, "Fecha y hora: " & Ada.Calendar.Image (Clock));
         Close (File);
      end;
   end Print_And_Save;

begin
   -- Inicializar generador aleatorio
   Random_Integers.Reset (Gen);
   
   -- Ejecutar el procedimiento
   Print_And_Save;
end Ada_Random_File;
