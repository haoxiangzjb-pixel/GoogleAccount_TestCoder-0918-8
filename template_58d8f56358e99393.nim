# Nim Template for Generating Repetitive Code
# Random filename: template_58d8f56358e99393.nim

import macros

# Template to generate repetitive getter and setter methods
template generateGettersAndSetters(T: typed, fieldList: varargs[typed]): untyped =
  # This template generates getter and setter methods for a list of fields
  when fieldList.len > 0:
    # Process each field in the list
    for field in fieldList:
      # Generate getter
      proc `get & $field`()(): typeof(field) =
        return field
      
      # Generate setter
      proc `set & $field`()()(value: typeof(field)) =
        field = value

# Template for generating repetitive enum operations
template generateEnumOps(EnumType: typed): untyped =
  proc toString(e: EnumType): string =
    case e:
      of low(EnumType)..high(EnumType):
        result = $e

  proc fromString(s: string): EnumType =
    for e in low(EnumType)..high(EnumType):
      if $e == s:
        return e
    raise newException(ValueError, "Invalid enum value: " & s)

# Template for generating repetitive comparison operations
template generateComparisons(T: typed, fields: openArray[string]): untyped =
  proc `==`(a, b: T): bool =
    result = true
    for field in fields:
      if a.`field` != b.`field`:
        result = false
        break

  proc `!=`(a, b: T): bool =
    result = not (a == b)

# Macro to generate multiple similar procedures
macro generateProcedures(procNameBase: string, types: static[seq[string]]): untyped =
  result = newStmtList()
  
  for i, typeName in types:
    let procName = ident(procNameBase & typeName)
    let typeIdent = ident(typeName)
    
    let procDef = newProc(
      name = procName,
      parameters = [
        newIdentDefs(ident("value"), typeIdent)
      ],
      body = newStmtList(
        newCall("echo", newLit("Processing " & typeName & " with " & procNameBase)),
        newCall("return", newSym("value"))
      )
    )
    result.add(procDef)

# Example usage of the templates would be:
# 
# type MyEnum = enum
#   valueA, valueB, valueC
# 
# generateEnumOps(MyEnum)
# 
# generateProcedures("process", @["int", "string", "float"])