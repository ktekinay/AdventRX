#tag Class
Protected Class Advent_2026_12_06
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
		  return "Obscured Airfield"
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
		  var lightDict as Dictionary = Parse( input )
		  var grid as ObjectGrid = ToGrid( lightDict )
		  
		  var middle as AirfieldLight = AirfieldLight( grid( Grid.LastRowIndex \ 2, grid.LastColIndex \ 2 ) )
		  var middleId as integer = middle.ID.ToInteger
		  
		  var testAnswer as variant = 6
		  var answer as variant = 680
		  
		  return middleId : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateResultB(input As String) As Variant
		  var lightDict as Dictionary = Parse( input )
		  var grid as ObjectGrid = ToGrid( lightDict )
		  
		  // TEST:
		  // The light with ID 1 goes at coordinates 11,20.
		  // The light with ID 2 goes at coordinates 10,22. 1 left, 2 down
		  // The light with ID 3 goes at coordinates 12,20. 2 right, 2 up
		  //
		  // ACTUAL:
		  // The light with ID 1 goes at coordinates 47,30.
		  // The light with ID 2 goes at coordinates 29,59. 18 left, 29 down
		  // The light with ID 3 goes at coordinates 56,35. 27 right, 34 up
		  //
		  // ID 1 is right and above ID 2, left and above ID 3
		  // ID 2 is right and below ID 1, left and below ID 3
		  // ID 3 is right and below ID 1, right and above ID 2
		  //
		  // ID 1 is topmost
		  // ID 3 is rightmost
		  
		  var id1Target as pair
		  
		  if IsTest then
		    id1Target = 20 : 11
		  else
		    id1Target = 30 : 47
		  end if
		  
		  var id1 as AirfieldLight = lightDict.Value( "1" )
		  var id2 as AirfieldLight = lightDict.Value( "2" )
		  var id3 as AirfieldLight = lightDict.Value( "3" )
		  var id2026 as AirfieldLight = if( IsTest, lightDict.Value( "7" ), lightDict.Value( "2026" ) )
		  
		  id1 = id1.Clone
		  id2 = id2.Clone
		  id3 = id3.Clone
		  id2026 = id2026.Clone
		  
		  var lights() as AirfieldLight = Array( id1, id2, id3, id2026 )
		  
		  while id1.Row > id2.Row or id1.Row > id3.Row 
		    Rotate lights, grid.LastRowIndex
		  wend
		  
		  while id3.Column < id1.Column or id3.Column < id2.Column
		    Flip lights, grid.LastRowIndex
		  wend
		  
		  Increment lights, id1Target.Left.IntegerValue - id1.Row, id1Target.Right.IntegerValue - id1.Column
		  
		  var coords as string = id2026.Column.ToString + "," + id2026.Row.ToString
		  
		  var testAnswer as variant = "12,22"
		  var answer as variant = "31,49"
		  
		  return coords : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Sub Flip(lights() As AirfieldLight, lastIndex As Integer)
		  for each light as AirfieldLight in lights
		    light.Column = lastIndex - light.Column
		  next
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Sub Increment(lights() As AirfieldLight, rowDiff As integer, colDiff As Integer)
		  for each light as AirfieldLight in lights
		    light.Row = light.Row + rowDiff
		    light.Column = light.Column + colDiff
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function Parse(input As String) As Dictionary
		  var lights as new Dictionary
		  
		  var rows() as string = input.Split( EndOfLine )
		  
		  for each row as string in rows
		    var majorParts() as string = row.Split( "-" )
		    
		    var mainId as string = majorParts( 0 )
		    
		    var mainLight as AirfieldLight = lights.Lookup( mainId, nil )
		    
		    if mainLight is nil then
		      mainLight = new AirfieldLight
		      mainLight.ID = mainId
		      lights.Value( mainId ) = mainLight
		    end if
		    
		    var linkIds() as string = majorParts( 1 ).Split( "," )
		    
		    for each linkId as string in linkIds
		      var linkedLight as AirfieldLight = lights.Lookup( linkId, nil )
		      
		      if linkedLight is nil then
		        linkedLight = new AirfieldLight
		        linkedLight.ID = linkId
		        lights.Value( linkId ) = linkedLight
		      end if
		      
		      linkedLight.Links.Add mainLight
		      mainLight.Links.Add linkedLight
		    next
		  next
		  
		  return lights
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Sub Rotate(lights() As AirfieldLight, lastIndex As Integer)
		  for each light as AirfieldLight in lights
		    var row as integer = light.Row
		    var col as integer = light.Column
		    
		    var newCol as integer = lastIndex - row
		    var newRow as integer = col
		    
		    light.Row = newRow
		    light.Column = newCol
		  next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function ToGrid(lightDict As Dictionary) As ObjectGrid
		  var lights() as AirfieldLight
		  
		  for each light as variant in lightDict.Values
		    lights.Add light
		  next
		  
		  var corners() as AirfieldLight
		  var edges() as AirfieldLight
		  
		  for each light as AirfieldLight in lights
		    select case light.Links.Count
		    case 2
		      corners.Add light
		    case 3
		      edges.Add light
		    end
		  next
		  
		  var lastRowIndex as integer = ( edges.Count \ 4 ) + 1
		  var lastColIndex as integer = lastRowIndex
		  
		  var grid as new ObjectGrid
		  grid.ResizeTo lastRowIndex, lastColIndex
		  
		  var corner as AirfieldLight = corners.Pop
		  grid( 0,  0 ) = corner
		  
		  var right as AirfieldLight = corner.Links.Pop
		  var down as AirfieldLight = corner.Links.Pop
		  
		  grid( 0, 1 ) = right
		  grid( 1, 0 ) = down
		  
		  right.Links.Remove corner
		  down.Links.Remove corner
		  
		  var row as integer = 0
		  var col as integer = 1
		  
		  while row < lastRowIndex
		    if col > lastColIndex then
		      col = 0
		      row = row + 1
		      continue
		    end if
		    
		    var light as AirfieldLight = AirfieldLight( grid( row, col ) )
		    var links as Set = light.Links
		    
		    if light.Column = 0 then
		      if links.Count = 1 then
		        down = links.Pop
		        grid( row + 1, col ) = down
		        
		        down.Links.Remove light
		      end if
		      
		      col = col + 1
		      continue
		    end if
		    
		    var leftDown as AirfieldLight = AirfieldLight( grid( row + 1, col - 1 ) )
		    var intersect as Set = leftDown.Links.Intersection( links )
		    
		    down = intersect.Pop
		    grid( row + 1, col ) = down
		    
		    down.Links.Remove light
		    down.Links.Remove leftDown
		    leftDown.Links.Remove down
		    links.Remove down
		    
		    if light.Column < lastColIndex and right.Links.Count = 1 then
		      right = links.Pop
		      grid( row, col + 1 ) = right
		      
		      right.Links.Remove light
		    end if
		    
		    col = col + 1
		  wend
		  
		  return grid
		  
		End Function
	#tag EndMethod


	#tag Constant, Name = kPuzzleInput, Type = String, Dynamic = False, Default = \"", Scope = Private, Description = 5768656E2070617374696E67207468652064617461206973206E65636573736172792E
	#tag EndConstant

	#tag Constant, Name = kTestInput, Type = String, Dynamic = False, Default = \"7-8\n6-9\x2C8\n1-4\x2C6\n5-7\x2C6\x2C2\n9-2\x2C4\n3-1\n8-3", Scope = Private
	#tag EndConstant

	#tag Constant, Name = kTestInputB, Type = String, Dynamic = False, Default = \"", Scope = Private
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
