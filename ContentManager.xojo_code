#tag Class
Protected Class ContentManager
	#tag Method, Flags = &h0
		Sub Constructor()
		  mDatabase = New SQLiteDatabase
		  
		  ConnectToDatabase()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ConnectToDatabase()
		  Var dbFile As FolderItem = GetDatabaseFile()
		  
		  If dbFile = Nil Or Not dbFile.Exists Then
		    // Database doesn't exist - this is an error
		    System.DebugLog("Database file not found: " + kContentDatabaseName)
		    Return
		  End If
		  
		  Try
		    mDatabase.DatabaseFile = dbFile
		    If Not mDatabase.Connect() Then
		      System.DebugLog("Failed to connect to database: " + mDatabase.ErrorMessage)
		    End If
		    
		  Catch e As DatabaseException
		    System.DebugLog("Database exception: " + e.Message)
		    
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Function GetDatabaseFile() As FolderItem
		  Var appFolder As FolderItem = App.ExecutableFile.Parent
		  
		  // First try parent folder (for Xojo development environment)
		  Var parentFolder As FolderItem = appFolder.Parent
		  Var databaseFile As FolderItem = parentFolder.Child(kContentDatabaseName)
		  
		  If databaseFile <> Nil And databaseFile.Exists Then
		    Return databaseFile
		  End If
		  
		  // Fallback: try next to the executable (for deployment)
		  databaseFile = appFolder.Child(kContentDatabaseName)
		  Return databaseFile
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Function GetRandomEntryFromDatabase(category As String = "") As ContentEntry
		  If mDatabase = Nil Or Not mDatabase.IsConnected Then
		    Return Nil
		  End If
		  
		  Try
		    Var sql As String
		    Var result As RowSet
		    
		    If category = "" Then
		      sql = "SELECT id, category, text, author, source FROM content WHERE is_active = 1 ORDER BY RANDOM() LIMIT 1"
		      result = mDatabase.SelectSQL(sql)
		    Else
		      sql = "SELECT id, category, text, author, source FROM content WHERE category = ? AND is_active = 1 ORDER BY RANDOM() LIMIT 1"
		      result = mDatabase.SelectSQL(sql, category)
		    End If
		    
		    If result <> Nil And Not result.AfterLastRow Then
		      Var id As String = result.Column("id").StringValue
		      Var text As String = result.Column("text").StringValue
		      Var author As String = result.Column("author").StringValue
		      Var source As String = result.Column("source").StringValue
		      Var categoryValue As String = result.Column("category").StringValue
		      
		      result.Close
		      
		      Return New ContentEntry(id, text, author, source, categoryValue)
		    End If
		    
		    If result <> Nil Then result.Close
		    
		  Catch e As DatabaseException
		    System.DebugLog("Database query error: " + e.Message)
		    
		  End Try
		  
		  Return Nil
		End Function
	#tag EndMethod




	#tag Method, Flags = &h0
		Function GetRandomEntry() As ContentEntry
		  Return GetRandomEntryFromDatabase()
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetRandomQuote() As ContentEntry
		  Return GetRandomEntryFromDatabase("quote")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetRandomJoke() As ContentEntry
		  Return GetRandomEntryFromDatabase("joke")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetRandomFact() As ContentEntry
		  Return GetRandomEntryFromDatabase("fact")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Function GetCategoryCount(category As String) As Integer
		  If mDatabase = Nil Or Not mDatabase.IsConnected Then
		    Return 0
		  End If
		  
		  Try
		    Var sql As String
		    Var result As RowSet
		    
		    If category = "" Then
		      sql = "SELECT COUNT(*) as count FROM content WHERE is_active = 1"
		      result = mDatabase.SelectSQL(sql)
		    Else
		      sql = "SELECT COUNT(*) as count FROM content WHERE category = ? AND is_active = 1"
		      result = mDatabase.SelectSQL(sql, category)
		    End If
		    
		    If result <> Nil And Not result.AfterLastRow Then
		      Var count As Integer = result.Column("count").IntegerValue
		      result.Close
		      Return count
		    End If
		    
		    If result <> Nil Then result.Close
		    
		  Catch e As DatabaseException
		    System.DebugLog("Database count query error: " + e.Message)
		    
		  End Try
		  
		  Return 0
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetTotalEntriesCount() As Integer
		  Return GetCategoryCount("")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetQuotesCount() As Integer
		  Return GetCategoryCount("quote")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetJokesCount() As Integer
		  Return GetCategoryCount("joke")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetFactsCount() As Integer
		  Return GetCategoryCount("fact")
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function HasContent() As Boolean
		  Return GetTotalEntriesCount() > 0
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 496E7465726163746976656C792070726F6D70747320757365722066726F6D20636F6E736F6C6520746F20616464206E657720636F6E74656E7420656E74727920746F206461746162617365
		Sub AddContentInteractive()
		  If mDatabase = Nil Or Not mDatabase.IsConnected Then
		    Print(kErrorDatabaseNotConnected)
		    Return
		  End If
		  
		  Print(kPromptSelectCategory)
		  Print("1. Quote")
		  Print("2. Joke") 
		  Print("3. Fact")
		  Print(kPromptEnterChoice)
		  
		  Var categoryChoice As String = Input()
		  Var category As String
		  
		  Select Case categoryChoice.Trim
		  Case "1"
		    category = kCategoryQuote
		  Case "2"
		    category = kCategoryJoke
		  Case "3"
		    category = kCategoryFact
		  Else
		    Print(kErrorInvalidChoice)
		    Return
		  End Select
		  
		  Print(kPromptEnterText)
		  Var text As String = Input()
		  
		  If text.Trim = "" Then
		    Print(kErrorTextRequired)
		    Return
		  End If
		  
		  Var author As String
		  Var source As String
		  
		  If category = kCategoryQuote Then
		    Print(kPromptEnterAuthor)
		    author = Input()
		  ElseIf category = kCategoryFact Then
		    Print(kPromptEnterSource)
		    source = Input()
		  End If
		  
		  Try
		    Var sql As String = "INSERT INTO content (category, text, author, source, is_active) VALUES (?, ?, ?, ?, 1)"
		    mDatabase.ExecuteSQL(sql, category, text.Trim, author.Trim, source.Trim)
		    
		    Print(kSuccessContentAdded)
		    
		  Catch e As DatabaseException
		    Print(kErrorDatabaseOperation + e.Message)
		    
		  End Try
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 53656172636865732065786973746E6720636F6E74656E7420666F7220746578742063616E206D61746368696E67207370656966696520716572792074656D78
		Function SearchContentByText(searchText As String) As ContentEntry()
		  Var results() As ContentEntry
		  
		  If mDatabase = Nil Or Not mDatabase.IsConnected Then
		    Return results
		  End If
		  
		  If searchText.Trim = "" Then
		    Return results
		  End If
		  
		  Try
		    Var searchPattern As String = "%" + searchText.Trim + "%"
		    Var sql As String = "SELECT id, category, text, author, source FROM content WHERE is_active = 1 AND (text LIKE ? OR author LIKE ? OR source LIKE ?) ORDER BY category, id"
		    Var result As RowSet = mDatabase.SelectSQL(sql, searchPattern, searchPattern, searchPattern)
		    
		    While result <> Nil And Not result.AfterLastRow
		      Var id As String = result.Column("id").StringValue
		      Var text As String = result.Column("text").StringValue
		      Var author As String = result.Column("author").StringValue
		      Var source As String = result.Column("source").StringValue
		      Var categoryValue As String = result.Column("category").StringValue
		      
		      Var entry As New ContentEntry(id, text, author, source, categoryValue)
		      results.Add(entry)
		      
		      result.MoveToNextRow
		    Wend
		    
		    If result <> Nil Then result.Close
		    
		  Catch e As DatabaseException
		    System.DebugLog("Search query error: " + e.Message)
		    
		  End Try
		  
		  Return results
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 44656C657465732061206461746162617365206564736E7472792077697468207370656369666965642049446E20616E64207265747572727320726570706F7274206F66207375636365727320
		Function DeleteContentById(contentId As String) As Boolean
		  If mDatabase = Nil Or Not mDatabase.IsConnected Then
		    Return False
		  End If
		  
		  If contentId.Trim = "" Then
		    Return False
		  End If
		  
		  // Validate that ID is numeric
		  Try
		    Var numericId As Integer = Integer.FromString(contentId.Trim)
		    If numericId <= 0 Then
		      Return False
		    End If
		    
		  Catch
		    Return False
		    
		  End Try
		  
		  Try
		    // First check if the record exists
		    Var checkSql As String = "SELECT COUNT(*) as count FROM content WHERE id = ? AND is_active = 1"
		    Var checkResult As RowSet = mDatabase.SelectSQL(checkSql, contentId.Trim)
		    
		    If checkResult = Nil Or checkResult.AfterLastRow Or checkResult.Column("count").IntegerValue = 0 Then
		      If checkResult <> Nil Then checkResult.Close
		      Return False
		    End If
		    
		    checkResult.Close
		    
		    // Soft delete - mark as inactive instead of hard delete
		    Var sql As String = "UPDATE content SET is_active = 0 WHERE id = ?"
		    mDatabase.ExecuteSQL(sql, contentId.Trim)
		    
		    Return True
		    
		  Catch e As DatabaseException
		    System.DebugLog("Delete operation error: " + e.Message)
		    Return False
		    
		  End Try
		End Function
	#tag EndMethod


	#tag Property, Flags = &h1
		Private mDatabase As SQLiteDatabase
	#tag EndProperty


	#tag Constant, Name = kContentDatabaseName, Type = String, Dynamic = False, Default = \"content.db", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyText, Type = String, Dynamic = False, Default = \"text", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyAuthor, Type = String, Dynamic = False, Default = \"author", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeySource, Type = String, Dynamic = False, Default = \"source", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kKeyCategory, Type = String, Dynamic = False, Default = \"category", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kCategoryQuote, Type = String, Dynamic = False, Default = \"quote", Scope = Private, Description = 436174656F72792076616C756520666F722071756F74657320696E2064617461626173650A
	#tag EndConstant

	#tag Constant, Name = kCategoryJoke, Type = String, Dynamic = False, Default = \"joke", Scope = Private, Description = 436174656F72792076616C756520666F72206A6F6B657320696E2064617461626173650A
	#tag EndConstant

	#tag Constant, Name = kCategoryFact, Type = String, Dynamic = False, Default = \"fact", Scope = Private, Description = 436174656F72792076616C756520666F72206661637473206616E20747269766961206961206461746162617365
	#tag EndConstant

	#tag Constant, Name = kErrorDatabaseNotConnected, Type = String, Dynamic = False, Default = \"Error: Database is not connected.", Scope = Private, Description = 4572726F72206D65737361676520666F7220646973636F6E6E65637465642064617461626173650A
	#tag EndConstant

	#tag Constant, Name = kPromptSelectCategory, Type = String, Dynamic = False, Default = \"Select category:", Scope = Private, Description = 50726F6D707420666F722063617465676F72792073656C656374696F6E0A
	#tag EndConstant

	#tag Constant, Name = kPromptEnterChoice, Type = String, Dynamic = False, Default = \"Enter your choice (1-3): ", Scope = Private, Description = 50726F6D707420666F722063686F69636520656E747279204E6F20746F6E640A
	#tag EndConstant

	#tag Constant, Name = kErrorInvalidChoice, Type = String, Dynamic = False, Default = \"Invalid choice. Please select 1, 2, or 3.", Scope = Private, Description = 4572726F72206D65737361676520666F7220696E76616C696420636179656764797990A
	#tag EndConstant

	#tag Constant, Name = kPromptEnterText, Type = String, Dynamic = False, Default = \"Enter the content text: ", Scope = Private, Description = 50726F6D707420666F7220636F6E74656E7420746578742A0A
	#tag EndConstant

	#tag Constant, Name = kErrorTextRequired, Type = String, Dynamic = False, Default = \"Error: Text content is required.", Scope = Private, Description = 4572726F72206D65737361676520666F72206D697373696E6720746578740A
	#tag EndConstant

	#tag Constant, Name = kPromptEnterAuthor, Type = String, Dynamic = False, Default = \"Enter author (optional): ", Scope = Private, Description = 50726F6D707420666F7220617574686F7220656E7472790A
	#tag EndConstant

	#tag Constant, Name = kPromptEnterSource, Type = String, Dynamic = False, Default = \"Enter source (optional): ", Scope = Private, Description = 50726F6D707420666F7220736F7572636520656E7472790A
	#tag EndConstant

	#tag Constant, Name = kSuccessContentAdded, Type = String, Dynamic = False, Default = \"Content added successfully!", Scope = Private, Description = 537563636573732063656E6666726D6174696F6E206D6573736167650A
	#tag EndConstant

	#tag Constant, Name = kErrorDatabaseOperation, Type = String, Dynamic = False, Default = \"Database error: ", Scope = Private, Description = 4572726F72207072656669782020666F7220646174616261736520656869666169696F6E730A
	#tag EndConstant


End Class
#tag EndClass