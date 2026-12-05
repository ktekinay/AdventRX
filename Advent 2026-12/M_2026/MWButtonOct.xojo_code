#tag Class
Protected Class MWButtonOct
Inherits M_2026.MWButton
	#tag Event
		Function ApplyIt(value As Integer) As Integer
		  return value.ToOctal.ToInteger
		End Function
	#tag EndEvent


End Class
#tag EndClass
