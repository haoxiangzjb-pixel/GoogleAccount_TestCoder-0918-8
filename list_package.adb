-- Generic package for lists in Ada
generic
    type Item_Type is private;
package List_Package is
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
end List_Package;

-- Package body
package body List_Package is
    
    function Create return List is
        Result : List;
    begin
        return Result;
    end Create;
    
    procedure Append(L : in out List; Item : in Item_Type) is
        New_Node : Node_Ptr := new Node'(Data => Item, Next => null);
    begin
        if L.Head = null then
            L.Head := New_Node;
        else
            declare
                Current : Node_Ptr := L.Head;
            begin
                while Current.Next /= null loop
                    Current := Current.Next;
                end loop;
                Current.Next := New_Node;
            end;
        end if;
        L.Size := L.Size + 1;
    end Append;
    
    function Length(L : in List) return Natural is
    begin
        return L.Size;
    end Length;
    
    function Is_Empty(L : in List) return Boolean is
    begin
        return L.Size = 0;
    end Is_Empty;
    
    procedure Clear(L : in out List) is
        Current : Node_Ptr := L.Head;
        Temp    : Node_Ptr;
    begin
        while Current /= null loop
            Temp := Current;
            Current := Current.Next;
            Free(Temp);
        end loop;
        L.Head := null;
        L.Size := 0;
    end Clear;
    
    function Get_Item(L : in List; Index : in Positive) return Item_Type is
        Current : Node_Ptr := L.Head;
        Counter : Positive := 1;
    begin
        if Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        return Current.Data;
    end Get_Item;
    
    procedure Set_Item(L : in out List; Index : in Positive; Item : in Item_Type) is
        Current : Node_Ptr := L.Head;
        Counter : Positive := 1;
    begin
        if Index > L.Size then
            raise Constraint_Error with "Index out of bounds";
        end if;
        
        while Counter < Index loop
            Current := Current.Next;
            Counter := Counter + 1;
        end loop;
        
        Current.Data := Item;
    end Set_Item;
    
    procedure Free is new Ada.Unchecked_Deallocation(Node, Node_Ptr);
    
end List_Package;