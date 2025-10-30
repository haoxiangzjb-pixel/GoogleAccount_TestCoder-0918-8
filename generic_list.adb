-- Package body for generic list in Ada
with Ada.Unchecked_Deallocation;
package body Generic_List is
    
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
    
end Generic_List;