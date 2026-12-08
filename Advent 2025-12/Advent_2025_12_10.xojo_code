#tag Class
Protected Class Advent_2025_12_10
Inherits AdventBase
	#tag Event
		Function ReturnDescription() As String
		  return "Unknown"
		End Function
	#tag EndEvent

	#tag Event
		Function ReturnIsComplete() As Boolean
		  return false
		  
		End Function
	#tag EndEvent

	#tag Event
		Function ReturnName() As String
		  return "Factory"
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
		Private Shared Function ButtonSorter(btn1 As Button, btn2 As Button) As Integer
		  var val as integer = btn2.IndexCount - btn1.IndexCount
		  
		  if val = 0 then
		    return btn2.AbsoluteMaximum - btn1.AbsoluteMaximum
		  else
		    return val
		  end if
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateResultA(input As String) As Variant
		  return 7
		  
		  var rows() as string = ToStringArray( input )
		  
		  var count as integer
		  
		  for each row as string in rows
		    var parts() as string = row.Split( " " )
		    
		    var rawPattern as string = parts( 0 )
		    parts.RemoveAt 0
		    call parts.Pop
		    
		    rawPattern = rawPattern.Replace( "]", "" ).Replace( "[", "" )
		    rawPattern = rawPattern.ReplaceAll( ".", "0" ).ReplaceAll( "#", "F" )
		    rawPattern = "&h" + rawPattern.Reverse
		    
		    var goal as UInt64 = rawPattern.Val
		    
		    var buttons() as UInt64
		    
		    for each rawButton as string in parts
		      rawButton = rawButton.Replace( "(", "" ).Replace( ")", "" )
		      var buttonParts() as string = rawButton.Split( "," )
		      
		      var mask as UInt64
		      
		      for each bp as string in buttonParts
		        var maskPart as UInt64 = BitWise.ShiftLeft( 15, bp.ToInteger * 4 )
		        mask = mask + maskPart
		      next
		      
		      buttons.Add mask
		    next
		    
		    count = count + CountPresses(goal, buttons, new Dictionary)
		  next
		  
		  var testAnswer as variant = 7
		  var answer as variant = 505
		  
		  return count : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateResultB(input As String) As Variant
		  var fewest as integer
		  
		  var rows() as string = ToStringArray( input )
		  
		  for rowIndex as integer = 0 to rows.LastIndex
		    var row as string = rows( rowIndex )
		    
		    var joltages as MemoryBlock
		    var buttons() as Button
		    
		    ParseRow( row, buttons, joltages )
		    
		    'var nextFewest as integer = PressEm( buttons, 0, joltages, 0, new Dictionary )
		    var nextFewest as integer = PressEm( buttons, joltages, 0, new Dictionary )
		    Print rowIndex.ToString + ": " + nextFewest.ToString
		    
		    fewest = fewest + nextFewest
		  next
		  
		  
		  var testAnswer as variant = 33
		  var answer as variant = 0
		  
		  return fewest : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function CountPresses(value As UInt64, buttons() As UInt64, visited As Dictionary, count As Integer = 0, bestCount As Integer = 0) As Integer
		  var newCount as integer = count + 1
		  
		  if bestCount <> 0 and newCount >= bestCount then
		    return 0
		  end if
		  
		  if visited.Lookup( value, newCount ).IntegerValue <= count then
		    return 0
		  end if
		  
		  visited.Value( value ) = count 
		  
		  if buttons.IndexOf( value ) <> -1 then
		    return newCount
		  end if
		  
		  for each button as UInt64 in buttons
		    var nextValue as UInt64 = value xor button
		    
		    var nextCount as integer = CountPresses( nextValue, buttons, visited, newCount, bestCount )
		    
		    if nextCount = newCount + 1 then
		      return nextCount
		    end if
		    
		    if nextCount <> 0 and ( bestCount = 0 or nextCount < bestCount ) then
		      bestCount = nextCount
		    end if
		  next
		  
		  return bestCount
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function IsZero(joltages As MemoryBlock) As Boolean
		  var p as ptr = joltages
		  
		  var lastIndex as integer = joltages.Size - 1
		  
		  for i as integer = 0 to lastIndex step 2
		    if p.Int16( i ) <> 0 then
		      return false
		    end if
		  next
		  
		  return true
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Sub ParseRow(row As String, buttons() As Button, ByRef joltages As MemoryBlock)
		  var parts() as string = row.Split( " " )
		  parts.RemoveAt 0
		  
		  var rawJoltages as string = parts.Pop.Replace( "{", "" ).Replace( "}", "" )
		  var joltageParts() as string = rawJoltages.Split( "," )
		  
		  joltages = new MemoryBlock( joltageParts.Count * 2 )
		  
		  for i as integer = 0 to joltageParts.LastIndex
		    var j as string = joltageParts( i )
		    
		    joltages.Int16Value( i * 2 ) = j.ToInteger
		  next
		  
		  for each rawButton as string in parts
		    var btn as new Button( rawButton, joltages )
		    buttons.Add btn
		  next
		  
		  for i as integer = buttons.LastIndex downto 0
		    if buttons( i ).AbsoluteMaximum = 0 then
		      buttons.RemoveAt i
		    end if
		  next
		  
		  buttons.Sort AddressOf ButtonSorter
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function PressEm(buttons() As Button, joltages As MemoryBlock, currentPresses As Integer = 0, visited As Dictionary, fewest As Integer = 0) As Integer
		  'if fewest <> 0 and fewest <= ( currentPresses + 1 ) then
		  'return 0
		  'end if
		  
		  if IsZero( joltages ) then
		    if fewest = 0 or currentPresses < fewest then
		      return currentPresses
		    else
		      return 0
		    end if
		  end if
		  
		  var key as string = EncodeHex( joltages.StringValue( 0, joltages.Size ) )
		  
		  if visited.Lookup( key, 100000000 ) < ( currentPresses + 1 ) then
		    return 0
		  end if
		  
		  visited.Value( key ) = currentPresses
		  
		  for each btn as Button in buttons
		    if visited.HasKey( btn ) then
		      continue
		    end if
		    
		    var max as integer = btn.Maximum( joltages )
		    
		    'if max = 0 then
		    'continue
		    'end if
		    
		    visited.Value( btn ) = nil
		    
		    for count as integer = max downto 0
		      if fewest <> 0 and fewest <= ( currentPresses + count ) then
		        continue
		      end if
		      
		      btn.Press( count, joltages )
		      
		      var newFewest as integer = PressEm( buttons, joltages, currentPresses + count, visited, fewest )
		      
		      btn.Press( -count, joltages )
		      
		      if newFewest <> 0 and ( fewest = 0 or newFewest < fewest ) then
		        return newFewest
		      end if
		    next
		    
		    visited.Remove( btn )
		  next
		  
		  return fewest
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function PressEmOrig(buttons() As Button, buttonIndex As Integer, joltages As MemoryBlock, currentPresses As Integer = 0, visited As Dictionary, fewest As Integer = 0) As Integer
		  if buttonIndex > buttons.LastIndex then
		    return 0
		  end if
		  
		  if fewest <> 0 and fewest <= ( currentPresses + 1 ) then
		    return 0
		  end if
		  
		  var key as string = joltages.StringValue( 0, joltages.Size )
		  
		  if visited.Lookup( key, 100000000 ) < ( currentPresses + 1 ) then
		    return 0
		  end if
		  
		  visited.Value( key ) = currentPresses
		  
		  if buttonIndex = buttons.LastIndex then
		    var btn as Button = buttons( buttons.LastIndex )
		    
		    var upper as integer = btn.Maximum( joltages )
		    
		    if upper = 0 then
		      return 0
		    end if
		    
		    var newFewest as integer = currentPresses + upper
		    
		    btn.Press upper, joltages
		    
		    var isZero as boolean = IsZero( joltages )
		    key = joltages.StringValue( 0, joltages.Size )
		    
		    btn.Press -upper, joltages
		    
		    if isZero then
		      if fewest = 0 or newFewest < fewest then
		        return newFewest
		      end if
		      
		    else
		      if visited.Lookup( key, 1000000000 ) > newFewest then
		        visited.Value( key ) = newFewest
		      end if
		      
		    end if
		    
		    return 0
		  end if
		  
		  
		  for nextButtonIndex as integer = buttonIndex to buttons.LastIndex
		    var btn as Button = buttons( nextButtonIndex )
		    
		    var upper as integer = btn.Maximum( joltages )
		    'Print "Button " + nextButtonIndex.ToString + " upper = " + upper.ToString
		    
		    var zeroCount as integer
		    var stepper as integer = 1
		    
		    for count as integer = upper downto 0 step stepper
		      btn.Press count, joltages
		      
		      var newFewest as integer = count + currentPresses
		      
		      if count <> 0 and count = upper and IsZero( joltages ) then
		        if fewest = 0 or newFewest < fewest then
		          fewest = newFewest
		        end if
		        
		        btn.Press -count, joltages
		        
		        exit for nextButtonIndex
		      end if
		      
		      newFewest = PressEmOrig( buttons, nextButtonIndex + 1, joltages, count + currentPresses, visited, fewest )
		      
		      btn.Press -count, joltages
		      
		      if newFewest = 0 then
		        zeroCount = zeroCount + 1
		        stepper = stepper + 1
		        
		        if zeroCount > 5 then
		          continue for nextButtonIndex
		        end if
		        
		      else
		        zeroCount = 0
		        stepper = 1
		        
		      end if
		      
		      if newFewest <> 0 and ( fewest = 0 or newFewest < fewest ) then
		        fewest = newFewest
		        exit for nextButtonIndex
		      end if
		    next
		  next
		  
		  return fewest
		  
		  
		End Function
	#tag EndMethod


	#tag Constant, Name = kPuzzleInput, Type = String, Dynamic = False, Default = \"", Scope = Private, Description = 5768656E2070617374696E67207468652064617461206973206E65636573736172792E
	#tag EndConstant

	#tag Constant, Name = kTestInput, Type = String, Dynamic = False, Default = \"[.##.] (3) (1\x2C3) (2) (2\x2C3) (0\x2C2) (0\x2C1) {3\x2C5\x2C4\x2C7}\n[...#.] (0\x2C2\x2C3\x2C4) (2\x2C3) (0\x2C4) (0\x2C1\x2C2) (1\x2C2\x2C3\x2C4) {7\x2C5\x2C12\x2C7\x2C2}\n[.###.#] (0\x2C1\x2C2\x2C3\x2C4) (0\x2C3\x2C4) (0\x2C1\x2C2\x2C4\x2C5) (1\x2C2) {10\x2C11\x2C11\x2C5\x2C10\x2C5}", Scope = Private
	#tag EndConstant

	#tag Constant, Name = kTestInputB, Type = String, Dynamic = False, Default = \"", Scope = Private
	#tag EndConstant


	#tag Using, Name = M_2025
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
