#tag Class
Protected Class FavoritesManager
	#tag Method, Flags = &h0
		Sub Constructor()
		  mFavorites = New Dictionary
		  mFavoritesFile = GetFavoritesFile()
		  LoadFavoritesFromFile()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub LoadFavoritesFromFile()
		  If mFavoritesFile = Nil Or Not mFavoritesFile.Exists Then
		    // No favorites file exists yet, start with empty collection
		    Return
		  End If
		  
		  Try
		    Var input As TextInputStream = TextInputStream.Open(mFavoritesFile)
		    Var jsonText As String = input.ReadAll()
		    input.Close()
		    
		    If jsonText.Length = 0 Then
		      Return
		    End If
		    
		    Var json As New JSONItem(jsonText)
		    ParseFavoritesData(json)
		    
		  Catch e As RuntimeException
		    // If loading fails, start with empty favorites
		    mFavorites.RemoveAll()
		    
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ParseFavoritesData(json As JSONItem)
		  If json = Nil Or Not json.IsArray Then
		    Return
		  End If
		  
		  mFavorites.RemoveAll()
		  
		  For i As Integer = 0 To json.Count - 1
		    Var entryItem As JSONItem = json.Child(i)
		    If entryItem <> Nil Then
		      Var entryDict As New Dictionary
		      
		      If entryItem.HasKey(kKeyText) Then
		        entryDict.Value(kKeyText) = entryItem.Value(kKeyText)
		      End If
		      
		      If entryItem.HasKey(kKeyAuthor) Then
		        entryDict.Value(kKeyAuthor) = entryItem.Value(kKeyAuthor)
		      End If
		      
		      If entryItem.HasKey(kKeySource) Then
		        entryDict.Value(kKeySource) = entryItem.Value(kKeySource)
		      End If
		      
		      If entryItem.HasKey(kKeyCategory) Then
		        entryDict.Value(kKeyCategory) = entryItem.Value(kKeyCategory)
		      End If
		      
		      If entryItem.HasKey(kKeySavedDate) Then
		        entryDict.Value(kKeySavedDate) = entryItem.Value(kKeySavedDate)
		      End If
		      
		      Var entry As ContentEntry = ContentEntry.FromDictionary(entryDict)
		      If entry <> Nil Then
		        mFavorites.Value(i.ToString()) = entry
		      End If
		    End If
		  Next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub SaveFavoritesToFile()
		  If mFavoritesFile = Nil Then
		    Return
		  End If
		  
		  Try
		    // Create the favorites directory if it doesn't exist
		    Var favoritesDir As FolderItem = mFavoritesFile.Parent
		    If Not favoritesDir.Exists Then
		      favoritesDir.CreateFolder()
		    End If
		    
		    // Build JSON array of favorites
		    Var jsonArray As New JSONItem("[]")
		    
		    Var keys() As Variant = mFavorites.Keys
		    For i As Integer = 0 To keys.Count - 1
		      Var entry As ContentEntry = mFavorites.Value(keys(i))
		      If entry <> Nil Then
		        Var entryDict As Dictionary = entry.ToDictionary()
		        
		        // Add saved date if not already present
		        If Not entryDict.HasKey(kKeySavedDate) Then
		          entryDict.Value(kKeySavedDate) = DateTime.Now.ToString()
		        End If
		        
		        Var jsonEntry As New JSONItem
		        For Each key As String In entryDict.Keys
		          jsonEntry.Value(key) = entryDict.Value(key)
		        Next
		        
		        jsonArray.Append(jsonEntry)
		      End If
		    Next
		    
		    // Write to file
		    Var output As TextOutputStream = TextOutputStream.Create(mFavoritesFile)
		    output.WriteLine(jsonArray.ToString())
		    output.Close()
		    
		  Catch e As RuntimeException
		    // Saving failed - could log error or show message
		    
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Function GetFavoritesFile() As FolderItem
		  // Get user's home directory in a cross-platform way
		  Var userDir As FolderItem = SpecialFolder.UserHome
		  
		  If userDir = Nil Then
		    // Fallback to current directory if home not available
		    userDir = App.ExecutableFile.Parent
		  End If
		  
		  // Create InspireCLI config directory
		  Var configDir As FolderItem = userDir.Child(kConfigDirName)
		  
		  Return configDir.Child(kFavoritesFileName)
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function AddFavorite(entry As ContentEntry) As Boolean
		  If entry = Nil Then
		    Return False
		  End If
		  
		  // Check if this entry is already in favorites
		  If IsFavorite(entry) Then
		    Return False // Already exists
		  End If
		  
		  // Add to favorites with current timestamp
		  Var favoriteIndex As Integer = mFavorites.KeyCount
		  mFavorites.Value(favoriteIndex.ToString()) = entry
		  
		  // Save to file
		  SaveFavoritesToFile()
		  
		  Return True
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function IsFavorite(entry As ContentEntry) As Boolean
		  If entry = Nil Then
		    Return False
		  End If
		  
		  Var entryText As String = entry.GetText()
		  
		  Var keys() As Variant = mFavorites.Keys
		  For i As Integer = 0 To keys.Count - 1
		    Var favoriteEntry As ContentEntry = mFavorites.Value(keys(i))
		    If favoriteEntry <> Nil And favoriteEntry.GetText() = entryText Then
		      Return True
		    End If
		  Next
		  
		  Return False
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetFavoritesCount() As Integer
		  Return mFavorites.KeyCount
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetAllFavorites() As ContentEntry()
		  Var result() As ContentEntry
		  
		  Var keys() As Variant = mFavorites.Keys
		  For i As Integer = 0 To keys.Count - 1
		    Var entry As ContentEntry = mFavorites.Value(keys(i))
		    If entry <> Nil Then
		      result.Add(entry)
		    End If
		  Next
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Sub ClearAllFavorites()
		  mFavorites.RemoveAll()
		  SaveFavoritesToFile()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetFormattedFavoritesList() As String
		  If mFavorites.KeyCount = 0 Then
		    Return kMessageNoFavorites
		  End If
		  
		  Var result As String = kMessageFavoritesHeader + EndOfLine + EndOfLine
		  
		  Var favorites() As ContentEntry = GetAllFavorites()
		  For i As Integer = 0 To favorites.LastIndex
		    Var entry As ContentEntry = favorites(i)
		    If entry <> Nil Then
		      result = result + Str(i + 1) + kFavoriteNumberSeparator + entry.FormatForDisplay()
		      If i < favorites.LastIndex Then
		        result = result + EndOfLine + EndOfLine
		      End If
		    End If
		  Next i
		  
		  Return result
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function HasFavorites() As Boolean
		  Return mFavorites.KeyCount > 0
		End Function
	#tag EndMethod


	#tag Property, Flags = &h1
		Private mFavorites As Dictionary
	#tag EndProperty

	#tag Property, Flags = &h1
		Private mFavoritesFile As FolderItem
	#tag EndProperty


	#tag Constant, Name = kConfigDirName, Type = String, Dynamic = False, Default = \".inspirecli", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kFavoritesFileName, Type = String, Dynamic = False, Default = \"favorites.json", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyText, Type = String, Dynamic = False, Default = \"text", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyAuthor, Type = String, Dynamic = False, Default = \"author", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeySource, Type = String, Dynamic = False, Default = \"source", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyCategory, Type = String, Dynamic = False, Default = \"category", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeySavedDate, Type = String, Dynamic = False, Default = \"saved_date", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageNoFavorites, Type = String, Dynamic = False, Default = \"No favorites saved yet. Use --save to add your first favorite!", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageFavoritesHeader, Type = String, Dynamic = False, Default = \"Your Saved Favorites:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kFavoriteNumberSeparator, Type = String, Dynamic = False, Default = \". ", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant


End Class
#tag EndClass