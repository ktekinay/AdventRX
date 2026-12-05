#tag Class
Protected Class Button
	#tag Method, Flags = &h0
		Sub Constructor(rowData As String, joltages As MemoryBlock)
		  rowData = rowData.Replace( "(", "" ).Replace( ")", "" )
		  
		  var parts() as string = rowData.Split( "," )
		  
		  for each s as string in parts
		    JoltageIndexes.Add s.ToInteger * 2
		  next
		  
		  AbsoluteMaximum = Maximum( joltages )
		  
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function Maximum(joltages As MemoryBlock) As Integer
		  var lowest as integer = 2^60
		  
		  var p as ptr = joltages
		  
		  for each joltageIndex as integer in JoltageIndexes
		    var val as integer = p.Int16( joltageIndex )
		    
		    if val < lowest then
		      lowest = val
		    end if
		  next
		  
		  return lowest
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Press(times As Integer, joltages As MemoryBlock)
		  if times = 0 then
		    return
		  end if
		  
		  var p as ptr = joltages
		  
		  for each joltageIndex as integer in JoltageIndexes
		    p.Int16( joltageIndex ) = p.Int16( joltageIndex ) - times
		  next
		  
		End Sub
	#tag EndMethod


	#tag Property, Flags = &h0
		AbsoluteMaximum As Integer
	#tag EndProperty

	#tag ComputedProperty, Flags = &h0
		#tag Getter
			Get
			  return JoltageIndexes.Count
			  
			End Get
		#tag EndGetter
		IndexCount As Integer
	#tag EndComputedProperty

	#tag Property, Flags = &h21
		Private JoltageIndexes() As Integer
	#tag EndProperty


	#tag ViewBehavior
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
		#tag ViewProperty
			Name="JoltageIndexes()"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
