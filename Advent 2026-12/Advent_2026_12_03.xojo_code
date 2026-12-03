#tag Class
Protected Class Advent_2026_12_03
Inherits AdventBase
	#tag Event
		Function ReturnDescription() As String
		  return "Unknown"
		End Function
	#tag EndEvent

	#tag Event
		Function ReturnIsComplete() As Boolean
		  return true
		  
		End Function
	#tag EndEvent

	#tag Event
		Function ReturnName() As String
		  return "Foggy Forest"
		End Function
	#tag EndEvent

	#tag Event
		Function RunA() As Variant
		  return CalculateResultA( Normalize( GetPuzzleInput ) )
		  
		End Function
	#tag EndEvent

	#tag Event
		Function RunB() As Variant
		  return CalculateResultB( Normalize( GetPuzzleInput ) )
		End Function
	#tag EndEvent

	#tag Event
		Function RunTestA() As Variant
		  if kTestInput <> "" then
		    return CalculateResultA( Normalize( kTestInput ) )
		  end if
		End Function
	#tag EndEvent

	#tag Event
		Function RunTestB() As Variant
		  var input as string = kTestInputB
		  if input = "" then
		    input = kTestInput
		  end if
		  
		  if input <> "" then
		    return CalculateResultB( Normalize( input ) )
		  end if
		End Function
	#tag EndEvent


	#tag Method, Flags = &h21
		Private Function CalculateResultA(input As String) As Variant
		  var grid( -1, -1 ) as string = ToStringGrid( input )
		  
		  var count as integer
		  
		  for row as integer  = 0 to grid.LastIndex( 1 )
		    for col as integer = 0 to grid.LastIndex( 2 )
		      count = count + CountSquares( grid, row, col )
		    next
		  next
		  
		  var testAnswer as variant = 30
		  var answer as variant = 322
		  
		  return count : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateResultB(input As String) As Variant
		  var grid( -1, -1 ) as string = ToStringGrid( input )
		  
		  var count as integer
		  
		  for row as integer  = 0 to grid.LastIndex( 1 )
		    for col as integer = 0 to grid.LastIndex( 2 )
		      count = count + CountSquaresWithDiags( grid, row, col )
		    next
		  next
		  
		  var testAnswer as variant = 196
		  var answer as variant = 1281
		  
		  return count : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function CountSquares(grid(, ) As String, row As Integer, col As Integer) As Integer
		  if grid( row, col ) <> "#" then
		    return 0
		  end if
		  
		  var count as integer
		  
		  for testCol as integer = col + 1 to grid.LastIndex( 2 )
		    if grid( row, testCol ) <> "#" then
		      continue
		    end if
		    
		    var diff as integer = testCol - col
		    
		    var testRow as integer = row + diff
		    
		    if testRow > grid.LastIndex( 1 ) then
		      exit
		    end if
		    
		    if grid( testRow, testCol ) <> "#" then
		      continue
		    end if
		    
		    if grid( testRow, col ) <> "#" then
		      continue
		    end if
		    
		    count = count + 1
		  next
		  
		  return count
		  
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function CountSquaresWithDiags(grid(, ) As String, row As Integer, col As Integer) As Integer
		  if grid( row, col ) <> "#" then
		    return 0
		  end if
		  
		  var count as integer = CountSquares( grid, row, col )
		  
		  var lastRowIndex as integer = grid.LastIndex( 1 )
		  var lastColIndex as integer = grid.LastIndex( 2 )
		  
		  var startingRow as integer = row + 1
		  var startingCol as integer = col + 1
		  
		  for testRow as integer = startingRow to lastRowIndex
		    var rowDiff as integer = testRow - row
		    
		    for testCol as integer = startingCol to lastColIndex
		      var colDiff as integer = testCol - col
		      
		      if grid( testRow, testCol ) <> "#" then
		        continue
		      end if
		      
		      var nextRow as integer = testRow + colDiff
		      
		      if nextRow > lastRowIndex then
		        continue for testRow
		      end if
		      
		      var nextCol as integer = testCol - rowDiff
		      
		      if nextCol < 0 then
		        continue for testRow
		      end if
		      
		      if grid( nextRow, nextCol ) <> "#" then
		        continue
		      end if
		      
		      nextRow = row + colDiff
		      
		      if nextRow > lastRowIndex then
		        continue for testRow
		      end if
		      
		      nextCol = col - rowDiff
		      
		      if nextCol < 0 then
		        continue for testRow
		      end if
		      
		      if grid( nextRow, nextCol ) <> "#" then
		        continue
		      end if
		      
		      count = count + 1
		    next
		  next
		  
		  return count
		  
		End Function
	#tag EndMethod


	#tag Constant, Name = kPuzzleInput, Type = String, Dynamic = False, Default = \"", Scope = Private, Description = 5768656E2070617374696E67207468652064617461206973206E65636573736172792E
	#tag EndConstant

	#tag Constant, Name = kTestInput, Type = String, Dynamic = False, Default = \"#####\n#####\n#####\n#####\n#####", Scope = Private
	#tag EndConstant

	#tag Constant, Name = kTestInputB, Type = String, Dynamic = False, Default = \"#######\n#######\n#######\n#######\n#######\n#######\n#######", Scope = Private
	#tag EndConstant


	#tag Using, Name = M_2026
	#tag EndUsing


	#tag ViewBehavior
		#tag ViewProperty
			Name="Type"
			Visible=true
			Group="Behavior"
			InitialValue=""
			Type="Types"
			EditorType="Enum"
			#tag EnumValues
				"0 - Cooperative"
				"1 - Preemptive"
			#tag EndEnumValues
		#tag EndViewProperty
		#tag ViewProperty
			Name="IsComplete"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Boolean"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Description"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="Priority"
			Visible=true
			Group="Behavior"
			InitialValue="5"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="StackSize"
			Visible=true
			Group="Behavior"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="DebugIdentifier"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="String"
			EditorType="MultiLineEditor"
		#tag EndViewProperty
		#tag ViewProperty
			Name="ThreadID"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="ThreadState"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="ThreadStates"
			EditorType="Enum"
			#tag EnumValues
				"0 - Running"
				"1 - Waiting"
				"2 - Paused"
				"3 - Sleeping"
				"4 - NotRunning"
			#tag EndEnumValues
		#tag EndViewProperty
		#tag ViewProperty
			Name="Name"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Index"
			Visible=true
			Group="ID"
			InitialValue="-2147483648"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Super"
			Visible=true
			Group="ID"
			InitialValue=""
			Type="String"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Left"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="Top"
			Visible=true
			Group="Position"
			InitialValue="0"
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
