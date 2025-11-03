# Template for generating repetitive code in Nim
# This template demonstrates how to create macros for code generation

import macros

# Example template: Generate multiple similar procedures
macro generateProcs(procNamePrefix: string, count: static[int]): untyped =
  result = newStmtList()
  for i in 1..count:
    let procName = ident(procNamePrefix & $i)
    let procBody = newProc(
      name = procName,
      parameters = [newIdentDefs(ident("x"), newEmptyNode())],
      body = newStmtList(
        newCall("echo", newLit("This is " & procNamePrefix & " " & $i)),
        newCall("return", newLit(i))
      )
    )
    result.add(procBody)

# Example template: Generate repetitive data structures
macro generateStructs(structNamePrefix: string, count: static[int]): untyped =
  result = newStmtList()
  for i in 1..count:
    let structName = ident(structNamePrefix & $i)
    let field1 = newIdentDefs(ident("field1"), getTypeInst(int))
    let field2 = newIdentDefs(ident("field2"), getTypeInst(string))
    
    let structDef = nnkTypeSection.newTree(
      nnkTypeDef.newTree(
        structName,
        newEmptyNode(),
        nnkObjectTy.newTree(
          newEmptyNode(),
          newEmptyNode(),
          nnkRecList.newTree(field1, field2)
        )
      )
    )
    result.add(structDef)

# Example template: Generate repetitive variable declarations
macro generateVars(varPrefix: string, count: static[int], varType: typed): untyped =
  result = newStmtList()
  for i in 1..count:
    let varName = ident(varPrefix & $i)
    let varDef = newVarStmt(varName, newLit("default_value"))
    result.add(varDef)

# Example usage of the templates:
# generateProcs("myProc", 5)
# generateStructs("MyStruct", 3)
# generateVars("myVar", 4, string)

# Template for generating repetitive loops with different operations
template repeatOperation(times: int, operation: untyped): untyped =
  for i in 1..times:
    echo "Iteration ", i
    operation

# Example of using the repeat template
# repeatOperation(3):
#   echo "Performing operation inside loop"
#   # Some operation here