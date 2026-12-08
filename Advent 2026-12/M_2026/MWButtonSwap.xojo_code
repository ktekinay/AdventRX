#tag Class
Protected Class MWButtonSwap
Inherits M_2026.MWButton
	#tag Event
		Function ApplyIt(value As Integer) As Integer
		  var newValue as integer
		  
		  var length as integer = 0
		  var tester as integer = 10
		  
		  while value >= tester
		    length = length + 1
		    tester = tester * 10
		  wend
		  
		  for i as integer = 0 to length
		    var digit as integer = value mod 10
		    value = value \ 10
		    
		    if digit = FromNumber then
		      digit = ToNumber
		    end if
		    
		    newValue = newValue + ( digit * ( 10 ^ i ) )
		  next
		  
		  return newValue
		  
		End Function
	#tag EndEvent


	#tag Property, Flags = &h0
		FromNumber As Integer
	#tag EndProperty

	#tag Property, Flags = &h0
		ToNumber As Integer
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
			Name="FromNumber"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
		#tag ViewProperty
			Name="ToNumber"
			Visible=false
			Group="Behavior"
			InitialValue=""
			Type="Integer"
			EditorType=""
		#tag EndViewProperty
	#tag EndViewBehavior
End Class
#tag EndClass
