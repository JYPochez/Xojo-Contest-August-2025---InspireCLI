#tag Class
Protected Class App
Inherits ConsoleApplication
	#tag Event
		Function Run(args() as String) As Integer
		  // Initialize managers
		  mContentManager = New ContentManager()
		  mFavoritesManager = New FavoritesManager()
		  
		  // Create and use argument parser
		  Var parser As New ArgumentParser(args)
		  
		  // Validate arguments
		  If Not parser.IsValid() Then
		    Print(parser.GetValidationError())
		    Return kExitCodeInvalidArguments
		  End If
		  
		  // Handle help request
		  If parser.ShouldShowHelp() Then
		    Print(parser.GenerateHelpText())
		    Return kExitCodeSuccess
		  End If
		  
		  // Handle favorites display
		  If parser.ShouldShowFavorites() Then
		    ShowFavorites()
		    Return kExitCodeSuccess
		  End If
		  
		  // Handle save current entry
		  If parser.ShouldSaveCurrent() Then
		    SaveCurrentEntry()
		    Return kExitCodeSuccess
		  End If
		  
		  // Handle add content interactively
		  If parser.ShouldAddContent() Then
		    HandleAddContent()
		    Return kExitCodeSuccess
		  End If
		  
		  // Handle search content by text
		  If parser.GetSearchText() <> "" Then
		    HandleSearchContent(parser.GetSearchText())
		    Return kExitCodeSuccess
		  End If
		  
		  // Handle delete content by ID
		  If parser.GetDeleteId() <> "" Then
		    HandleDeleteContent(parser.GetDeleteId())
		    Return kExitCodeSuccess
		  End If
		  
		  // Show content based on category (default is random)
		  ShowContent(parser.GetCategory())
		  
		  Return kExitCodeSuccess
		End Function
	#tag EndEvent

	#tag Method, Flags = &h1
		Private Sub ShowFavorites()
		  If mFavoritesManager = Nil Then
		    Print(kErrorFavoritesUnavailable)
		    Return
		  End If
		  
		  If Not mFavoritesManager.HasFavorites() Then
		    Print(kMessageNoFavorites)
		    Return
		  End If
		  
		  Print(mFavoritesManager.GetFormattedFavoritesList())
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub SaveCurrentEntry()
		  If mContentManager = Nil Or Not mContentManager.HasContent() Then
		    Print(kErrorNoContent)
		    Return
		  End If
		  
		  // Get a random entry to display and potentially save
		  Var entry As ContentEntry = mContentManager.GetRandomEntry()
		  If entry = Nil Then
		    Print(kErrorNoContent)
		    Return
		  End If
		  
		  // Display the entry
		  Print(kMessageShowingToSave)
		  Print(entry.FormatForDisplay())
		  Print("")
		  
		  // Check if already favorited
		  If mFavoritesManager.IsFavorite(entry) Then
		    Print(kMessageAlreadyFavorited)
		    Return
		  End If
		  
		  // Prompt user to save
		  Print(kPromptSaveEntry)
		  Var response As String = Input()
		  
		  If response.Lowercase = "y" Or response.Lowercase = "yes" Then
		    If mFavoritesManager.AddFavorite(entry) Then
		      Print(kMessageSaveSuccess)
		    Else
		      Print(kMessageSaveError)
		    End If
		  Else
		    Print(kMessageSaveSkipped)
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ShowContent(category As ArgumentParser.eCategoryType)
		  Select Case category
		  Case ArgumentParser.eCategoryType.Quote
		    ShowQuote()
		    
		  Case ArgumentParser.eCategoryType.Joke
		    ShowJoke()
		    
		  Case ArgumentParser.eCategoryType.Fact
		    ShowFact()
		    
		  Case ArgumentParser.eCategoryType.Random
		    ShowRandomContent()
		    
		  Else
		    ShowRandomContent()
		    
		  End Select
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ShowQuote()
		  Print(kMessageShowingQuote)
		  
		  If mContentManager = Nil Or Not mContentManager.HasContent() Then
		    Print(kErrorNoContent)
		    Return
		  End If
		  
		  Var entry As ContentEntry = mContentManager.GetRandomQuote()
		  If entry <> Nil Then
		    Print(entry.FormatForDisplay())
		  Else
		    Print(kErrorNoQuotes)
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ShowJoke()
		  Print(kMessageShowingJoke)
		  
		  If mContentManager = Nil Or Not mContentManager.HasContent() Then
		    Print(kErrorNoContent)
		    Return
		  End If
		  
		  Var entry As ContentEntry = mContentManager.GetRandomJoke()
		  If entry <> Nil Then
		    Print(entry.FormatForDisplay())
		  Else
		    Print(kErrorNoJokes)
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ShowFact()
		  Print(kMessageShowingFact)
		  
		  If mContentManager = Nil Or Not mContentManager.HasContent() Then
		    Print(kErrorNoContent)
		    Return
		  End If
		  
		  Var entry As ContentEntry = mContentManager.GetRandomFact()
		  If entry <> Nil Then
		    Print(entry.FormatForDisplay())
		  Else
		    Print(kErrorNoFacts)
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1, Description = 48616E646C6520696E7465726163746976652061646469726F6E206F66206E657720636F6E74656E742E0A
		Private Sub HandleAddContent()
		  If mContentManager = Nil Then
		    Print(kErrorContentManagerUnavailable)
		    Return
		  End If
		  
		  Print(kMessageAddingContent)
		  mContentManager.AddContentInteractive()
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1, Description = 48616E646C6520736561726368206F6620636F6E74656E7420627920746578742E0A
		Private Sub HandleSearchContent(searchText As String)
		  If mContentManager = Nil Then
		    Print(kErrorContentManagerUnavailable)
		    Return
		  End If
		  
		  Print(kMessageSearchingContent + searchText + """")
		  
		  Var results() As ContentEntry = mContentManager.SearchContentByText(searchText)
		  
		  If results.Count = 0 Then
		    Print(kMessageNoSearchResults)
		    Return
		  End If
		  
		  Print(kMessageSearchResultsFound + results.Count.ToString + " result" + If(results.Count = 1, "", "s") + ":")
		  Print("")
		  
		  For Each entry As ContentEntry In results
		    If entry <> Nil Then
		      Print("[ID: " + entry.GetId() + "] " + entry.FormatForDisplay())
		      Print("")
		    End If
		  Next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1, Description = 48616E646C652064656C6574696F6E206F6620636F6E74656E74206279206964656E74696669652E0A
		Private Sub HandleDeleteContent(contentId As String)
		  If mContentManager = Nil Then
		    Print(kErrorContentManagerUnavailable)
		    Return
		  End If
		  
		  Print(kMessageDeletingContent + contentId)
		  
		  If mContentManager.DeleteContentById(contentId) Then
		    Print(kMessageDeleteSuccess)
		  Else
		    Print(kMessageDeleteError)
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h1
		Private Sub ShowRandomContent()
		  Print(kMessageShowingRandom)
		  
		  If mContentManager = Nil Or Not mContentManager.HasContent() Then
		    Print(kErrorNoContent)
		    Return
		  End If
		  
		  Var entry As ContentEntry = mContentManager.GetRandomEntry()
		  If entry <> Nil Then
		    Print(entry.FormatForDisplay())
		  Else
		    Print(kErrorNoContent)
		  End If
		End Sub
	#tag EndMethod


	#tag Constant, Name = kExitCodeInvalidArguments, Type = Integer, Dynamic = False, Default = \"1", Scope = Private, Description = 4578697420636F646520666F7220696E76616C696420617267756D656E74732E0A
	#tag EndConstant

	#tag Constant, Name = kExitCodeSuccess, Type = Integer, Dynamic = False, Default = \"0", Scope = Private, Description = 4578697420636F646520666F72207375636365737366756C2065786563757469F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kMessageNotImplemented, Type = String, Dynamic = False, Default = \"[Feature not yet implemented]", Scope = Private, Description = 4D65737361676520666F72206E6F742D79652D696D706C656D656E7465642066656174757265732E0A
	#tag EndConstant

	#tag Constant, Name = kMessageSavingEntry, Type = String, Dynamic = False, Default = \"Saving current entry to favorites...", Scope = Private, Description = 4D65737361676520646973706C6179656420776865EE2073617669676E67206120666176F726974652E0A
	#tag EndConstant

	#tag Constant, Name = kMessageShowingFact, Type = String, Dynamic = False, Default = \"Here's an interesting fact:", Scope = Private, Description = 4D657373616765206469736DE6C617965642077D660656E2073686F77696E67206120666163742E0A
	#tag EndConstant

	#tag Constant, Name = kMessageShowingFavorites, Type = String, Dynamic = False, Default = \"Your saved favorites:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageShowingJoke, Type = String, Dynamic = False, Default = \"Here's a joke to brighten your day:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageShowingQuote, Type = String, Dynamic = False, Default = \"Here's an inspiring quote:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageShowingRandom, Type = String, Dynamic = False, Default = \"Here's some random inspiration:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kSampleFact, Type = String, Dynamic = False, Default = \"Did you know that honey never spoils? Archaeologists have found pots of honey in ancient Egyptian tombs that are over 3000 years old and still perfectly edible!", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kSampleJoke, Type = String, Dynamic = False, Default = \"Why don't scientists trust atoms? Because they make up everything!", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kSampleQuote, Type = String, Dynamic = False, Default = \"\"\"The only way to do great work is to love what you do.\"\" - Steve Jobs", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorNoContent, Type = String, Dynamic = False, Default = \"No content available. Please check that content.json exists.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorNoQuotes, Type = String, Dynamic = False, Default = \"No quotes available in the content database.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorNoJokes, Type = String, Dynamic = False, Default = \"No jokes available in the content database.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorNoFacts, Type = String, Dynamic = False, Default = \"No facts available in the content database.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorFavoritesUnavailable, Type = String, Dynamic = False, Default = \"Favorites system is currently unavailable.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageNoFavorites, Type = String, Dynamic = False, Default = \"No favorites saved yet. Use --save to add your first favorite!", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageShowingToSave, Type = String, Dynamic = False, Default = \"Here's an entry you might want to save:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageAlreadyFavorited, Type = String, Dynamic = False, Default = \"This entry is already in your favorites!", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kPromptSaveEntry, Type = String, Dynamic = False, Default = \"Would you like to save this to your favorites? (y/N): ", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageSaveSuccess, Type = String, Dynamic = False, Default = \"[SAVED] Entry saved to your favorites!", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageSaveError, Type = String, Dynamic = False, Default = \"[ERROR] Error saving entry to favorites. Please try again.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kMessageSaveSkipped, Type = String, Dynamic = False, Default = \"Entry not saved.", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorContentManagerUnavailable, Type = String, Dynamic = False, Default = \"Content manager is currently unavailable.", Scope = Private, Description = 4572726F72206D657373616765207768656E20636F6E74656E74206D616E61676572206973206E696C2E0A
	#tag EndConstant

	#tag Constant, Name = kMessageAddingContent, Type = String, Dynamic = False, Default = \"Starting interactive content addition...", Scope = Private, Description = 4D65737361676520646973706C6179656420776865EE20737461727469F6E6720696E746572616374697665206164642E0A
	#tag EndConstant

	#tag Constant, Name = kMessageSearchingContent, Type = String, Dynamic = False, Default = \"Searching for content containing: \\\"", Scope = Private, Description = 4D65737361676520646973706C6179656420776865EE20736561726368696E6720636F6E74656E742E0A
	#tag EndConstant

	#tag Constant, Name = kMessageNoSearchResults, Type = String, Dynamic = False, Default = \"No content found matching your search criteria.", Scope = Private, Description = 4D65737361676520666F72206E6F20736561726368207265737365746573732E0A
	#tag EndConstant

	#tag Constant, Name = kMessageSearchResultsFound, Type = String, Dynamic = False, Default = \"Found ", Scope = Private, Description = 4D65737361676520666F722073656172636820726573756C74732E0A
	#tag EndConstant

	#tag Constant, Name = kMessageDeletingContent, Type = String, Dynamic = False, Default = \"Deleting content with ID: ", Scope = Private, Description = 4D65737361676520646973706C6179656420776865EE2064656C6574696E6720636F6E74656E742E0A
	#tag EndConstant

	#tag Constant, Name = kMessageDeleteSuccess, Type = String, Dynamic = False, Default = \"[SUCCESS] Content deleted successfully.", Scope = Private, Description = 4D65737361676520666F72207375636365737366756C2064656C6574652E0A
	#tag EndConstant

	#tag Constant, Name = kMessageDeleteError, Type = String, Dynamic = False, Default = \"[ERROR] Failed to delete content. Please check the ID and try again.", Scope = Private, Description = 4D65737361676520666F722064656C65746520666169AF757265732E0A
	#tag EndConstant


	#tag Property, Flags = &h1
		Private mContentManager As ContentManager
	#tag EndProperty

	#tag Property, Flags = &h1
		Private mFavoritesManager As FavoritesManager
	#tag EndProperty


End Class
#tag EndClass
