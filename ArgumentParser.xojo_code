#tag Class
Protected Class ArgumentParser
	#tag Method, Flags = &h0
		Sub Constructor(args() As String)
		  mArguments = args
		  mParsedOptions = New Dictionary
		  mShowHelp = False
		  mSaveCurrent = False
		  mShowFavorites = False
		  mCategory = eCategoryType.Random
		  mAddContent = False
		  mSearchText = ""
		  mDeleteId = ""
		  
		  ParseArguments
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GenerateHelpText() As String
		  Var helpText As String = kHelpHeader + EndOfLine + EndOfLine
		  
		  helpText = helpText + kUsageHeader + kApplicationName + kUsageOptions + EndOfLine + EndOfLine
		  
		  helpText = helpText + kOptionsHeader + EndOfLine
		  helpText = helpText + kHelpOptionDescription + EndOfLine
		  helpText = helpText + kCategoryOptionDescription + EndOfLine
		  helpText = helpText + kSaveOptionDescription + EndOfLine
		  helpText = helpText + kFavoritesOptionDescription + EndOfLine
		  helpText = helpText + kAddOptionDescription + EndOfLine
		  helpText = helpText + kSearchOptionDescription + EndOfLine
		  helpText = helpText + kDeleteOptionDescription + EndOfLine + EndOfLine
		  
		  helpText = helpText + kExamplesHeader + EndOfLine
		  helpText = helpText + kExampleRandom + EndOfLine
		  helpText = helpText + kExampleCategory + EndOfLine
		  helpText = helpText + kExampleSave + EndOfLine
		  helpText = helpText + kExampleFavorites + EndOfLine
		  helpText = helpText + kExampleAdd + EndOfLine
		  helpText = helpText + kExampleSearch + EndOfLine
		  helpText = helpText + kExampleDelete + EndOfLine
		  
		  Return helpText
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetCategory() As eCategoryType
		  Return mCategory
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function GetValidationError() As String
		  If Not IsValid() Then
		    If mSaveCurrent And mShowFavorites Then
		      Return kErrorConflictingSaveAndFavorites
		    ElseIf GetConflictingActionCount() > 1 Then
		      Return kErrorConflictingActions
		    End If
		  End If
		  
		  Return ""
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function IsValid() As Boolean
		  // Check for conflicting options
		  If mShowHelp Then
		    Return True // Help always valid and takes precedence
		  End If
		  
		  // Can't have multiple actions at the same time
		  If GetConflictingActionCount() > 1 Then
		    Return False
		  End If
		  
		  Return True
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ParseArgument(argument As String)
		  If argument.BeginsWith(kLongOptionPrefix) Then
		    Var optionPart As String = argument.Mid(kLongOptionPrefix.Length + 1)
		    
		    If optionPart.IndexOf(kOptionSeparator) > 0 Then
		      // Option with value: --option=value
		      Var parts() As String = optionPart.Split(kOptionSeparator)
		      If parts.Count = 2 Then
		        ProcessOptionWithValue(parts(0), parts(1))
		      End If
		    Else
		      // Boolean option: --flag
		      ProcessBooleanOption(optionPart)
		    End If
		  End If
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ParseArguments()
		  For Each argument As String In mArguments
		    ParseArgument(argument)
		  Next
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Function ParseCategoryValue(categoryString As String) As eCategoryType
		  Select Case categoryString.Lowercase
		  Case kCategoryQuote
		    Return eCategoryType.Quote
		    
		  Case kCategoryJoke
		    Return eCategoryType.Joke
		    
		  Case kCategoryFact
		    Return eCategoryType.Fact
		    
		  Else
		    Return eCategoryType.Random
		    
		  End Select
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ProcessBooleanOption(optionName As String)
		  Select Case optionName
		  Case kHelpOption
		    mShowHelp = True
		    mParsedOptions.Value(kHelpOption) = True
		    
		  Case kSaveOption
		    mSaveCurrent = True
		    mParsedOptions.Value(kSaveOption) = True
		    
		  Case kFavoritesOption
		    mShowFavorites = True
		    mParsedOptions.Value(kFavoritesOption) = True
		    
		  Case kAddOption
		    mAddContent = True
		    mParsedOptions.Value(kAddOption) = True
		    
		  Else
		    // Unknown option - could log warning or show help
		    mShowHelp = True
		    
		  End Select
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h21
		Private Sub ProcessOptionWithValue(optionName As String, optionValue As String)
		  Select Case optionName
		  Case kCategoryOption
		    mCategory = ParseCategoryValue(optionValue)
		    mParsedOptions.Value(kCategoryOption) = optionValue
		    
		  Case kSearchOption
		    mSearchText = optionValue
		    mParsedOptions.Value(kSearchOption) = optionValue
		    
		  Case kDeleteOption
		    mDeleteId = optionValue
		    mParsedOptions.Value(kDeleteOption) = optionValue
		    
		  Else
		    // Unknown option with value
		    mShowHelp = True
		    
		  End Select
		End Sub
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ShouldSaveCurrent() As Boolean
		  Return mSaveCurrent
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ShouldShowFavorites() As Boolean
		  Return mShowFavorites
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0
		Function ShouldShowHelp() As Boolean
		  Return mShowHelp
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 52657475726E732077686574686572207468652075736572207265717565737465642074686520616464206F7074696F6E2E0A
		Function ShouldAddContent() As Boolean
		  Return mAddContent
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 526574757260E732074686520746578742076616C75652066726F6D207468652073656172636820666F7074696F6E2E0A
		Function GetSearchText() As String
		  Return mSearchText
		End Function
	#tag EndMethod

	#tag Method, Flags = &h0, Description = 5265747572E73207468652049442076616C75652066726F6D207468652064656C657465206F7074696F6E2E0A
		Function GetDeleteId() As String
		  Return mDeleteId
		End Function
	#tag EndMethod

	#tag Method, Flags = &h21, Description = 436F756E747320636F6E666C696374696E6720616374696F6E206F7074696F6E7320746F2076616C6964617465206D757475616C6C79206578636C75736976652073746174652E0A
		Private Function GetConflictingActionCount() As Integer
		  Var conflictCount As Integer = 0
		  If mSaveCurrent Then conflictCount = conflictCount + 1
		  If mShowFavorites Then conflictCount = conflictCount + 1
		  If mAddContent Then conflictCount = conflictCount + 1
		  If mSearchText <> "" Then conflictCount = conflictCount + 1
		  If mDeleteId <> "" Then conflictCount = conflictCount + 1
		  
		  Return conflictCount
		End Function
	#tag EndMethod


	#tag Property, Flags = &h21
		Private mArguments() As String
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mCategory As eCategoryType
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mParsedOptions As Dictionary
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mSaveCurrent As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mShowFavorites As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21
		Private mShowHelp As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21, Description = 53746F72657320776865746865722074686520757365722072657175657374656420636F6E74656E742073646469696F6E2E0A
		Private mAddContent As Boolean
	#tag EndProperty

	#tag Property, Flags = &h21, Description = 53746F726573207468652074657874IHZh6C75652066726F6D207468652073656172636820666F7074696F6E2E0A
		Private mSearchText As String
	#tag EndProperty

	#tag Property, Flags = &h21, Description = 53746F726573207468652049442076616C75652066726F6D207468652064656C657465206F7074696F6E2E0A
		Private mDeleteId As String
	#tag EndProperty


	#tag Constant, Name = kApplicationName, Type = String, Dynamic = False, Default = \"InspireCLI", Scope = Private, Description = 4170706C69636174696F6E206E616D6520757365640A696E2068656C7020616E6420757361676520746578742E0A
	#tag EndConstant

	#tag Constant, Name = kCategoryFact, Type = String, Dynamic = False, Default = \"fact", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kCategoryJoke, Type = String, Dynamic = False, Default = \"joke", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kCategoryOption, Type = String, Dynamic = False, Default = \"category", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kCategoryOptionDescription, Type = String, Dynamic = False, Default = \"  --category\x3Dquote|joke|fact        Filter content by category", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kCategoryQuote, Type = String, Dynamic = False, Default = \"quote", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kErrorConflictingSaveAndFavorites, Type = String, Dynamic = False, Default = \"Error: Cannot use --save and --favorites options together", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kExampleCategory, Type = String, Dynamic = False, Default = \"  InspireCLI --category\x3Dquote        Show a random quote", Scope = Private, Description = 4578616D706C6520636F6D6D616E6420666F722063617465676F7279206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kExampleFavorites, Type = String, Dynamic = False, Default = \"  InspireCLI --favorites           Display saved favorites", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kExampleRandom, Type = String, Dynamic = False, Default = \"  InspireCLI                       Show random content", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kExampleSave, Type = String, Dynamic = False, Default = \"  InspireCLI --save                Save current entry to favorites", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kExamplesHeader, Type = String, Dynamic = False, Default = \"Examples:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kFavoritesOption, Type = String, Dynamic = False, Default = \"favorites", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kFavoritesOptionDescription, Type = String, Dynamic = False, Default = \"  --favorites                      Display saved favorites", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kHelpHeader, Type = String, Dynamic = False, Default = \"InspireCLI - Command-line inspiration tool", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kHelpOption, Type = String, Dynamic = False, Default = \"help", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kHelpOptionDescription, Type = String, Dynamic = False, Default = \"  --help                           Show this help message", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kLongOptionPrefix, Type = String, Dynamic = False, Default = \"--", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kOptionSeparator, Type = String, Dynamic = False, Default = \"\x3D", Scope = Private, Description = 4F7074696F6E2073657061726174F72066F722073706C697474696E67206F7074696F6E2076616C7565732E0A
	#tag EndConstant

	#tag Constant, Name = kOptionsHeader, Type = String, Dynamic = False, Default = \"Options:", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kSaveOption, Type = String, Dynamic = False, Default = \"save", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kSaveOptionDescription, Type = String, Dynamic = False, Default = \"  --save                           Save current entry to favorites", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kUsageHeader, Type = String, Dynamic = False, Default = \"Usage: ", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kUsageOptions, Type = String, Dynamic = False, Default = \" [OPTIONS]", Scope = Private, Description = 4465736372697074696F6E0A
	#tag EndConstant

	#tag Constant, Name = kAddOption, Type = String, Dynamic = False, Default = \"add", Scope = Private, Description = 4F7074696F6E206E616D6520666F72206164642063726F6E74656E742E0A
	#tag EndConstant

	#tag Constant, Name = kAddOptionDescription, Type = String, Dynamic = False, Default = \"  --add                            Add new content to database", Scope = Private, Description = 4465736372697074696F6E20666F72206164642063726F6E74656E74206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kSearchOption, Type = String, Dynamic = False, Default = \"search", Scope = Private, Description = 4F7074696F6E206E616D6520666F7220736561726368206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kSearchOptionDescription, Type = String, Dynamic = False, Default = \"  --search\x3D<text>                  Search content by text and return ID", Scope = Private, Description = 4465736372697074696F6E20666F7220736561726368206675546374696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kDeleteOption, Type = String, Dynamic = False, Default = \"delete", Scope = Private, Description = 4F7074696F6E206E616D6520666F722064656C657465206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kDeleteOptionDescription, Type = String, Dynamic = False, Default = \"  --delete\x3D<id>                   Delete content by ID", Scope = Private, Description = 4465736372697074696F6E20666F722064656C657465206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kExampleAdd, Type = String, Dynamic = False, Default = \"  InspireCLI --add                 Add new content interactively", Scope = Private, Description = 4578616D706C6520666F72206164642063726F6E74656E742E0A
	#tag EndConstant

	#tag Constant, Name = kExampleSearch, Type = String, Dynamic = False, Default = \"  InspireCLI --search\x3D\"wisdom\"       Search for content containing 'wisdom'", Scope = Private, Description = 4578616D706C6520666F7220736561726368206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kExampleDelete, Type = String, Dynamic = False, Default = \"  InspireCLI --delete\x3D123           Delete content with ID 123", Scope = Private, Description = 4578616D706C6520666F722064656C657465206F7074696F6E2E0A
	#tag EndConstant

	#tag Constant, Name = kErrorConflictingActions, Type = String, Dynamic = False, Default = \"Error: Cannot use multiple action options together (save, favorites, add, search, delete)", Scope = Private, Description = 4572726F72206D65737361676520666F7220636F6E666C696374696E672061637765696F6E206F7074696F6E732E0A
	#tag EndConstant


	#tag Enum, Name = eCategoryType, Type = Integer, Flags = &h0
		Random = 0
		  Quote = 1
		  Joke = 2
		Fact = 3
	#tag EndEnum


End Class
#tag EndClass
