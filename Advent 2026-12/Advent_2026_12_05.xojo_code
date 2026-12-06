#tag Class
Protected Class Advent_2026_12_05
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
		  return "Rhythmic Factory"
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
		  var buttons() as MWButton = Parse( input )
		  
		  var results as new Set
		  ProcessA( 0, buttons, 3, results, new Dictionary )
		  
		  var sum as integer = SumSet( results )
		  
		  var testAnswer as variant = 4268
		  var answer as variant = 14771
		  
		  return sum : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateResultB(input As String) As Variant
		  var buttons() as MWButton = Parse( input )
		  
		  var results as new Set
		  var previousResults as new Set
		  
		  results.Add 0
		  previousResults.Add 0
		  
		  var lastCount as integer
		  
		  do
		    lastCount = results.Count
		    
		    ProcessB( previousResults, buttons, results )
		  loop until results.Count = lastCount
		  
		  var sum as integer = SumSet( results )
		  
		  
		  var testAnswer as variant = 35332647
		  var answer as variant = 43203833
		  
		  return sum : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function Parse(input As String) As MWButton()
		  var identifiers() as string = input.Split( " " )
		  
		  var buttons() as MWButton
		  
		  for each identifier as string in identifiers
		    identifier = identifier.Replace( "[", "" ).Replace( "]", "" )
		    
		    select case identifier
		    case "bksp"
		      buttons.Add new MWButtonBackspace
		      continue
		      
		    case "oct"
		      buttons.Add new MWButtonOct
		      continue
		    end select
		    
		    if identifier.Bytes = 1 then
		      var b as new MWButtonNumber
		      b.MyNumber = identifier.ToInteger
		      
		      buttons.Add b
		      continue
		    end if
		    
		    if identifier.BeginsWith( "*" ) then
		      var b as new MWButtonMultiply
		      b.MyNumber = identifier.Middle( 1 ).ToInteger
		      
		      buttons.Add b
		      continue
		    end if
		    
		    if identifier.BeginsWith( "/" ) then
		      var b as new MWButtonDivide
		      b.MyNumber = identifier.Middle( 1 ).ToInteger
		      
		      buttons.Add b
		      continue
		    end if
		    
		    if identifier.Contains( "->" ) then
		      identifier = identifier.Replace( "->", " " )
		      var parts() as string = identifier.Split( " " )
		      
		      var b as new MWButtonSwap
		      b.FromNumber = parts( 0 ).ToInteger
		      b.ToNumber = parts( 1 ).ToInteger
		      
		      buttons.Add b
		      continue
		    end if
		    
		    raise new RuntimeException( "Could not identify " + identifier )
		  next
		  
		  return buttons
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Sub ProcessA(value as Integer, buttons() as MWButton, presses as Integer, results as Set, cache as Dictionary)
		  results.Add value
		  
		  if presses = 0 then
		    return
		  end if
		  
		  var myCache as Set = cache.Lookup( presses, nil )
		  
		  if myCache is nil then
		    myCache = new Set
		    cache.Value( presses ) = myCache
		  elseif myCache.HasMember( value ) then
		    return
		  end if
		  
		  for each button as MWButton in buttons
		    var newValue as integer = button.Apply( value )
		    ProcessA( newValue, buttons, presses - 1, results, cache )
		  next
		  
		  myCache.Add value
		  
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Sub ProcessB(ByRef previousResults As Set, buttons() As MWButton, results As Set)
		  var newResults as new Set
		  
		  var values() as variant = previousResults.ToArray
		  
		  for each value as integer in previousResults
		    for each button as MWButton in buttons
		      var newValue as integer = button.Apply( value )
		      
		      if newValue >= 10000 then
		        newValue = value
		      end if
		      
		      newResults.Add newValue
		      results.Add newValue
		    next
		  next
		  
		  previousResults = newResults
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function SumSet(results As Set) As Integer
		  var values() as variant = results.ToArray
		  
		  var sum as integer
		  
		  for each v as variant in values
		    sum = sum + v.IntegerValue
		  next
		  
		  return sum
		  
		End Function
	#tag EndMethod


	#tag Constant, Name = kPuzzleInput, Type = String, Dynamic = False, Default = \"", Scope = Private, Description = 5768656E2070617374696E67207468652064617461206973206E65636573736172792E
	#tag EndConstant

	#tag Constant, Name = kTestInput, Type = String, Dynamic = False, Default = \"[9] [*9] [/2] [1->9] [oct] [bksp]", Scope = Private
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
