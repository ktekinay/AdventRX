#tag Class
Protected Class MWButton
	#tag Method, Flags = &h0
		Function Apply(value As Integer) As Integer
		  return RaiseEvent ApplyIt( value )
		  
		End Function
	#tag EndMethod


	#tag Hook, Flags = &h0
		Event ApplyIt(value As Integer) As Integer
	#tag EndHook


End Class
#tag EndClass
