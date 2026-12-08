#tag Class
Protected Class Advent_2026_12_07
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
		  return "Lava Flows"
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
		  const kTarget as string = "SHOVEL"
		  
		  var locations() as LocationInstruction = Parse( input )
		  
		  var complete as Dictionary = Process( locations, kTarget )
		  
		  var target as LocationInstruction = complete.Value( kTarget )
		  var coords as string = target.Coordinates.X.ToString + "," + target.Coordinates.Y.ToString
		  
		  var testAnswer as variant = "10185,13797"
		  var answer as variant = "19621,15815"
		  
		  return coords : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function CalculateResultB(input As String) As Variant
		  if IsTest then
		    return 0 : 0
		  end if
		  
		  const kTarget as string = "X"
		  
		  var locations() as LocationInstruction = Parse( input )
		  
		  var complete as Dictionary = Process( locations, kTarget )
		  
		  var target as LocationInstruction = complete.Value( kTarget )
		  var coords as string = target.Coordinates.X.ToString + "," + target.Coordinates.Y.ToString
		  
		  var testAnswer as variant = 0
		  var answer as variant = 0
		  
		  return 0 : if( IsTest, testAnswer, answer )
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function CoordsToPoint(coords As String) As Point
		  var parts() as string = coords.Split( "," )
		  var p as new Point( parts( 0 ).ToInteger, parts( 1 ).ToInteger )
		  return p
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function Parse(input As String) As LocationInstruction()
		  var rows() as string = input.Split( EndOfLine )
		  
		  rows.Sort AddressOf Sorter
		  
		  var locations() as LocationInstruction
		  
		  for each row as string in rows
		    var parts() as string = row.Split( " " )
		    
		    var l as new LocationInstruction
		    l.Location = parts( 0 ) 
		    
		    locations.Add l
		    
		    select case parts( 2 )
		    case "at"
		      var coords as Point = CoordsToPoint( parts( 3 ) )
		      l.Coordinates = coords
		      
		    case "between"
		      l.Between = parts( 3 ) : parts( 5 )
		      
		      l = new LocationInstruction
		      l.Location = parts( 3 )
		      l.OtherSide = parts( 0 ) : parts( 5 )
		      locations.Add l
		      
		      l = new LocationInstruction
		      l.Location = parts( 5 )
		      l.OtherSide = parts( 0 ) : parts( 3 )
		      locations.Add l
		      
		    case else // relative
		      var coords as Point = CoordsToPoint( parts( 2 ) )
		      l.Coordinates = coords
		      l.RelativeTo = parts( 4 )
		      
		      var otherL as new LocationInstruction
		      otherL.Location = l.RelativeTo
		      otherL.RelativeTo = l.Location
		      otherL.Coordinates = new Point( -coords.X, -coords.Y )
		      
		      locations.Add otherL
		    end select
		    
		  next
		  
		  return locations
		  
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function Process(locations() As LocationInstruction, target As String) As Dictionary
		  var todo() as LocationInstruction
		  var complete as new Dictionary
		  var allKeys as new Set
		  
		  var targetLocation as LocationInstruction
		  
		  for each l as LocationInstruction in locations
		    if l.Location = target then
		      targetLocation = l
		    end if
		    
		    allKeys.Add l.Location
		    
		    if l.Between isa Pair or l.RelativeTo <> "" or l.OtherSide isa Pair then
		      todo.Add l
		    else
		      complete.Value( l.Location ) = l
		    end if
		  next
		  
		  do
		    for i as integer = todo.LastIndex downto 0
		      var l as LocationInstruction = todo( i )
		      
		      if complete.HasKey( l.Location ) then
		        'if ProcessOther( complete.Value( l.Location ), l, complete ) then
		        'todo.RemoveAt i
		        'end if
		        
		        todo.RemoveAt i
		        continue
		      end if
		      
		      if l.RelativeTo <> "" then
		        var relative as LocationInstruction = complete.Lookup( l.RelativeTo, nil )
		        
		        if relative is nil then
		          continue
		        end if
		        
		        var trueCoords as new Point( relative.Coordinates.X + l.Coordinates.X, relative.Coordinates.Y + l.Coordinates.Y )
		        l.Coordinates = trueCoords
		        
		        complete.Value( l.Location ) = l
		        todo.RemoveAt i
		        
		        if l.Location = target then
		          exit do
		        end if
		        
		      elseif l.Between isa Pair then
		        var betweenA as LocationInstruction = complete.Lookup( l.Between.Left, nil )
		        var betweenB as LocationInstruction = complete.Lookup( l.Between.Right, nil )
		        
		        if betweenA is nil or betweenB is nil then
		          continue
		        end if
		        
		        'if betweenA is nil or betweenB is nil then
		        'var endpoint as LocationInstruction = if( betweenA isa object, betweenA, betweenB )
		        '
		        'if ProcessRelativeChain( l, endpoint, complete, locations ) then
		        'todo.RemoveAt i
		        'end if
		        '
		        'continue
		        'end if
		        
		        var ax as integer = betweenA.Coordinates.X
		        var ay as integer = betweenA.Coordinates.Y
		        var bx as integer = betweenB.Coordinates.X
		        var by as integer = betweenB.Coordinates.Y
		        
		        var xdiff as integer = ax - bx
		        var ydiff as integer = ay - by
		        
		        var trueCoords as new Point( ax - ( xdiff \ 2 ), ay - ( yDiff \ 2 ) )
		        l.Coordinates = trueCoords
		        
		        complete.Value( l.Location ) = l
		        todo.RemoveAt i
		        
		        if l.Location = target then
		          exit do
		        end if
		        
		      elseif l.OtherSide isa Pair then
		        var middle as string = l.OtherSide.Left
		        var right as string = l.OtherSide.Right
		        
		        var middleLoc as LocationInstruction = complete.Lookup( middle, nil )
		        var rightLoc as LocationInstruction = complete.Lookup( right, nil )
		        
		        if middleLoc is nil or rightLoc is nil then
		          continue
		        end if
		        
		        var ax as integer = middleLoc.Coordinates.X
		        var ay as integer = middleLoc.Coordinates.Y
		        var bx as integer = rightLoc.Coordinates.X
		        var by as integer = rightLoc.Coordinates.Y
		        
		        var xdiff as integer = bx - ax
		        var ydiff as integer = by - ay
		        
		        var trueCoords as new Point( ax - xdiff, ay - ydiff )
		        
		        l.Coordinates = trueCoords
		        complete.Value( l.Location ) = l
		        todo.RemoveAt i
		        
		        if l.Location = target then
		          exit do
		        end if
		        
		      end if
		    next
		  loop until complete.HasKey( target )
		  
		  return complete
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function ProcessOther(cloc As LocationInstruction, newLoc As LocationInstruction, complete As Dictionary) As Boolean
		  if newLoc.RelativeTo <> "" then
		    var otherLoc as LocationInstruction = complete.Lookup( newLoc.RelativeTo, nil )
		    
		    if otherLoc isa object then
		      return true
		    end if
		    
		    otherLoc = new LocationInstruction
		    otherLoc.Location = newLoc.RelativeTo
		    
		    var cx as integer = cloc.Coordinates.X
		    var cy as integer = cloc.Coordinates.Y
		    
		    var xdiff as integer = newLoc.Coordinates.X
		    var ydiff as integer = newLoc.Coordinates.Y
		    
		    otherLoc.Coordinates = new Point( cx - xdiff, cy - ydiff )
		    complete.Value( otherLoc.Location ) = otherLoc
		    
		    return true
		    
		  elseif newLoc.Between isa Pair then
		    var location1 as string = newLoc.Between.Left
		    var location2 as string = newLoc.Between.Right
		    
		    var other1 as LocationInstruction = complete.Lookup( location1, nil )
		    var other2 as LocationInstruction = complete.Lookup( location2, nil )
		    
		    if other1 is nil and other2 is nil then
		      return false
		    end if
		    
		    if other1 isa object and other2 isa object then
		      return true
		    end if
		    
		    var otherLoc as LocationInstruction 
		    var saveLoc as new LocationInstruction
		    
		    if other1 is nil then
		      saveLoc.Location = location1
		      otherLoc = other2
		    else
		      saveLoc.Location = location2
		      otherLoc = other1
		    end if
		    
		    var ax as integer = cloc.Coordinates.X
		    var ay as integer = cloc.Coordinates.Y
		    var bx as integer = otherLoc.Coordinates.X
		    var by as integer = otherLoc.Coordinates.Y
		    
		    var xdiff as integer = ax - bx
		    var ydiff as integer = ay - by
		    
		    var trueCoords as new Point( ax + xdiff , ay + yDiff )
		    saveLoc.Coordinates = trueCoords
		    
		    complete.Value( saveLoc.Location ) = saveLoc
		    
		    return true
		    
		  else
		    break
		    
		  end if
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function ProcessRelativeChain(loc As LocationInstruction, endpoint As LocationInstruction, complete As Dictionary, locations() As LocationInstruction) As Boolean
		  var rightLocation as string
		  
		  if loc.Between.Left = endpoint.Location then
		    rightLocation = loc.Between.Right
		  else
		    rightLocation = loc.Between.Left
		  end if
		  
		  var betweens() as LocationInstruction
		  
		  for each instruction as LocationInstruction in locations
		    if instruction.Between isa object then
		      betweens.Add instruction
		    end if
		  next
		  
		  var chain() as string = array( endPoint.Location, loc.Location, rightLocation )
		  var completeEndpoint as LocationInstruction
		  var foundIt as boolean
		  
		  do
		    foundIt = false
		    
		    for each instruction as LocationInstruction in betweens
		      var newRightLocation as string
		      
		      if instruction.Between.Left = rightLocation then
		        newRightLocation = instruction.Between.Right
		        foundIt = true
		      elseif instruction.Between.Right = rightLocation then
		        newRightLocation = instruction.Between.Left
		        foundIt = true
		      else
		        continue
		      end if
		      
		      chain.Add newRightLocation
		      completeEndpoint = complete.Lookup( newRightLocation, nil )
		      
		      if completeEndpoint isa object then 
		        exit do
		      end if
		      
		      rightLocation = newRightLocation
		    next
		  loop until not foundIt
		  
		  if completeEndpoint isa object then
		    if completeEndpoint is endpoint then
		      return false
		    end if
		    
		    var divisor as integer = chain.LastIndex
		    
		    var ax as integer = endpoint.Coordinates.X
		    var ay as integer = endpoint.Coordinates.Y
		    var bx as integer = completeEndpoint.Coordinates.X
		    var by as integer = completeEndpoint.Coordinates.Y
		    
		    var xdiff as integer = ( ax - bx ) \ divisor
		    var ydiff as integer = ( ay - by ) \ divisor
		    
		    var locChain() as LocationInstruction = array( endPoint )
		    
		    var previousLoc as LocationInstruction = endpoint
		    
		    for i as integer = 1 to chain.LastIndex - 1
		      var chainLoc as string = chain( i )
		      
		      var newCoords as new Point( previousLoc.Coordinates.X - xdiff, previousLoc.Coordinates.Y - ydiff )
		      
		      var newLoc as new LocationInstruction
		      newLoc.Location = chainLoc
		      newLoc.Coordinates = newCoords
		      
		      complete.Value( newLoc.Location ) = newLoc
		      previousLoc = newLoc
		      
		      locChain.Add newLoc
		    next
		    
		    locChain.Add completeEndpoint
		    
		    for i as integer = 1 to locChain.LastIndex - 1
		      var a as LocationInstruction = locChain( i - 1 )
		      var b as LocationInstruction = locChain( i )
		      var c as LocationInstruction = locChain( i + 1 )
		      
		      var abxdiff as integer = a.Coordinates.X - b.Coordinates.X
		      var abydiff as integer = a.Coordinates.Y - b.Coordinates.Y
		      var bcxdiff as integer = b.Coordinates.X - c.Coordinates.X
		      var bcydiff as integer = b.Coordinates.Y - c.Coordinates.Y
		      
		      if abxdiff <> bcxdiff or abydiff <> bcydiff then
		        i = i
		      end if
		    next
		    
		    return true
		  end if
		  
		  return false
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Shared Function Sorter(row1 As String, row2 As String) As Integer
		  const kIsAt as string = " is at "
		  const kIsBetween as string = " is between "
		  const kFrom as string = " from "
		  
		  if row1.Contains( kIsAt ) then
		    if row2.Contains( kIsAt ) then
		      return row1.Compare( row2 )
		    else
		      return -1
		    end if
		    
		  elseif row2.Contains( kIsAt ) then
		    return 1
		    
		  elseif row1.Contains( kFrom ) then
		    if row2.Contains( kFrom ) then
		      return row1.Compare( row2 )
		    else
		      return -1
		    end if
		    
		  elseif row2.Contains( kFrom ) then
		    return 1
		    
		  else
		    return row1.Compare( row2 )
		    
		  end if
		  
		End Function
	#tag EndMethod


	#tag Constant, Name = kPuzzleInput, Type = String, Dynamic = False, Default = \"", Scope = Private, Description = 5768656E2070617374696E67207468652064617461206973206E65636573736172792E
	#tag EndConstant

	#tag Constant, Name = kTestInput, Type = String, Dynamic = False, Default = \"A is at 10606\x2C13707\nB is +17\x2C-161 from A\nC is -91\x2C+60 from D\nE is at 10379\x2C13888\nG is +0\x2C-0 from H\nSHOVEL is between F and C\nF is at 9960\x2C13817\nD is between E and B", Scope = Private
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
