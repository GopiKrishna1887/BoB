function CheckTopXRadioSelection(ColName,GridClientId,Answers)
    {
    var varGrid =  GridClientId;
    
    for (var i=1;i<varGrid.rows.length;i++)
       {var rowElem = varGrid.rows[i];
        for (var x=0;x < rowElem.cells.length; x++)
           {var cell = rowElem.cells[x];
            if(cell.childNodes[0].type == "radio")
                {  if(cell.childNodes[0].name != ColName.name){
                        if(cell.childNodes[0].value == ColName.value)
                            cell.childNodes[0].checked = false; }
                }
            }
        }
      Answers.value = GetRadioButtonAnswers(GridClientId)  
    }
    
    function GetRadioButtonAnswers(GridClientId)
    {
      var varAnswers = ''
      for (var i=1;i<GridClientId.rows.length;i++)
       {
        var rowElem = GridClientId.rows[i];
        for (var x=0;x < rowElem.cells.length; x++)
           {
            var cell = rowElem.cells[x];
            if(cell.childNodes[0].type == "radio")
                {  
                    if(cell.childNodes[0].checked)
                      varAnswers = varAnswers + i + '~' + cell.childNodes[0].value + '@';
                  }
            }
         }
         return varAnswers;
    }
    function CheckRadioSelection (ColName,GridClientId,Answers)
    {
         Answers.value = GetRadioButtonAnswers(GridClientId); 
    }
    function CheckTopXCheckBoxSelection(ColName,GridClientId,Answers)
    {
    
    var varGrid =  GridClientId
    for (var i=1;i<varGrid.rows.length;i++)
       {var rowElem = varGrid.rows[i];
        for (var x=0;x < rowElem.cells.length; x++)
           {var cell = rowElem.cells[x];
            if(cell.childNodes[0].type == "checkbox")
                {  
                var gvCellArray = cell.childNodes[0].name.split('$');;
                var colArray = ColName.name.split('$');
                if ((gvCellArray[0] == colArray[0]) && (gvCellArray[1] == colArray[1]))  {
                        if(gvCellArray[2] != colArray[2])
                            cell.childNodes[0].checked = false; }
                else if ((gvCellArray[0] == colArray[0]) && (gvCellArray[2] == colArray[2]))   {
                        if(gvCellArray[1] != colArray[1])
                            cell.childNodes[0].checked = false; }
                }
            }
        }

        Answers.value = GetCheckBoxAnswers(GridClientId);
    }
    function GetCheckBoxAnswers(GridClientId)
    {
       var varAnswers = ''
       for (var i=1;i<GridClientId.rows.length;i++)
       {
        var rowElem = GridClientId.rows[i];
        for (var x=0;x < rowElem.cells.length; x++)
           {
            var cell = rowElem.cells[x];
            if(cell.childNodes[0].type == "checkbox")
                {  
                    if(cell.childNodes[0].checked)
                    {
                      var gvCellArray = cell.childNodes[0].name.split('$');;
                      varAnswers = varAnswers + i + '~' + gvCellArray[2] + '@';
                      }
                }
            }
        }
        return varAnswers;
    }
    
    function CheckBoxSingleSelection(ColName,GridClientId,Answers)
    {
     var varGrid =  GridClientId
     for (var i=1;i<varGrid.rows.length;i++)
       {var rowElem = varGrid.rows[i];
        for (var x=0;x < rowElem.cells.length; x++)
           {var cell = rowElem.cells[x];
            if(cell.childNodes[0].type == "checkbox")
                {  
                var gvCellArray = cell.childNodes[0].name.split('$');;
                var colArray = ColName.name.split('$');
                if ((gvCellArray[0] == colArray[0]) && (gvCellArray[1] == colArray[1]))  {
                        if(gvCellArray[2] != colArray[2])
                            cell.childNodes[0].checked = false; }
                }
            }
        }
      Answers.value = GetCheckBoxAnswers(GridClientId);
    }
    
    function GetTextboxData(GridClientId)
    {
    
      var varAnswers = ''
      for (var i=1;i<GridClientId.rows.length;i++)
       {
        var rowElem = GridClientId.rows[i];
        for (var x=0;x < rowElem.cells.length; x++)
           {
            var cell = rowElem.cells[x];
                if(cell.childNodes[0].type == "textarea")
                      varAnswers = varAnswers + i + '~' + cell.childNodes[0].value + '@';
            }
         }
           return varAnswers;
    }
    
    function GetTextboxAnswers(GridClientId,Answers)
    {
        Answers.value = GetTextboxData(GridClientId)
    } 
    
    function CheckMandatory(GridClientId, MaxSelection,TotalElements,OptionType)
    {
       var varAnswers;  
       if (OptionType == "CHK")
            varAnswers = GetCheckBoxAnswers(GridClientId);
       else if(OptionType == "RB")     
            varAnswers = GetRadioButtonAnswers(GridClientId);
       else
            varAnswers = GetTextboxData(GridClientId)
            
       var varUserEntered = varAnswers.split('@');
       
       if(MaxSelection > 0) 
        {
            if(MaxSelection != varUserEntered.length-1)
            {
                alert('Please provide feedback for all the elements.')
                return false;
                }
        }
        else if(MaxSelection == 0 && (OptionType == "RB" || OptionType == "CHK"))
        {
            if(TotalElements != varUserEntered.length-1)
            {
                alert('Please provide feedback for all the elements.')
                return false;
            }
        }
        else if(OptionType == "TXT")
        {
            for (var i=0;i < varUserEntered.length;i++)
            {
                var varTxtAnswer = varUserEntered[i].split("~");
                if(varTxtAnswer[1].trim().length == 0)
                 {
                     alert('Please provide feedback for all the elements.')
                     return false;
                  }
            }
        }
    }
    
  function addTitleQuestions(ClientId)
  {
    var numOptions = ClientId.options.length;
    for (i = 0; i < numOptions; i++)
        ClientId.options[i].title = ClientId.options[i].text;
  }
    String.prototype.trim = function() 
    {
	    return this.replace(/^\s+|\s+$/g,"");
    }
