-- Example program to test the generic list package
with Generic_List;
with Ada.Text_IO; use Ada.Text_IO;

procedure Test_Generic_List is
    package Integer_Lists is new Generic_List(Integer);
    use Integer_Lists;
    
    My_List : List := Create;
begin
    Put_Line("Testing generic list package:");
    
    -- Test if list is initially empty
    if Is_Empty(My_List) then
        Put_Line("List is initially empty: True");
    else
        Put_Line("List is initially empty: False");
    end if;
    
    -- Add some items to the list
    Append(My_List, 10);
    Append(My_List, 20);
    Append(My_List, 30);
    
    Put_Line("Length after adding 3 items: " & Natural'Image(Length(My_List)));
    
    -- Get items from the list
    Put_Line("Item at index 1: " & Integer'Image(Get_Item(My_List, 1)));
    Put_Line("Item at index 2: " & Integer'Image(Get_Item(My_List, 2)));
    Put_Line("Item at index 3: " & Integer'Image(Get_Item(My_List, 3)));
    
    -- Modify an item
    Set_Item(My_List, 2, 25);
    Put_Line("After changing index 2 to 25, new value at index 2: " & Integer'Image(Get_Item(My_List, 2)));
    
    Put_Line("Final length: " & Natural'Image(Length(My_List)));
    
    -- Clear the list
    Clear(My_List);
    Put_Line("Length after clearing: " & Natural'Image(Length(My_List)));
    
    if Is_Empty(My_List) then
        Put_Line("List is empty after clearing: True");
    else
        Put_Line("List is empty after clearing: False");
    end if;
    
    Put_Line("Test completed successfully!");
end Test_Generic_List;