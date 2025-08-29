#tag Class
Protected Class ContentEntry
	#tag Method, Flags = &h0
		Sub Constructor(contentText As String)
		  mText = contentText
		  mAuthor = ""
		  mSource = ""
		  mCategory = ""
		  mId = ""
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Constructor(contentText As String, author As String, source As String, category As String)
		  mText = contentText
		  mAuthor = author
		  mSource = source
		  mCategory = category
		  mId = ""
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub Constructor(id As String, contentText As String, author As String, source As String, category As String)
		  mId = id
		  mText = contentText
		  mAuthor = author
		  mSource = source
		  mCategory = category
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function FormatForDisplay() As String
		  Var output As String = mText
		  
		  // Add author attribution if available
		  If mAuthor <> "" Then
		    output = output + kQuoteAttribution + mAuthor
		  End If
		  
		  // Add source attribution if available (and no author)
		  If mSource <> "" And mAuthor = "" Then
		    output = output + kSourceAttribution + mSource
		  End If
		  
		  Return output
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetText() As String
		  Return mText
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetAuthor() As String
		  Return mAuthor
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetSource() As String
		  Return mSource
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetCategory() As String
		  Return mCategory
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetId() As String
		  Return mId
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetAuthor(author As String)
		  mAuthor = author
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetSource(source As String)
		  mSource = source
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetCategory(category As String)
		  mCategory = category
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub SetId(id As String)
		  mId = id
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ToDictionary() As Dictionary
		  Var result As New Dictionary
		  
		  If mId <> "" Then
		    result.Value(kKeyId) = mId
		  End If
		  
		  result.Value(kKeyText) = mText
		  
		  If mAuthor <> "" Then
		    result.Value(kKeyAuthor) = mAuthor
		  End If
		  
		  If mSource <> "" Then
		    result.Value(kKeySource) = mSource
		  End If
		  
		  If mCategory <> "" Then
		    result.Value(kKeyCategory) = mCategory
		  End If
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Shared Function FromDictionary(data As Dictionary) As ContentEntry
		  If data = Nil Or Not data.HasKey(kKeyText) Then
		    Return Nil
		  End If
		  
		  Var id As String = If(data.HasKey(kKeyId), data.Value(kKeyId), "")
		  Var text As String = data.Value(kKeyText)
		  Var author As String = If(data.HasKey(kKeyAuthor), data.Value(kKeyAuthor), "")
		  Var source As String = If(data.HasKey(kKeySource), data.Value(kKeySource), "")
		  Var category As String = If(data.HasKey(kKeyCategory), data.Value(kKeyCategory), "")
		  
		  Return New ContentEntry(id, text, author, source, category)
		End Function
	#tag EndMethod


	#tag Property, Flags = &h1
		Private mText As String
	#tag EndProperty

	#tag Property, Flags = &h1
		Private mAuthor As String
	#tag EndProperty

	#tag Property, Flags = &h1
		Private mSource As String
	#tag EndProperty

	#tag Property, Flags = &h1
		Private mCategory As String
	#tag EndProperty

	#tag Property, Flags = &h1
		Private mId As String
	#tag EndProperty


	#tag Constant, Name = kKeyAuthor, Type = String, Dynamic = False, Default = \"author", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyId, Type = String, Dynamic = False, Default = \"id", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyCategory, Type = String, Dynamic = False, Default = \"category", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeySource, Type = String, Dynamic = False, Default = \"source", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyText, Type = String, Dynamic = False, Default = \"text", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kQuoteAttribution, Type = String, Dynamic = False, Default = \" - ", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kSourceAttribution, Type = String, Dynamic = False, Default = \" (", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant


End Class
#tag EndClass