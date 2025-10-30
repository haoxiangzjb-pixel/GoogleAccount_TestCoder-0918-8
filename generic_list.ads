-- Generic package for lists in Ada
generic
    type Item_Type is private;
package Generic_List is
    type List is limited private;
    
    -- Constructor for a new list
    function Create return List;
    
    -- Add an item to the list
    procedure Append(L : in out List; Item : in Item_Type);
    
    -- Get the length of the list
    function Length(L : in List) return Natural;
    
    -- Check if the list is empty
    function Is_Empty(L : in List) return Boolean;
    
    -- Clear all items from the list
    procedure Clear(L : in out List);
    
    -- Get item at specific index (1-based)
    function Get_Item(L : in List; Index : in Positive) return Item_Type;
    
    -- Set item at specific index (1-based)
    procedure Set_Item(L : in out List; Index : in Positive; Item : in Item_Type);
    
private
    type Node;
    type Node_Ptr is access Node;
    
    type Node is record
        Data : Item_Type;
        Next : Node_Ptr := null;
    end record;
    
    type List is record
        Head : Node_Ptr := null;
        Size : Natural := 0;
    end record;
end Generic_List;